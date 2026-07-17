#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
BIN_DIR="$HOME/.local/bin"
ICON_DIR="$DATA_HOME/icons"
APPLICATION_DIR="$DATA_HOME/applications"

if ! command -v python3 >/dev/null 2>&1; then
    echo "Error: python3 is required." >&2
    exit 1
fi

if ! python3 -c 'import gi, uinput' >/dev/null 2>&1; then
    echo "Error: the Python GTK and uinput modules are missing." >&2
    echo "Ubuntu/Debian: sudo apt install python3-gi gir1.2-gtk-3.0 python3-uinput" >&2
    exit 1
fi

install -Dm755 "$SCRIPT_DIR/flexboard" "$BIN_DIR/flexboard"
install -Dm644 "$SCRIPT_DIR/assets/flexboard.svg" "$ICON_DIR/flexboard.svg"
install -Dm644 "$SCRIPT_DIR/packaging/flexboard.desktop" "$APPLICATION_DIR/flexboard.desktop"

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPLICATION_DIR"
fi

echo "FlexBoard installed in $BIN_DIR/flexboard"

if [[ ! -w /dev/uinput ]]; then
    echo
    echo "Warning: /dev/uinput is not writable by the current user."
    echo "Complete the uinput setup from README.md, then log out and back in."
fi
