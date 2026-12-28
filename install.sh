#!/bin/bash
# Sets up double-click installing of .deb and AppImage files, for the current user only. No sudo.
set -e
here=$(cd "$(dirname "$0")" && pwd)
bin="$HOME/.local/bin"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
state="${XDG_STATE_HOME:-$HOME/.local/state}/sitegoose-installer"

need="zenity xdg-mime gtk-launch notify-send flock awk gio"
types="application/vnd.appimage application/x-iso9660-appimage"
# Only systems with apt can install .deb files; the rest get AppImages.
if command -v apt-get >/dev/null; then
  need="$need pkexec dpkg-deb"
  types="$types application/vnd.debian.binary-package application/x-deb"
fi
missing=""
for t in $need; do command -v "$t" >/dev/null || missing="$missing $t"; done
if [ -n "$missing" ]; then
  echo "Missing:$missing"
  echo "On Ubuntu: sudo apt install pkexec zenity xdg-utils libgtk-3-bin libnotify-bin libglib2.0-bin"
  exit 1
fi

mkdir -p "$bin" "$apps" "$state"
# Remember what opened each kind of file before, so uninstall.sh can put it back.
for m in $types; do
  old=$(xdg-mime query default "$m")
  case "$old" in
    sitegoose-installer.desktop) ;;
    install-deb.desktop) # the first version of this tool
      cp "${XDG_STATE_HOME:-$HOME/.local/state}/sitegoose-deb-installer/previous" "$state/${m//\//_}" 2>/dev/null || true ;;
    *) printf '%s\n' "$old" > "$state/${m//\//_}" ;;
  esac
done

install -m755 "$here/sitegoose-installer" "$bin/.sitegoose-installer.new"
mv "$bin/.sitegoose-installer.new" "$bin/sitegoose-installer"
cat > "$apps/sitegoose-installer.desktop" <<END
[Desktop Entry]
Type=Application
Name=SiteGoose Linux Installer
Comment=Install a downloaded .deb or AppImage
Exec="$bin/sitegoose-installer" %f
Icon=system-software-install
Terminal=false
NoDisplay=true
MimeType=$(printf '%s;' $types)
END
xdg-mime default sitegoose-installer.desktop $types
# Clear out the first version, which only did .deb files.
rm -f "${bin:?}/install-deb" "${apps:?}/install-deb.desktop"
if command -v update-desktop-database >/dev/null; then update-desktop-database "$apps"; fi
echo "Done. Double-click a .deb or AppImage file to install it."
