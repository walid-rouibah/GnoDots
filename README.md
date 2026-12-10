# GnoDots

A clean macOS-style window control button theme for **GNOME** (GTK 3 & GTK 4), nested inside a sleek pill container with smooth hover and tactile press animations.

![GnoDots Preview](preview.gif)

## Installation

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/walid-rouibah/GnoDots.git](https://github.com/walid-rouibah/GnoDots.git)
   cd GnoDots
   ```

2. **Run the installer:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

3. **Log out** and **log back in** to apply the changes.

## Flatpak Apps

Flatpak apps do not read GTK config files automatically. To allow them to use GnoDots, run this command once:

```bash
flatpak override --user --filesystem=xdg-config/gtk-3.0:ro --filesystem=xdg-config/gtk-4.0:ro
```

Then restart your Flatpak apps.

## Uninstall

To restore the default GNOME buttons:

```bash
gsettings reset org.gnome.desktop.wm.preferences button-layout
rm -rf ~/.config/gtk-4.0/gtk.css ~/.config/gtk-4.0/mac-buttons
rm -rf ~/.config/gtk-3.0/gtk.css ~/.config/gtk-3.0/mac-buttons
```

Then log out and log back in.
