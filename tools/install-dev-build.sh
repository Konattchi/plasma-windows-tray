#!/usr/bin/env bash
# Install the already-built plugin from ~/.cache/plasma-windows-tray/build,
# keep scripts/verify.sh + restore.sh state consistent, restart plasmashell.
set -euo pipefail
BUILT="${XDG_CACHE_HOME:-$HOME/.cache}/plasma-windows-tray/build/bin/plasma/applets/org.kde.plasma.systemtray.so"
STATE="${XDG_STATE_HOME:-$HOME/.local/state}/plasma-windows-tray/state.env"
[[ -f "$STATE" ]] || { echo "No managed install/backup yet; run scripts/install.sh first."; exit 1; }
source "$STATE"
notify-send -u critical -a "Plasma Windows Tray" -i dialog-password "Password needed" "Installing the rebuilt System Tray" || true
pkexec install -m 755 "$BUILT" "$SYSTEM_PLUGIN"
NEW_SHA="$(sha256sum "$SYSTEM_PLUGIN" | awk '{print $1}')"
sed -i "s/^INSTALLED_MOD_SHA=.*/INSTALLED_MOD_SHA='$NEW_SHA'/" "$STATE"
systemctl --user restart plasma-plasmashell.service
echo "Installed dev build $NEW_SHA"
