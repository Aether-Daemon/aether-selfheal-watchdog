#!/usr/bin/env bash
set -euo pipefail
CONF="/etc/selfheal/selfheal.conf"
LOG="/var/log/selfheal.log"
BIN="/usr/local/bin/selfheal-watchdog"

echo "===== Self-Heal Watchdog Status ====="
if [[ -f "$BIN" ]]; then
  echo -n "[*] Script version: "; $BIN --version || echo "unknown"
else
  echo "[!] Script not installed at $BIN"
fi
echo
if [[ -f "$CONF" ]]; then
  echo "[*] Current config:"
  grep -E '^(MODE|THROTTLE_|DAILY_FUSE_MAX)' "$CONF" || true
else
  echo "[!] Config not found: $CONF"
fi
echo
echo "[*] Service state:"
systemctl is-active selfheal-watchdog || true
systemctl status selfheal-watchdog -n 5 --no-pager || true
echo
echo "[*] Recent log entries:"
[[ -f "$LOG" ]] && tail -n 20 "$LOG" || echo "[!] No log file at $LOG"
echo
echo "[*] Quick mode switchers:"
echo "  ./scripts/dryrun.sh     # observer"
echo "  ./scripts/selective.sh  # selective"
echo "  ./scripts/hostmode.sh   # aether_host"
