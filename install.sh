#!/usr/bin/env bash
set -e

INSTALL_DIR="${1:-$HOME/.local/bin}"

mkdir -p "$INSTALL_DIR"
cp new-bevy-game "$INSTALL_DIR/new-bevy-game"
chmod +x "$INSTALL_DIR/new-bevy-game"

echo "Installed to $INSTALL_DIR/new-bevy-game"

if ! echo "$PATH" | grep -q "$INSTALL_DIR"; then
  echo "Note: $INSTALL_DIR is not in your PATH. Add this to your shell config:"
  echo "  export PATH=\"$INSTALL_DIR:\$PATH\""
fi
