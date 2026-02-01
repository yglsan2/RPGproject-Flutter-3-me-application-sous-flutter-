#!/usr/bin/env bash
# Empaquetage PNJDR pour macOS (.app puis optionnel .dmg)
# Nécessite un Mac avec Xcode. À exécuter depuis la racine du projet : ./packaging/build_macos.sh

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
PKG_NAME="PNJDR"
VERSION=$(grep '^version:' pubspec.yaml | sed -E "s/version: *([0-9]+\.[0-9]+\.[0-9]+).*/\1/")
APP_DIR="$ROOT/build/macos/Build/Products/Release/PNJDR.app"
DMG_NAME="$DIST/${PKG_NAME}-${VERSION}-macos.dmg"

echo "=== PNJDR – Build macOS (version $VERSION) ==="
flutter pub get
flutter build macos --release

mkdir -p "$DIST"
if [ -d "$APP_DIR" ]; then
  cp -a "$APP_DIR" "$DIST/"
  echo "=== Application créée : $DIST/PNJDR.app ==="
  echo "Pour l'utilisateur : glisser PNJDR.app dans le dossier Applications."
  if command -v create-dmg >/dev/null 2>&1; then
    rm -f "$DMG_NAME"
    create-dmg --volname "PNJDR $VERSION" "$DMG_NAME" "$APP_DIR"
    echo "=== Disque créé : $DMG_NAME ==="
    echo "Pour l'utilisateur (.dmg) : ouvrir le .dmg puis glisser PNJDR vers Applications."
  else
    echo "Pour un .dmg : brew install create-dmg puis relancer ce script."
  fi
else
  echo "Erreur : $APP_DIR introuvable. Vérifiez que flutter build macos a bien produit l'app."
  exit 1
fi
