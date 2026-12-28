#!/bin/bash
# Builds the installer's own .deb into dist/. Usage: ./build-deb.sh 1.0.0
set -e
umask 022
v=${1:?Usage: ./build-deb.sh VERSION}
cd "$(dirname "$0")"
b=$(mktemp -d); trap 'rm -rf -- "${b:?}"' EXIT
chmod 755 "$b"
install -Dm755 sitegoose-installer "$b/usr/bin/sitegoose-installer"
install -Dm644 LICENSE "$b/usr/share/doc/sitegoose-installer/copyright"
mkdir -p "$b/usr/share/applications" "$b/DEBIAN" dist
cat > "$b/usr/share/applications/sitegoose-installer.desktop" <<END
[Desktop Entry]
Type=Application
Name=SiteGoose Linux Installer
Comment=Install a downloaded .deb or AppImage
Exec=/usr/bin/sitegoose-installer %f
Icon=system-software-install
Terminal=false
NoDisplay=true
MimeType=application/vnd.appimage;application/x-iso9660-appimage;application/vnd.debian.binary-package;application/x-deb;
END
cat > "$b/DEBIAN/control" <<END
Package: sitegoose-installer
Version: $v
Architecture: all
Section: utils
Priority: optional
Maintainer: SiteGoose <92942489+StevieC87@users.noreply.github.com>
Homepage: https://github.com/StevieC87/sitegoose-linux-installer
Depends: zenity, pkexec | policykit-1, libgtk-3-bin, libnotify-bin, libglib2.0-bin, util-linux
Description: Double-click a .deb or AppImage to install it
 Opens downloaded .deb files and AppImages with a small installer:
 no commands to type.
END
# The system-wide default. A person's own "Open With" choice still wins.
cat > "$b/DEBIAN/postinst" <<'END'
#!/bin/sh
set -e
[ "$1" = configure ] || exit 0
f=/etc/xdg/mimeapps.list
grep -qs '=sitegoose-installer\.desktop$' "$f" && exit 0
mkdir -p /etc/xdg
grep -qs '^\[Default Applications\]' "$f" || printf '[Default Applications]\n' >> "$f"
for m in application/x-deb application/vnd.debian.binary-package application/x-iso9660-appimage application/vnd.appimage; do
  # Leave a default the administrator already set.
  grep -qs "^$m=" "$f" || sed -i "/^\[Default Applications\]/a $m=sitegoose-installer.desktop" "$f"
done
END
cat > "$b/DEBIAN/prerm" <<'END'
#!/bin/sh
set -e
[ "$1" = remove ] || exit 0
f=/etc/xdg/mimeapps.list
[ -f "$f" ] || exit 0
sed -i '/=sitegoose-installer\.desktop$/d' "$f"
# Remove the file if we were the only thing in it.
if ! grep -v '^\[Default Applications\]$' "$f" | grep -q '[^[:space:]]'; then rm -f /etc/xdg/mimeapps.list; fi
END
chmod 755 "$b/DEBIAN/postinst" "$b/DEBIAN/prerm"
dpkg-deb --root-owner-group -b "$b" "dist/sitegoose-installer_${v}_all.deb"
