#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/Desktop"
DESKTOP_FILE="$HOME/Desktop/Cells.desktop"

cat > "$DESKTOP_FILE" <<DESK
[Desktop Entry]
Type=Application
Name=Cell Flow Simulator
Comment=Launch the cell simulation
Exec=sh -c 'cd "$SCRIPT_DIR" && ./run.sh'
Terminal=true
DESK

chmod +x "$DESKTOP_FILE"
echo "Shortcut created at $DESKTOP_FILE"
