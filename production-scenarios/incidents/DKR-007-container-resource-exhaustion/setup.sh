#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="${HOME}/.nautilus-lab/DKR-007-container-resource-exhaustion"
mkdir -p "$LAB_DIR"

echo "Lab workspace prepared: $LAB_DIR"
echo "No Docker configuration has been changed."
