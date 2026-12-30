#!/usr/bin/env bash
#
# install.sh - installs probe-hunter for system-wide use
#
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_PATH="$REPO_DIR/probe-hunter.py"
LINK_PATH="/usr/local/bin/probe-hunter"

echo "[*] Installing Python dependencies (system-wide, so sudo can see them)..."
sudo pip3 install --break-system-packages -r "$REPO_DIR/requirements.txt"

echo "[*] Verifying mac_vendor_lookup..."
if ! sudo python3 -c "import mac_vendor_lookup" 2>/dev/null; then
    echo "[!] mac_vendor_lookup missing, installing directly..."
    sudo pip3 install --break-system-packages mac-vendor-lookup
fi
sudo python3 -c "import mac_vendor_lookup" && echo "[+] mac_vendor_lookup OK"

echo "[*] Making probe-hunter.py executable..."
chmod +x "$SCRIPT_PATH"

echo "[*] Symlinking to $LINK_PATH..."
sudo ln -sf "$SCRIPT_PATH" "$LINK_PATH"

echo "[+] Done. Run it with: sudo probe-hunter"
