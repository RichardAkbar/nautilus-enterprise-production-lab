#!/usr/bin/env bash
set -euo pipefail

INCIDENT="LNX-001-high-cpu"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"
APP_PORT="${APP_PORT:-8081}"

echo "======================================"
echo "PREPARING LNX-001 LAB"
echo "======================================"

mkdir -p "$LAB_DIR"

echo ""
echo "=== CHECKING REQUIRED TOOLS ==="

for CMD in bash python3 curl ps uptime timeout; do
    if command -v "$CMD" >/dev/null 2>&1; then
        echo "[PASS] $CMD tersedia"
    else
        echo "[FAIL] $CMD tidak ditemukan"
        exit 1
    fi
done

echo ""
echo "=== CHECKING PROJECT FILES ==="

for FILE in \
    "$SCRIPT_DIR/app/app.py" \
    "$SCRIPT_DIR/scripts/start-app.sh" \
    "$SCRIPT_DIR/scripts/stop-app.sh" \
    "$SCRIPT_DIR/scripts/load-generator.py"
do
    if [[ -f "$FILE" ]]; then
        echo "[PASS] ${FILE#"$SCRIPT_DIR"/}"
    else
        echo "[FAIL] File tidak ditemukan: $FILE"
        exit 1
    fi
done

echo ""
echo "=== VALIDATING PYTHON FILES ==="

python3 -c '
import pathlib
import sys

for filename in sys.argv[1:]:
    source = pathlib.Path(filename).read_text()
    compile(source, filename, "exec")
    print(f"[PASS] {filename}")
' "$SCRIPT_DIR/app/app.py" "$SCRIPT_DIR/scripts/load-generator.py"

echo ""
echo "=== SYSTEM BASELINE ==="
echo "Incident : $INCIDENT"
echo "Workspace: $LAB_DIR"
echo "App port : $APP_PORT"

uptime

echo ""
echo "[PASS] Lab preparation completed."
echo "Application belum otomatis dijalankan."
