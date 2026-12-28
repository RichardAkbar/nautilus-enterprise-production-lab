#!/usr/bin/env bash
set -euo pipefail

INCIDENT="LNX-001-high-cpu"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"

mkdir -p "$LAB_DIR"

echo "======================================"
echo "PERSIAPAN LINGKUNGAN LAB"
echo "======================================"

echo "Incident : $INCIDENT"
echo "Workspace: $LAB_DIR"

echo "Memeriksa tools..."

for CMD in bash ps top uptime nice timeout; do
    if command -v "$CMD" >/dev/null 2>&1; then
        echo "[OK] $CMD tersedia"
    else
        echo "[ERROR] $CMD tidak ditemukan"
        exit 1
    fi
done

echo ""
echo "Baseline CPU:"
uptime

echo ""
echo "Persiapan lab selesai."
