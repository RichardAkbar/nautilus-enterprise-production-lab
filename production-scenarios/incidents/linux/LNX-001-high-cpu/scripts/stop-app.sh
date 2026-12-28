#!/usr/bin/env bash
set -euo pipefail

LAB_DIR="${HOME}/.nautilus-lab/LNX-001-high-cpu"
PID_FILE="${LAB_DIR}/app.pid"

if [[ ! -f "$PID_FILE" ]]; then
    echo "[INFO] Application PID file tidak ditemukan."
    exit 0
fi

APP_PID="$(cat "$PID_FILE")"

if [[ ! "$APP_PID" =~ ^[0-9]+$ ]]; then
    echo "[FAIL] PID tidak valid."
    exit 1
fi

if kill -0 "$APP_PID" 2>/dev/null; then
    kill -TERM "$APP_PID"

    for attempt in $(seq 1 10); do
        if ! kill -0 "$APP_PID" 2>/dev/null; then
            echo "[PASS] Application berhasil dihentikan."
            rm -f "$PID_FILE"
            exit 0
        fi
        sleep 1
    done

    echo "[FAIL] Application belum berhenti."
    exit 1
fi

echo "[INFO] Application sudah tidak berjalan."
rm -f "$PID_FILE"
