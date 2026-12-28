# SiteGoose Linux Installer

Double-click a downloaded app on Linux and it installs. It works with `.deb` files and AppImages, and you don't type any commands.

On Ubuntu, double-clicking a `.deb` can open the archive viewer instead of installing it, and an AppImage often won't start until you change its file permissions. This small script fixes both.

![Double-clicking an AppImage, installing it, moving the download to the trash and opening the app](docs/demo.gif)

## Set it up

You only do this once.

**Ubuntu, Debian, Mint and others that use `.deb`:**

1. Download the `.deb` from the [latest release](https://github.com/StevieC87/sitegoose-linux-installer/releases/latest).
2. Install it. If double-clicking doesn't work yet (that's what this fixes), open a terminal and run:
   ```sh
   sudo apt install ~/Downloads/sitegoose-installer_*_all.deb
   ```

It works for everyone on the computer. If you've already chosen another app for these files, your choice is kept.

**Any other system, or without `sudo`:**

```sh
git clone https://github.com/StevieC87/sitegoose-linux-installer.git
cd sitegoose-linux-installer
./install.sh
```

This sets it up for your user only.

## Install an app

1. Double-click the `.deb` or `.AppImage` file.
2. Click **Install** (a `.deb` says **Update** if you have an older version).
3. For a `.deb`, type your password. An AppImage normally doesn't need it.
4. Click **Open it** when it's done. **Trash the download** moves the file you downloaded to the trash.

If another app opens the file, right-click it, choose **Open With…** and pick **SiteGoose Linux Installer**.

## What it does with a .deb

- Warns you before replacing an app with an older version.
- Lists anything that would be removed.
- Checks that the app can be installed before asking for your password.
- Fetches any other packages the app needs.

## What it does with an AppImage

- Copies it to `~/Applications` and makes it runnable. Your download stays where it is unless you click **Trash the download**.
- Adds it to your apps menu with its own name and icon.
- Asks before replacing a copy you installed earlier.
- Offers to add FUSE 2 if the app needs it and your system uses `apt`.

To remove one, right-click its icon in the apps menu and choose **Remove this app**.

## Good to know

- Only install apps from places you trust. A `.deb` gets full access to your computer while it installs. An AppImage runs with your user's access, and it starts unpacking itself as soon as you click **Install**.
- After updating an app that's open, close it and open it again.
- Some AppImages can't open on Ubuntu 24.04 because the system blocks the sandbox they use. The installer tells you when it sees this. Use the app's `.deb` if there is one.
- If an install fails, a box shows why. The log is in `~/.cache/sitegoose-installer.log`.

## Which systems

| System | .deb | AppImage |
| --- | --- | --- |
| Ubuntu 24.04 with GNOME | Tested | Tested |
| Other Ubuntu versions, Debian, Linux Mint, Pop!_OS, Zorin | Should work, not tested | Should work, not tested |
| Fedora, openSUSE, Arch, Manjaro | No | Should work, not tested |

It needs `zenity`, and `pkexec` for `.deb` files. `install.sh` tells you if something is missing.

## Remove it

If you installed the `.deb`:

```sh
sudo apt remove sitegoose-installer
```

If you used `install.sh`:

```sh
./uninstall.sh
```

This puts back the apps that opened these files before. Apps you installed stay installed. AppImages stay in `~/Applications`, but their **Remove this app** option stops working, so remove the ones you don't want first.

## Similar tools

[Gear Lever](https://github.com/mijorus/gearlever) and [AppImageLauncher](https://github.com/TheAssassin/AppImageLauncher) do much more with AppImages, and GDebi installs `.deb` files. This one is a single small script that covers both.

## Licence

MIT. Made by [SiteGoose](https://sitegoose.com).
