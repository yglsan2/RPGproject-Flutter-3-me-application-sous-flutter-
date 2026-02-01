#!/usr/bin/env bash
# Build iOS / iPadOS pour PNJDR (.ipa)
# Nécessite : Mac, Xcode, compte Apple Developer (pour signature et distribution).
# À exécuter depuis la racine du projet sur un Mac : ./packaging/build_ios.sh
#
# Ce script prépare le build et ouvre Xcode. L'export .ipa (TestFlight ou Ad Hoc)
# se fait manuellement dans Xcode : Product > Archive puis Distribute App.

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"
DIST="$ROOT/dist"
VERSION=$(grep '^version:' pubspec.yaml | sed -E "s/version: *([0-9]+\.[0-9]+\.[0-9]+).*/\1/")

echo "=== PNJDR – Build iOS (version $VERSION) ==="
flutter pub get
flutter build ios --release --no-codesign

mkdir -p "$DIST"
echo "Build iOS (sans signature) terminé."
echo ""
echo "Pour produire un .ipa (développeur) :"
echo "  1. Ouvrir ios/Runner.xcworkspace dans Xcode"
echo "  2. Sélectionner 'Any iOS Device'"
echo "  3. Product > Archive"
echo "  4. Organizer > Distribute App > TestFlight ou Ad Hoc"
echo ""
echo "Pour l'utilisateur final :"
echo "  - TestFlight : ouvrir le lien d'invitation reçu par e-mail."
echo "  - Ad Hoc : installer le .ipa via Finder (Mac) ou Apple Configurator. Compte Apple requis."
