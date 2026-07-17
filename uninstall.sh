#!/usr/bin/env bash
set -euo pipefail

DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
APPLICATION_DIR="$DATA_HOME/applications"

rm -f "$HOME/.local/bin/flexboard"
rm -f "$DATA_HOME/icons/flexboard.svg"
rm -f "$APPLICATION_DIR/flexboard.desktop"

if [[ "${1:-}" == "--purge" ]]; then
    rm -rf "$HOME/.config/flexboard"
    echo "FlexBoard and its saved settings were removed."
else
    echo "FlexBoard was removed. Saved settings were preserved."
fi

if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPLICATION_DIR"
fi
