#!/usr/bin/env bash
set -euo pipefail
SERVICE="selfheal-watchdog.service"

if systemctl list-unit-files | grep -q "^${SERVICE}"; then
  sudo systemctl disable --now "${SERVICE}" || true
  sudo systemctl daemon-reload || true
fi

read -p "[?] Remove /usr/local/bin/selfheal-watchdog ? (y/N): " ans
if [[ "$ans" =~ ^[Yy]$ ]]; then sudo rm -f /usr/local/bin/selfheal-watchdog; fi

read -p "[?] Remove /etc/systemd/system/${SERVICE} ? (y/N): " ans
if [[ "$ans" =~ ^[Yy]$ ]]; then sudo rm -f /etc/systemd/system/${SERVICE}; sudo systemctl daemon-reload; fi

if [[ -f /etc/selfheal/selfheal.conf ]]; then
  read -p "[?] Remove /etc/selfheal/selfheal.conf ? (y/N): " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then sudo rm -f /etc/selfheal/selfheal.conf; fi
fi

echo "[*] Uninstall complete."
