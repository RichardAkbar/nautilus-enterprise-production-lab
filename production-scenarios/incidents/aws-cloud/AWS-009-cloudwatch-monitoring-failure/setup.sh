#!/usr/bin/env bash
set -euo pipefail

INCIDENT="AWS-009-cloudwatch-monitoring-failure"
LAB_DIR="${HOME}/.nautilus-lab/$INCIDENT"

mkdir -p "$LAB_DIR"

echo "======================================"
echo "PERSIAPAN LINGKUNGAN LAB AWS"
echo "======================================"
echo "Incident: $INCIDENT"
echo "Direktori lab: $LAB_DIR"
echo "Persiapan berhasil."
echo "Belum ada resource AWS yang diubah."
