# GnoDots

Clean, macOS-style window control dots (`close`, `minimize`, `maximize`) for **GNOME** desktop environments on Linux. Built with pure CSS and crisp SVG icons, **GnoDots** brings smooth, responsive window controls to your desktop without edge glare or visual artifacts.

---

## Preview

![GnoDots Preview](preview.gif)

---

## Features & Animations

- **Smooth Hover Expansion:** Passing the cursor over any button gently scales it up (`1.18x` on GTK 4) while revealing crisp custom SVG symbols (`×`, `−`, and diagonal expand arrows).
- **Tactile Press Feedback:** Clicking and holding a button subtly shrinks it (`0.88x` on GTK 4) to give a responsive, physical press feel.
- **Clean Edges (Zero Glare):** Carefully tuned gradients and shadow-free borders eliminate the tiny white edge dots/glare often caused by GTK's circular rendering.
- **Unfocused Window State (Backdrop):** When a window is inactive in the background, the dots automatically switch to a minimal neutral gray (`#b5b5b5`), just like macOS.
- **Left-Aligned Layout:** Automatically places the buttons on the top-left corner of your windows (`close,minimize,maximize:`).

---

## Compatibility (What Is Supported & What Is Not)

### Supported
- **GNOME Desktop Environment** (Ubuntu, Fedora, Debian, Arch, etc.).
- **GTK 4 & Libadwaita apps** (e.g., Files/Nautilus, Settings, Text Editor, Console) — includes the pill container background and smooth scale transitions.
- **GTK 3 apps** (e.g., older native GNOME/GTK utilities) — includes circular gradient dots, SVG hover icons, and size transitions.

### Not Supported (Limitations)
- **Qt / KDE apps** (e.g., VLC, OBS Studio, qBittorrent) — these use a separate UI toolkit and do not read GTK CSS files.
- **Custom / Non-GTK Titlebars** (e.g., Google Chrome, Brave, VS Code, Electron apps) unless configured to use the system titlebar.
- **Snap / Flatpak apps with strict sandboxing** — some sandboxed apps may ignore `~/.config/gtk-3.0` or `~/.config/gtk-4.0` unless given filesystem override permissions.

---

## Installation (Beginner-Friendly Guide)

### Step 1: Open the Terminal
Press `Ctrl + Alt + T` on your keyboard to open the Terminal.

### Step 2: Download GnoDots
Copy and paste these commands into the Terminal and press `Enter`:

```bash
git clone [https://github.com/walid-rouibah/GnoDots.git](https://github.com/walid-rouibah/GnoDots.git)
cd GnoDots
```

*(If `git` is not installed, you can click the green **Code** button at the top of this page, choose **Download ZIP**, extract it, and open the Terminal inside the extracted folder.)*

### Step 3: Run the Installer
Make the script executable and run it:

```bash
chmod +x install.sh
./install.sh
```

### Step 4: Apply Changes
**Log out** of your desktop session and **log back in** (or restart your computer) so all open apps and GNOME Shell reload the new button layout and styles.

---

## Uninstall / Reset to Default

If you ever want to return to the original GNOME window buttons, open the Terminal and run:

```bash
gsettings reset org.gnome.desktop.wm.preferences button-layout
rm -rf ~/.config/gtk-4.0/gtk.css ~/.config/gtk-4.0/mac-buttons
rm -rf ~/.config/gtk-3.0/gtk.css ~/.config/gtk-3.0/mac-buttons
```

Then log out and log back in.

---

## License

This project is licensed under the [MIT License](LICENSE).
