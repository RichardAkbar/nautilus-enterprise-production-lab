#!/usr/bin/env bash
set -euo pipefail

INCIDENT="AWS-002-ec2-instance-high-cpu"
LAB_DIR="${HOME}/.nautilus-lab/$INCIDENT"

mkdir -p "$LAB_DIR"

echo "======================================"
echo "PERSIAPAN LINGKUNGAN LAB AWS"
echo "======================================"
echo "Incident: $INCIDENT"
echo "Direktori lab: $LAB_DIR"
echo "Persiapan berhasil."
echo "Belum ada resource AWS yang diubah."
