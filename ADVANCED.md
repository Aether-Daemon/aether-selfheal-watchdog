# ⚙️ Advanced Guide

## Health Check & Safe Tests
```bash
sudo systemctl is-active selfheal-watchdog
sudo journalctl -u selfheal-watchdog -n 50 -f

# safe tests (observer mode)
sudo bash -c 'echo "[TEST] NVRM: Xid 109" >> /var/log/nvidia_watch.log'
sudo bash -c 'echo "Sim -> /sys/bus/usb/devices/3-13.3/power/control = auto" >> /var/log/hid_power.log'
sudo tail -n 80 /var/log/selfheal.log
```

## Modes
- `observer` → logs/email only
- `selective` → HID heal (whitelist only) + NVIDIA observed
- `aether_host` → GPU reset first, fallback gdm restart (throttled), HID selective

## Daily Fuse
Set in `/etc/selfheal/selfheal.conf`:
```bash
DAILY_FUSE_MAX=3
```

## Common Patterns
- `NVRM: Xid <code>` → GPU issue
- `fallen off the bus` → driver crash
- `.../power/control = auto` → HID autosuspend
