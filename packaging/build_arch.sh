#!/usr/bin/env bash
# Empaquetage PNJDR pour Arch Linux (.pkg.tar.zst)
# L'utilisateur n'a qu'à faire : sudo pacman -U pnjdr-*.pkg.tar.zst
# Tout est installé : application, entrée menu, icône, désinstallation via pacman -R pnjdr
# À exécuter depuis la racine du projet : ./packaging/build_arch.sh
# Nécessite : Flutter, makepkg (Arch Linux ou chroot Arch)

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
ARCH_DIR="$ROOT/packaging/arch"

echo "=== PNJDR – Build paquet Arch Linux ==="
if ! command -v makepkg >/dev/null 2>&1; then
  echo "Erreur : makepkg introuvable. Ce script doit être exécuté sous Arch Linux (ou dans un chroot Arch)."
  exit 1
fi
if ! command -v flutter >/dev/null 2>&1; then
  echo "Erreur : Flutter introuvable. Sur Arch, Flutter est dans l'AUR :"
  echo "  yay -S flutter"
  echo "  ou  paru -S flutter"
  echo "Installez Flutter puis relancez ce script."
  exit 1
fi

mkdir -p "$DIST"
cd "$ARCH_DIR"
makepkg -sf --noconfirm
mv -f pnjdr-*.pkg.tar.zst "$DIST/" 2>/dev/null || true
mv -f pnjdr-*.pkg.tar.xz "$DIST/" 2>/dev/null || true

# Choisir le paquet principal (pas le paquet -debug)
PKG=$(ls -t "$DIST"/pnjdr-*.pkg.tar.* 2>/dev/null | grep -v '\-debug\-' | head -1)
if [ -n "$PKG" ]; then
  echo "=== Fichier créé : $PKG ==="
  echo "Pour l'utilisateur : sudo pacman -U $(basename "$PKG")"
  echo "Désinstallation : sudo pacman -R pnjdr"
else
  echo "Erreur : aucun paquet généré dans $DIST"
  exit 1
fi
