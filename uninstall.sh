#!/bin/bash
# Removes the installer and puts back whatever opened .deb files before.
# Apps you installed with it stay installed.
set -e
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
state="${XDG_STATE_HOME:-$HOME/.local/state}/sitegoose-deb-installer"
list="${XDG_CONFIG_HOME:-$HOME/.config}/mimeapps.list"
old=$(cat "$state/previous" 2>/dev/null || true)
rm -f "$HOME/.local/bin/install-deb" "$apps/install-deb.desktop" "$state/previous"
rmdir "$state" 2>/dev/null || true
if command -v update-desktop-database >/dev/null; then update-desktop-database "$apps"; fi
if [ -n "$old" ]; then
  xdg-mime default "$old" application/vnd.debian.binary-package application/x-deb
elif [ -f "$list" ]; then
  sed -i '/=install-deb\.desktop;\?$/d' "$list"
fi
echo "Removed."
