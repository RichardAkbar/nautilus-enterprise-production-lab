#!/usr/bin/env bash
set -euo pipefail

INCIDENT="K8S-005-ingress-routing-failure"
LAB_DIR="${HOME}/.nautilus-lab/$INCIDENT"

mkdir -p "$LAB_DIR"

echo "======================================"
echo "PERSIAPAN LINGKUNGAN LAB"
echo "======================================"
echo "Incident: $INCIDENT"
echo "Direktori lab: $LAB_DIR"
echo "Persiapan berhasil."
echo "Belum ada konfigurasi sistem yang diubah."
