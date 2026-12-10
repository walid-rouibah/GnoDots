
# GnoDots

A clean macOS-style window control button theme for **GNOME** (GTK 3 & GTK 4), nested inside a sleek pill container with smooth hover and tactile press animations.

![GnoDots Preview](preview.gif)

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/walid-rouibah/GnoDots.git
   cd GnoDots
   ```

2. **Run the installer:**
   ```bash
   chmod +x install.sh
   ./install.sh
   ```

   **Note:** Any previous customizations in your `gtk.css` files are automatically preserved and saved. They will not be lost when installing GnoDots.

3. **Log out** and **log back in** to apply the changes.

## Flatpak Apps

Flatpak apps do not read GTK config files automatically. To allow them to use GnoDots, run this command once:

```bash
flatpak override --user --filesystem=xdg-config/gtk-3.0:ro --filesystem=xdg-config/gtk-4.0:ro
```

Then restart your Flatpak apps.

## Uninstall

To restore the default GNOME buttons and recover your previous `gtk.css` settings, run the included `uninstall.sh` script:

```bash
chmod +x uninstall.sh
./uninstall.sh
```

The script automatically restores the default GNOME window buttons and your previous `gtk.css` configurations.

Then **log out** and **log back in** to apply the changes.
