#!/usr/bin/env bash
# Construire le .deb PNJDR **dans un conteneur Ubuntu** (Docker)
# → le binaire est lié à la glibc et GLib d'Ubuntu 22.04, donc fonctionne sur le client
#    (évite "g_once_init_enter_pointer" et "GLIBC_ABI_DT_RELR not found")
# Prérequis : Docker installé. Depuis la racine du projet : ./packaging/build_deb_ubuntu.sh

set -e
cd "$(dirname "$0")/.."
ROOT="$PWD"

echo "=== Build .deb PNJDR dans Ubuntu (Docker) ==="
if ! command -v docker >/dev/null 2>&1; then
  echo "Erreur : Docker introuvable. Installez Docker puis relancez."
  exit 1
fi

docker build -f packaging/Dockerfile.deb -t pnjdr-deb-builder .
docker run --rm -v "$ROOT:/app" -w /app pnjdr-deb-builder bash -c "flutter clean && ./packaging/build_deb.sh"

# Le conteneur tourne en root : remettre le .deb au propriétaire courant
if [ -n "$(ls dist/pnjdr_*.deb 2>/dev/null)" ]; then
  sudo chown "$(id -u):$(id -g)" dist/pnjdr_*.deb 2>/dev/null || true
fi

echo ""
echo "=== .deb créé dans dist/ ==="
ls -la dist/*.deb 2>/dev/null || true
