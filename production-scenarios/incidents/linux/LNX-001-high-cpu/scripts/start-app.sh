#!/usr/bin/env bash
set -euo pipefail

INCIDENT="LNX-001-high-cpu"
APP_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"

APP_PORT="${APP_PORT:-8081}"
PID_FILE="${LAB_DIR}/app.pid"
LOG_FILE="${LAB_DIR}/app.log"

mkdir -p "$LAB_DIR"

if ! command -v python3 >/dev/null 2>&1; then
    echo "[FAIL] Python 3 tidak ditemukan."
    exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
    echo "[FAIL] curl tidak ditemukan."
    exit 1
fi

if [[ -f "$PID_FILE" ]]; then
    OLD_PID="$(cat "$PID_FILE")"

    if [[ "$OLD_PID" =~ ^[0-9]+$ ]] && kill -0 "$OLD_PID" 2>/dev/null; then
        echo "[FAIL] Application mungkin sudah berjalan. PID: $OLD_PID"
        exit 1
    fi
fi

if ss -lnt | grep -q ":${APP_PORT} "; then
    echo "[FAIL] Port ${APP_PORT} sedang digunakan."
    exit 1
fi

nohup env APP_PORT="$APP_PORT" \
    python3 "$APP_DIR/app/app.py" \
    > "$LOG_FILE" 2>&1 &

APP_PID=$!
echo "$APP_PID" > "$PID_FILE"

for attempt in $(seq 1 10); do
    if curl -fsS "http://127.0.0.1:${APP_PORT}/health" >/dev/null; then
        echo "[PASS] Application berhasil dijalankan."
        echo "PID: $APP_PID"
        echo "Port: $APP_PORT"
        echo "Log: $LOG_FILE"
        exit 0
    fi

    if ! kill -0 "$APP_PID" 2>/dev/null; then
        echo "[FAIL] Application process berhenti."
        cat "$LOG_FILE"
        exit 1
    fi

    sleep 1
done

echo "[FAIL] Health check timeout."
exit 1
