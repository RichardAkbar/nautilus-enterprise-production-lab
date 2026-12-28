#!/usr/bin/env bash
set -euo pipefail

INCIDENT="LNX-001-high-cpu"
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
LAB_DIR="${HOME}/.nautilus-lab/${INCIDENT}"

APP_PID_FILE="${LAB_DIR}/app.pid"
LOAD_PID_FILE="${LAB_DIR}/load-generator.pid"
APP_PORT="${APP_PORT:-8081}"

is_running() {
    local state
    state="$(ps -p "$1" -o stat= 2>/dev/null | awk 'NR==1 {print $1}')"
    [[ -n "$state" && "$state" != Z* ]]
}

echo "======================================"
echo "VERIFICATION LNX-001"
echo "======================================"

if [[ ! -f "$APP_PID_FILE" ]]; then
    echo "[FAIL] Application PID file tidak ditemukan."
    exit 1
fi

APP_PID="$(cat "$APP_PID_FILE")"

if [[ ! "$APP_PID" =~ ^[0-9]+$ ]] || ! is_running "$APP_PID"; then
    echo "[FAIL] Application process tidak berjalan."
    exit 1
fi

APP_CMD="$(ps -p "$APP_PID" -o args=)"
if [[ "$APP_CMD" != *"$APP_DIR/app/app.py"* ]]; then
    echo "[FAIL] PID tidak cocok dengan application."
    exit 1
fi

echo "[PASS] Application process berjalan. PID: $APP_PID"

if ! curl -fsS "http://127.0.0.1:${APP_PORT}/health" >/dev/null; then
    echo "[FAIL] Application health check gagal."
    exit 1
fi

echo "[PASS] Health endpoint mengembalikan HTTP 200."

if [[ ! -f "$LOAD_PID_FILE" ]]; then
    echo "[FAIL] Load generator PID file tidak ditemukan."
    exit 1
fi

LOAD_PID="$(cat "$LOAD_PID_FILE")"

if [[ ! "$LOAD_PID" =~ ^[0-9]+$ ]]; then
    echo "[FAIL] Load generator PID tidak valid."
    exit 1
fi

if is_running "$LOAD_PID"; then
    echo "[FAIL] Load generator masih berjalan."
    ps -p "$LOAD_PID" -o pid,ppid,stat,cmd
    exit 1
fi

echo "[PASS] Load generator process sudah berhenti."

if pgrep -af "[l]oad-generator.py ${APP_PORT} " >/dev/null; then
    echo "[FAIL] Ditemukan load generator lain yang masih berjalan."
    pgrep -af "[l]oad-generator.py ${APP_PORT} "
    exit 1
fi

echo "[PASS] Tidak ditemukan load generator aktif."

echo ""
echo "=== SYSTEM CONDITION ==="
uptime

echo ""
echo "=== APPLICATION PROCESS ==="
ps -p "$APP_PID" -o pid,ppid,user,%cpu,%mem,stat,cmd

echo ""
echo "[PASS] Verification LNX-001 selesai."
