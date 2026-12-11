# GnoDots

macOS-style window buttons for GNOME, inside a round pill, with hover and press animations.

![GnoDots Preview](preview.gif)

## Install

```bash
git clone https://github.com/walid-rouibah/GnoDots.git
cd GnoDots
chmod +x install.sh uninstall.sh
./install.sh
```

Then log out and log in again. If Firefox was open, restart it.

A backup of your old settings is saved automatically.

## Where it works

| App | Result |
|---|---|
| GNOME apps, Flatpak GTK apps | Full |
| Firefox | Full |
| Brave, Chrome, Chromium, Edge | Colors only, no pill and no animation |
| VS Code, Telegram, Ubuntu App Center | No |

Some apps draw their own buttons, so GnoDots cannot change them.

**Firefox:** if nothing changes, go to Customize toolbar and untick "Title Bar".

**Brave and Chrome:** go to Settings, Appearance, and choose the GTK theme.

## Uninstall

Go back to how things were before:

```bash
./uninstall.sh
```

Remove only GnoDots:

```bash
./uninstall.sh --clean
```

Then log out and log in again.

## Delete the backup (optional)

Only do this if you want to keep GnoDots:

```bash
rm -rf ~/.local/share/gnodots
```
