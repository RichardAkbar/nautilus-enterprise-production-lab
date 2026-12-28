#!/usr/bin/env bash
set -euo pipefail

INCIDENT="$(basename "$PWD")"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"

mkdir -p "$LAB_DIR"

echo "Menyiapkan workspace Disaster Recovery..."
echo "Incident: $INCIDENT"
echo "Workspace: $LAB_DIR"
echo "Persiapan selesai."
