#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INCIDENT="LNX-001-high-cpu"
APP_PORT="${APP_PORT:-8081}"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"
APP_PID_FILE="${LAB_DIR}/app.pid"
LOAD_PID_FILE="${LAB_DIR}/load-generator.pid"
LOAD_LOG="${LAB_DIR}/load-generator.log"

mkdir -p "$LAB_DIR"

echo "Preparing incident environment..."

if [[ ! -f "$APP_PID_FILE" ]]; then
    echo "[FAIL] Application PID file tidak ditemukan."
    exit 1
fi

APP_PID="$(cat "$APP_PID_FILE")"

if ! kill -0 "$APP_PID" 2>/dev/null; then
    echo "[FAIL] Application tidak berjalan."
    exit 1
fi

if ! curl -fsS "http://127.0.0.1:${APP_PORT}/health" >/dev/null; then
    echo "[FAIL] Application health check gagal."
    exit 1
fi

if [[ -f "$LOAD_PID_FILE" ]]; then
    OLD_PID="$(cat "$LOAD_PID_FILE")"
    if [[ "$OLD_PID" =~ ^[0-9]+$ ]] && kill -0 "$OLD_PID" 2>/dev/null; then
        echo "[FAIL] Load generator sebelumnya masih berjalan."
        exit 1
    fi
fi

if ! command -v timeout >/dev/null 2>&1; then
    echo "[FAIL] Command timeout tidak tersedia."
    exit 1
fi

nohup timeout --signal=TERM 245s \
    python3 "$SCRIPT_DIR/scripts/load-generator.py" \
    "$APP_PORT" 240 3 \
    > "$LOAD_LOG" 2>&1 &

LOAD_PID=$!
echo "$LOAD_PID" > "$LOAD_PID_FILE"

sleep 2

if kill -0 "$LOAD_PID" 2>/dev/null; then
    echo "[PASS] Incident workload started."
    echo "Process ID: $LOAD_PID"
    echo "Automatic limit: 125 seconds"
else
    echo "[FAIL] Workload process gagal berjalan."
    cat "$LOAD_LOG"
    rm -f "$LOAD_PID_FILE"
    exit 1
fi
