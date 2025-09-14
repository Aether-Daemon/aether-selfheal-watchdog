#!/usr/bin/env bash
set -euo pipefail
CONF="/etc/selfheal/selfheal.conf"
[[ -f "$CONF" ]] || { echo "[!] $CONF not found"; exit 1; }
sudo sed -i 's/^MODE=.*/MODE="selective"/' "$CONF"
echo "[*] MODE set to selective"
sudo systemctl restart selfheal-watchdog.service
if [[ -x ./scripts/status.sh ]]; then ./scripts/status.sh; fi
