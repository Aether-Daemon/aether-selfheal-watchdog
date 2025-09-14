# 🛡️ Self-Healing Watchdog

Keep your Aether host alive: monitor NVIDIA & HID logs, auto-heal when needed, and email what happened.

## Quick Start
```bash
# install prerequisites (optional)
sudo apt-get update && sudo apt-get install -y msmtp mailutils shellcheck shfmt

# install
chmod +x scripts/*.sh
./scripts/install.sh

# status
./scripts/status.sh

# safe mode while dev'ing
./scripts/dryrun.sh

# daily-driver middle ground
./scripts/selective.sh

# full unattended host mode
./scripts/hostmode.sh
```
See **ADVANCED.md** for troubleshooting, daily fuse, and regex tightening.
