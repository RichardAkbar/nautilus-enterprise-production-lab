#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="${HOME}/.nautilus-lab/K8S-003-image-pull-backoff"
mkdir -p "$LAB_DIR"

echo "Lab workspace prepared: $LAB_DIR"
echo "No Kubernetes resources have been modified."
