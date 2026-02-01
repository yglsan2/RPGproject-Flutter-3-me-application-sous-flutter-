#!/usr/bin/env bash
# Empaquetage PNJDR en .deb pour Ubuntu/Debian
# L'utilisateur n'a qu'à faire : sudo dpkg -i pnjdr_*.deb
# Tout est installé : application, entrée menu, icône, désinstallation via apt.
# À exécuter depuis la racine du projet : ./packaging/build_deb.sh
#
# Pas besoin d'Ubuntu : vous pouvez générer le .deb sous Arch en installant dpkg depuis l'AUR :
#   yay -S dpkg   ou   paru -S dpkg
#
# Pour des clients Debian/Ubuntu : utiliser ./packaging/build_deb_ubuntu.sh (build dans
# Docker Ubuntu) pour éviter "g_once_init_enter_pointer" et "GLIBC_ABI_DT_RELR not found".

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
PKG_NAME="pnjdr"
VERSION=$(grep '^version:' pubspec.yaml | sed -E "s/version: *([0-9]+\.[0-9]+\.[0-9]+).*/\1/")
DEB_ARCH="amd64"
DEB_DIR="$DIST/deb_build"
INSTALL_PREFIX="/usr"
BUNDLE_DIR="$ROOT/build/linux/x64/release/bundle"

echo "=== PNJDR – Build .deb (version $VERSION) ==="
if ! command -v dpkg-deb >/dev/null 2>&1; then
  echo "Erreur : dpkg-deb introuvable."
  echo "Sous Arch Linux, installez dpkg depuis l'AUR (aucune machine Ubuntu nécessaire) :"
  echo "  yay -S dpkg"
  echo "  ou  paru -S dpkg"
  exit 1
fi
flutter pub get
flutter build linux --release

mkdir -p "$DIST"
rm -rf "$DEB_DIR"
mkdir -p "$DEB_DIR/DEBIAN"
mkdir -p "$DEB_DIR$INSTALL_PREFIX/bin"
mkdir -p "$DEB_DIR$INSTALL_PREFIX/share/pnjdr"
mkdir -p "$DEB_DIR$INSTALL_PREFIX/share/applications"
mkdir -p "$DEB_DIR$INSTALL_PREFIX/share/icons/hicolor/256x256/apps"

# Copier le bundle (binaire + data + lib)
cp -a "$BUNDLE_DIR/pnjdr" "$DEB_DIR$INSTALL_PREFIX/bin/"
cp -a "$BUNDLE_DIR/data" "$DEB_DIR$INSTALL_PREFIX/share/pnjdr/"
cp -a "$BUNDLE_DIR/lib" "$DEB_DIR$INSTALL_PREFIX/share/pnjdr/"
# Flutter Linux attend data/ et lib/ à côté du binaire → même disposition qu'Arch : tout sous share/pnjdr
mv "$DEB_DIR$INSTALL_PREFIX/bin/pnjdr" "$DEB_DIR$INSTALL_PREFIX/share/pnjdr/pnjdr"
# Wrapper équivalent Debian/Ubuntu (pas une copie d'Arch) :
# - Sur Arch : RPATH $ORIGIN/lib suffit, pas de Wayland par défaut → wrapper minimal.
# - Sur Debian/Ubuntu : CWD + LD_LIBRARY_PATH pour trouver data/lib quel que soit le lanceur ;
#   GDK_BACKEND=x11 pour que la fenêtre s'ouvre sous Wayland (Ubuntu 22.04+).
cat > "$DEB_DIR$INSTALL_PREFIX/bin/pnjdr" << 'WRAPPER'
#!/bin/sh
cd /usr/share/pnjdr
export LD_LIBRARY_PATH="/usr/share/pnjdr/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export GDK_BACKEND=x11
exec /usr/share/pnjdr/pnjdr "$@"
WRAPPER
chmod 755 "$DEB_DIR$INSTALL_PREFIX/bin/pnjdr"
chmod 755 "$DEB_DIR$INSTALL_PREFIX/share/pnjdr/pnjdr"

# Icône pour le menu (linux/runner/resources ou Android mipmap en repli)
if [ -f "$ROOT/linux/runner/resources/app_icon.png" ]; then
  cp "$ROOT/linux/runner/resources/app_icon.png" "$DEB_DIR$INSTALL_PREFIX/share/icons/hicolor/256x256/apps/pnjdr.png"
elif [ -f "$ROOT/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" ]; then
  cp "$ROOT/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" "$DEB_DIR$INSTALL_PREFIX/share/icons/hicolor/256x256/apps/pnjdr.png"
fi

# Desktop file : équivalent Debian/Ubuntu (Path= et StartupNotify standard pour une app GUI)
cat > "$DEB_DIR$INSTALL_PREFIX/share/applications/pnjdr.desktop" << 'DESKTOP'
[Desktop Entry]
Name=PNJDR
Comment=Générateur de fiches PNJ pour INS/MV v3
Exec=/usr/bin/pnjdr
Icon=pnjdr
Type=Application
Categories=Game;Utility;
Keywords=PNJ;RPG;INS;MV;
Path=/usr/share/pnjdr
StartupNotify=true
DESKTOP

# DEBIAN/control – Dépendances complètes pour .deb autonome (noms exacts Debian/Ubuntu)
# Si dpkg-shlibdeps est dispo (Debian/Ubuntu), on calcule les Depends depuis les binaires
# Noms corrects : libglib2.0-0, libgdk-pixbuf2.0-0 (pas de tiret avant 2.0)
DEPENDS="libc6, libgcc-s1 | libgcc1, libstdc++6, libgtk-3-0, libglib2.0-0, libgdk-pixbuf2.0-0, libpango-1.0-0, libpangocairo-1.0-0, libcairo2, libfribidi0, libx11-6, libxcomposite1, libxdamage1, libxext6, libxfixes3, libxrandr2, libgbm1, libblkid1, liblzma5, libuuid1, libnspr4, libnss3"
if command -v dpkg-shlibdeps >/dev/null 2>&1; then
  TMPDEPS=$(mktemp)
  if ( cd "$DEB_DIR" && dpkg-shlibdeps -O usr/share/pnjdr/pnjdr usr/share/pnjdr/lib/*.so 2>/dev/null | sed -n 's/^shlibs:Depends=/Depends: /p' ) >"$TMPDEPS" 2>/dev/null && [ -s "$TMPDEPS" ]; then
    DEPENDS=$(cat "$TMPDEPS")
  fi
  rm -f "$TMPDEPS"
fi
cat > "$DEB_DIR/DEBIAN/control" << EOF
Package: $PKG_NAME
Version: $VERSION
Section: games
Priority: optional
Architecture: $DEB_ARCH
Maintainer: DesertYGL
Depends: $DEPENDS
Description: PNJDR – Générateur de fiches PNJ pour INS/MV v3
 Application libre (GPL-3.0) pour créer et gérer des fiches de Personnages Non-Joueurs
 pour le jeu de rôle INS/MV v3. Interface en français.
 .deb autonome : un seul fichier à envoyer au client. apt -f install est
 intégré au paquet (postinst) : les dépendances sont installées automatiquement.
Homepage: https://www.gnu.org/licenses/gpl-3.0.html
EOF

# Postinst : apt -f install intégré (dépendances installées automatiquement) puis caches desktop/icônes
cat > "$DEB_DIR/DEBIAN/postinst" << 'POSTINST'
#!/bin/sh
set -e
# Intégré au .deb : correction systématique des dépendances après dpkg -i (aucune action client)
if [ "$1" = "configure" ] && command -v apt-get >/dev/null 2>&1; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get install -f -y || true
  # Second passage au cas où la 1re installation a débloqué d'autres paquets
  apt-get install -f -y || true
fi
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database /usr/share/applications 2>/dev/null || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -f -t /usr/share/icons/hicolor 2>/dev/null || true
fi
POSTINST
chmod 755 "$DEB_DIR/DEBIAN/postinst"

# Postrm : nettoyer les caches à la désinstallation
cat > "$DEB_DIR/DEBIAN/postrm" << 'POSTRM'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database /usr/share/applications 2>/dev/null || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -f -t /usr/share/icons/hicolor 2>/dev/null || true
fi
POSTRM
chmod 755 "$DEB_DIR/DEBIAN/postrm"

dpkg-deb --root-owner-group -b "$DEB_DIR" "$DIST/${PKG_NAME}_${VERSION}_${DEB_ARCH}.deb"
rm -rf "$DEB_DIR"
echo "=== Fichier créé : $DIST/${PKG_NAME}_${VERSION}_${DEB_ARCH}.deb ==="
echo "  .deb autonome : un seul fichier à envoyer au client."
echo "  Côté client  : sudo dpkg -i ${PKG_NAME}_${VERSION}_${DEB_ARCH}.deb"
echo "  Les dépendances manquantes sont installées automatiquement (postinst)."
