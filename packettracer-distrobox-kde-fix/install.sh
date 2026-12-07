#!/bin/bash
set -e
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications" "$HOME/Desktop"
cp "$(dirname "$0")/launch-pt" "$HOME/.local/bin/launch-pt"
chmod +x "$HOME/.local/bin/launch-pt"
find "$HOME/.local/share/applications" "$HOME/Desktop" -maxdepth 1 -iname "*PacketTracer*.desktop" 2>/dev/null | while read -r f; do sed -i "s|^Exec=.*|Exec=$HOME/.local/bin/launch-pt %f|" "$f"; chmod +x "$f"; done
update-desktop-database "$HOME/.local/share/applications/" 2>/dev/null || true
kbuildsycoca6 --noincremental 2>/dev/null || true
echo "Done!"
