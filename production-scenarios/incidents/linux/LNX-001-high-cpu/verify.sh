#!/usr/bin/env bash
set -euo pipefail

INCIDENT="LNX-001-high-cpu"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"
PID_FILE="${LAB_DIR}/cpu-stress.pid"
WATCHDOG_FILE="${LAB_DIR}/watchdog.pid"

echo "======================================"
echo "VERIFIKASI LNX-001"
echo "======================================"

if [[ ! -f "$PID_FILE" ]]; then
    echo "[FAIL] CPU stress PID file tidak ditemukan."
    exit 1
fi

PID="$(cat "$PID_FILE")"

if [[ ! "$PID" =~ ^[0-9]+$ ]]; then
    echo "[FAIL] CPU stress PID tidak valid."
    exit 1
fi

if kill -0 "$PID" 2>/dev/null; then
    echo "[FAIL] CPU stress process masih berjalan."
    ps -p "$PID" -o pid,ppid,user,%cpu,ni,stat,cmd
    exit 1
fi

echo "[PASS] CPU stress process sudah berhenti."

if [[ -f "$WATCHDOG_FILE" ]]; then
    WATCHDOG_PID="$(cat "$WATCHDOG_FILE")"

    if [[ "$WATCHDOG_PID" =~ ^[0-9]+$ ]] &&
       kill -0 "$WATCHDOG_PID" 2>/dev/null; then

        pkill -TERM -P "$WATCHDOG_PID" 2>/dev/null || true
        kill -TERM "$WATCHDOG_PID" 2>/dev/null || true

        sleep 1

        if kill -0 "$WATCHDOG_PID" 2>/dev/null; then
            echo "[FAIL] Watchdog masih berjalan."
            exit 1
        fi
    fi
fi

echo "[PASS] Watchdog sudah dibersihkan."

echo ""
echo "=== KONDISI SISTEM ==="
uptime

echo ""
echo "=== PROCESS DENGAN CPU TERTINGGI ==="
ps aux --sort=-%cpu | head -6

echo ""
echo "[PASS] Verification LNX-001 selesai."
