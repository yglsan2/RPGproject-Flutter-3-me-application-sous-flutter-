#!/usr/bin/env bash
# Empaquetage PNJDR en tarball Linux (binaire + data + lib)
# À exécuter depuis la racine du projet : ./packaging/build_linux_tarball.sh

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
PKG_NAME="pnjdr"
VERSION=$(grep '^version:' pubspec.yaml | sed -E "s/version: *([0-9]+\.[0-9]+\.[0-9]+).*/\1/")
BUNDLE_DIR="$ROOT/build/linux/x64/release/bundle"
TARBALL="$DIST/${PKG_NAME}_${VERSION}_linux_x64.tar.gz"

echo "=== PNJDR – Build tarball Linux (version $VERSION) ==="
flutter pub get
flutter build linux --release

mkdir -p "$DIST"
TMP_DIR="$DIST/pnjdr_${VERSION}_linux_x64"
rm -rf "$TMP_DIR"
cp -a "$BUNDLE_DIR" "$TMP_DIR"
tar -czf "$TARBALL" -C "$DIST" "pnjdr_${VERSION}_linux_x64"
rm -rf "$TMP_DIR"
echo "=== Fichier créé : $TARBALL ==="
echo "Pour l'utilisateur : tar -xzf $(basename "$TARBALL") && ./pnjdr_${VERSION}_linux_x64/pnjdr"
