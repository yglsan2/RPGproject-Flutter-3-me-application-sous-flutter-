#!/usr/bin/env bash
# Empaquetage PNJDR pour Windows 10/11 (zip ; optionnel : installeur avec Inno Setup)
# Sous Windows, exécuter avec Git Bash ou WSL. À exécuter depuis la racine du projet : ./packaging/build_windows.sh

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
PKG_NAME="pnjdr"
VERSION=$(grep '^version:' pubspec.yaml | sed -E "s/version: *([0-9]+\.[0-9]+\.[0-9]+).*/\1/")
BUILD_DIR="$ROOT/build/windows/x64/runner/Release"
ZIP_NAME="$DIST/${PKG_NAME}_${VERSION}_windows_x64.zip"

echo "=== PNJDR – Build Windows (version $VERSION) ==="
flutter pub get
flutter build windows --release

mkdir -p "$DIST"
if [ -d "$BUILD_DIR" ]; then
  ( cd "$(dirname "$BUILD_DIR")" && zip -r "$ZIP_NAME" Release -x "*.obj" -x "*.pdb" )
  echo "=== Archive créée : $ZIP_NAME ==="
  echo "Pour l'utilisateur (sans installeur) : extraire le zip puis double-clic sur pnjdr.exe."
else
  echo "Erreur : $BUILD_DIR introuvable."
  exit 1
fi
