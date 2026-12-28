#!/bin/bash
# Sets up double-click installing of .deb files, for the current user only. No sudo.
set -e
here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
state="${XDG_STATE_HOME:-$HOME/.local/state}/sitegoose-deb-installer"
mime=application/vnd.debian.binary-package

missing=""
for t in apt-get dpkg-deb pkexec zenity xdg-mime gtk-launch notify-send flock; do
  command -v "$t" >/dev/null || missing="$missing $t"
done
if [ -n "$missing" ]; then
  echo "Missing:$missing"
  echo "On Ubuntu: sudo apt install pkexec zenity xdg-utils libgtk-3-bin libnotify-bin"
  exit 1
fi

mkdir -p "$bin" "$apps" "$state"
# Remember what opened .deb files before, so uninstall.sh can put it back.
old=$(xdg-mime query default "$mime")
if [ "$old" != install-deb.desktop ]; then printf '%s\n' "$old" > "$state/previous"; fi

install -m755 "$here/install-deb" "$bin/.install-deb.new"
mv "$bin/.install-deb.new" "$bin/install-deb"
cat > "$apps/install-deb.desktop" <<END
[Desktop Entry]
Type=Application
Name=SiteGoose Deb Installer
Comment=Install a downloaded .deb file
Exec="$bin/install-deb" %f
Icon=system-software-install
Terminal=false
NoDisplay=true
MimeType=application/vnd.debian.binary-package;application/x-deb;
END
if command -v update-desktop-database >/dev/null; then update-desktop-database "$apps"; fi
xdg-mime default install-deb.desktop "$mime" application/x-deb
echo "Done. Double-click any .deb file to install it."
