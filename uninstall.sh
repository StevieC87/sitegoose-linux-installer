#!/bin/bash
# Removes the installer and puts back whatever opened these files before.
# Apps you installed with it stay installed.
set -e
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
state="${XDG_STATE_HOME:-$HOME/.local/state}/sitegoose-installer"
list="${XDG_CONFIG_HOME:-$HOME/.config}/mimeapps.list"
rm -f "${HOME:?}/.local/bin/sitegoose-installer" "${apps:?}/sitegoose-installer.desktop"
if [ -f "$list" ]; then sed -i '/=sitegoose-installer\.desktop;\?$/d' "$list"; fi
for f in "$state"/*; do
  [ -f "$f" ] || continue
  old=$(cat "$f"); m=$(basename "$f"); m=${m/_//}
  if [ -n "$old" ]; then xdg-mime default "$old" "$m"; fi
  rm -f "${state:?}/$(basename "$f")"
done
rmdir "$state" 2>/dev/null || true
if command -v update-desktop-database >/dev/null; then update-desktop-database "$apps"; fi
echo "Removed. Any AppImages you installed are still in $HOME/Applications."
