#!/usr/bin/env bash
set -euo pipefail

INCIDENT="LNX-001-high-cpu"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"
PID_FILE="${LAB_DIR}/cpu-stress.pid"
WATCHDOG_FILE="${LAB_DIR}/watchdog.pid"

mkdir -p "$LAB_DIR"

echo "======================================"
echo "SIMULASI HIGH CPU USAGE"
echo "======================================"

if [[ -f "$PID_FILE" ]]; then
    OLD_PID="$(cat "$PID_FILE")"

    if kill -0 "$OLD_PID" 2>/dev/null; then
        echo "[WARNING] Simulasi masih berjalan."
        echo "PID: $OLD_PID"
        exit 1
    fi
fi

# Jalankan process penyebab CPU tinggi.
nice -n 19 bash -c 'while true; do :; done' \
    >/dev/null 2>&1 &

PID=$!

echo "$PID" > "$PID_FILE"

# Watchdog menghentikan process setelah 180 detik.
(
    sleep 180
    if kill -0 "$PID" 2>/dev/null; then
        kill -TERM "$PID" 2>/dev/null || true
    fi
) >/dev/null 2>&1 &

echo "$!" > "$WATCHDOG_FILE"

sleep 2

if kill -0 "$PID" 2>/dev/null; then
    echo "[OK] Fault berhasil dibuat."
    echo "PID process: $PID"
    echo "Durasi maksimum: 180 detik"
    echo "Prioritas: nice 19"
else
    echo "[ERROR] Process gagal dijalankan."
    exit 1
fi
