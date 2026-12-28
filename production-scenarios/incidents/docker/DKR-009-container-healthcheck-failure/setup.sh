#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="${HOME}/.nautilus-lab/DKR-009-container-healthcheck-failure"
mkdir -p "$LAB_DIR"

echo "Lab workspace prepared: $LAB_DIR"
echo "No Docker configuration has been changed."
