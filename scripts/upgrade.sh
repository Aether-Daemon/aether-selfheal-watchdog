#!/usr/bin/env bash
set -euo pipefail

CONF="/etc/selfheal/selfheal.conf"

# Read current mode (fallback to observer)
prev_mode="$(sudo awk -F\" '/^MODE=/{print $2}' "$CONF" 2>/dev/null || echo observer)"
echo "[*] Current mode: $prev_mode"

echo "[*] Forcing OBSERVER mode for a safe upgrade..."
sudo sed -i 's/^MODE=.*/MODE="observer"/' "$CONF" || true

echo "[*] Stopping service..."
sudo systemctl stop selfheal-watchdog.service || true

echo "[*] Pulling latest from origin/main..."
git checkout -q main || true
git pull --ff-only origin main || true

echo "[*] Reinstalling watchdog..."
chmod +x scripts/install.sh
./scripts/install.sh

echo "[*] Starting service in observer mode..."
sudo systemctl start selfheal-watchdog.service || true

if [[ "$prev_mode" != "observer" ]]; then
  echo "[*] Restoring previous mode: $prev_mode"
  sudo sed -i "s/^MODE=.*/MODE=\"$prev_mode\"/" "$CONF"
  sudo systemctl restart selfheal-watchdog.service || true
fi

echo
echo "[*] Status after upgrade:"
./scripts/status.sh || true
