#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if ! command -v docker >/dev/null 2>&1; then
  echo "ERROR: Docker CLI tidak ditemukan. Install/aktifkan Docker terlebih dahulu." >&2
  exit 1
fi
if ! docker compose version >/dev/null 2>&1; then
  echo "ERROR: Docker Compose plugin tidak ditemukan." >&2
  exit 1
fi
if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "Created .env from .env.example (local dummy credentials)."
fi
docker compose up --build -d
echo
echo "Stack dimulai. Periksa status dengan: docker compose ps"
echo "Frontend: http://localhost:8080"
echo "API:      http://localhost:3000/health"
echo "Metrics:  http://localhost:3000/metrics"
echo "Prom:     http://localhost:9090"
