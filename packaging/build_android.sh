#!/usr/bin/env bash
# Empaquetage PNJDR en APK Android
# À exécuter depuis la racine du projet : ./packaging/build_android.sh

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
PKG_NAME="pnjdr"
VERSION=$(grep '^version:' pubspec.yaml | sed -E "s/version: *([0-9]+\.[0-9]+\.[0-9]+).*/\1/")
APK_SRC="$ROOT/build/app/outputs/flutter-apk/app-release.apk"
APK_DST="$DIST/${PKG_NAME}_${VERSION}.apk"

echo "=== PNJDR – Build Android APK (version $VERSION) ==="
flutter pub get
flutter build apk --release

mkdir -p "$DIST"
if [ -f "$APK_SRC" ]; then
  cp "$APK_SRC" "$APK_DST"
  echo "=== Fichier créé : $APK_DST ==="
  echo "Pour l'utilisateur : transférer l'APK sur l'appareil, l'ouvrir et confirmer l'installation."
else
  echo "Erreur : $APK_SRC introuvable."
  exit 1
fi
