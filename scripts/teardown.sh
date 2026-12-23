#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
docker compose down
echo "Containers dihentikan. Volume database dipertahankan."
echo "Untuk menghapus data lab juga: docker compose down -v"
