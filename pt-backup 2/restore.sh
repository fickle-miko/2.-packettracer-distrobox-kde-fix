#!/bin/bash
mkdir -p ~/.local/bin ~/.local/share/applications ~/Desktop
cp ~/Documents/pt-backup/launch-pt ~/.local/bin/launch-pt
chmod +x ~/.local/bin/launch-pt
cp ~/Documents/pt-backup/ubuntu-pt-CiscoPacketTracer-9.0.1.desktop ~/.local/share/applications/
cp ~/Documents/pt-backup/ubuntu-pt-CiscoPacketTracer-9.0.1.desktop ~/Desktop/
chmod +x ~/Desktop/ubuntu-pt-CiscoPacketTracer-9.0.1.desktop
update-desktop-database ~/.local/share/applications/
kbuildsycoca6 --noincremental 2>/dev/null || kbuildsycoca5 --noincremental 2>/dev/null
echo "Packet Tracer launcher restored!"
