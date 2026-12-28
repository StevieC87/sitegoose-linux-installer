# SiteGoose Deb Installer

Double-click a downloaded `.deb` file on Ubuntu and it installs. No terminal commands.

Ubuntu can open `.deb` files in the archive viewer instead of installing them. This small script fixes that.

## Set it up

You do this once, in a terminal:

```sh
git clone https://github.com/StevieC87/sitegoose-deb-installer.git
cd sitegoose-deb-installer
./install.sh
```

It installs for your user only and doesn't need `sudo`.

## Use it

1. Double-click a `.deb` file.
2. Click **Install** (or **Update**, if you have an older version).
3. Type your password.
4. Click **Open it** when it's done.

If the archive viewer still opens, right-click the file, choose **Open With…** and pick **SiteGoose Deb Installer**.

## What it checks for you

- It warns you before replacing an app with an older version.
- It lists anything that would be removed.
- It checks that the app can be installed before asking for your password.
- It fetches any other packages the app needs.
- It runs one install at a time, so a second double-click does no harm.

If an install fails, a box shows why. The full log is in `~/.cache/install-deb.log`.

## Good to know

- Only install `.deb` files from places you trust. A package gets full access to your computer while it installs, here or in the terminal.
- After updating an app that's open, close it and open it again.
- It only handles `.deb` files. It doesn't update Snap, Flatpak or AppImage copies of an app.

## Needs

Made on Ubuntu 24.04 with GNOME; not tested on other versions. It uses `apt`, `pkexec` and `zenity`, and `install.sh` tells you if something is missing.

## Remove it

```sh
./uninstall.sh
```

This puts back the app that opened `.deb` files before. Apps you installed stay installed.

## Licence

MIT. Made by [SiteGoose](https://sitegoose.com).
