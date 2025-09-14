#!/usr/bin/env bash
set -euo pipefail
echo "[*] Installing Self-Healing Watchdog..."

sudo install -Dm755 bin/selfheal-watchdog /usr/local/bin/selfheal-watchdog

if [[ ! -f /etc/selfheal/selfheal.conf ]]; then
  sudo install -Dm644 config/selfheal.conf.template /etc/selfheal/selfheal.conf
  echo "[*] Config installed."
else
  read -p "[?] /etc/selfheal/selfheal.conf exists. Overwrite with template? (y/N): " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    sudo install -Dm644 config/selfheal.conf.template /etc/selfheal/selfheal.conf
    echo "[*] Config overwritten."
  else
    echo "[!] Kept existing config."
  fi
fi

if [[ -f /etc/systemd/system/selfheal-watchdog.service ]]; then
  read -p "[?] Systemd unit exists. Overwrite? (y/N): " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    sudo install -Dm644 systemd/selfheal-watchdog.service /etc/systemd/system/selfheal-watchdog.service
  else
    echo "[!] Kept existing unit."
  fi
else
  sudo install -Dm644 systemd/selfheal-watchdog.service /etc/systemd/system/selfheal-watchdog.service
fi

sudo systemctl daemon-reload
sudo systemctl enable --now selfheal-watchdog.service
echo "[*] Done. Status:"
systemctl status selfheal-watchdog -n 10 --no-pager || true
