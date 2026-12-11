#!/bin/bash
# GnoDots installer
# - Takes a snapshot of everything it touches (first run only) so uninstall.sh can go back exactly.
# - Applies the style to: GTK 3/4 apps, Flatpak apps, Snap apps (best effort), Firefox (deb/snap/flatpak).
set -e

if [ "$(id -u)" -eq 0 ]; then
    echo "Do not run this with sudo. Run it as your normal user: ./install.sh"
    exit 1
fi

CFG="$HOME/.config"
BK="$HOME/.local/share/gnodots/backup"
START='/* >>> GnoDots START >>> */'
END='/* <<< GnoDots END <<< */'

# ---------------------------------------------------------------- helpers
strip_block() {
    if [ -f "$1" ]; then
        sed -i '/>>> GnoDots START >>>/,/<<< GnoDots END <<</d' "$1"
    fi
}

enc() { printf '%s' "$1" | sed 's/</%3C/g;s/>/%3E/g;s/#/%23/g'; }
svg_wrap() { echo "<svg xmlns='http://www.w3.org/2000/svg' width='56' height='56' viewBox='0 0 14 14'>$1</svg>"; }

ICON_CLOSE="<path d='M4.8 4.8l4.4 4.4M9.2 4.8L4.8 9.2' stroke='#a3252d' stroke-width='1.25' stroke-linecap='round'/>"
ICON_MIN="<path d='M4.6 7h4.8' stroke='#8a6400' stroke-width='1.25' stroke-linecap='round'/>"
ICON_MAX="<path fill='#036b0c' d='M4 4.9Q4 4 4.9 4H7.8Q8.8 4 8.1 4.7L4.7 8.1Q4 8.8 4 7.8ZM10 9.1Q10 10 9.1 10H6.2Q5.2 10 5.9 9.3L9.3 5.9Q10 5.2 10 6.2Z'/>"

RED='linear-gradient(135deg, #ff5a64, #f72a36)'
YELLOW='linear-gradient(135deg, #ffd52e, #f6bd08)'
GREEN='linear-gradient(135deg, #12d657, #02bd40)'

write_icons() {
    svg_wrap "$ICON_CLOSE" > "$1/close.svg"
    svg_wrap "$ICON_MIN"   > "$1/min.svg"
    svg_wrap "$ICON_MAX"   > "$1/max.svg"
}

# ---------------------------------------------------------------- CSS blocks
gtk4_css() {
cat <<EOF
$START
windowcontrols {
    background-color: alpha(@theme_fg_color, 0.10);
    border: none;
    border-radius: 999px;
    padding: 3px 5px;
    box-shadow: none;
}
windowcontrols > button {
    background: none;
    box-shadow: none;
    border: none;
    padding: 0;
    margin: 0 3px;
    min-width: 18px;
    min-height: 18px;
    transition: transform 140ms ease;
}
windowcontrols > button > image {
    min-width: 12px;
    min-height: 12px;
    padding: 2px;
    border-radius: 50%;
    -gtk-icon-size: 10px;
    color: transparent;
    background-size: 100% 100%;
    box-shadow: none;
    transition: transform 140ms ease;
}
windowcontrols > button.close > image    { background-image: $RED; }
windowcontrols > button.minimize > image { background-image: $YELLOW; }
windowcontrols > button.maximize > image { background-image: $GREEN; }
windowcontrols > button:backdrop > image { background-image: none; background-color: #b5b5b5; box-shadow: none; }

windowcontrols > button.close:hover > image    { background-image: url("mac-buttons/close.svg"), $RED; }
windowcontrols > button.minimize:hover > image { background-image: url("mac-buttons/min.svg"), $YELLOW; }
windowcontrols > button.maximize:hover > image { background-image: url("mac-buttons/max.svg"), $GREEN; }

/* Hover: Expand */
windowcontrols > button:hover { transform: scale(1.18); }
/* Press: Shrink */
windowcontrols > button:active { transform: scale(0.88); }
$END
EOF
}

gtk3_css() {
cat <<EOF
$START
headerbar button.titlebutton,
.titlebar button.titlebutton {
    min-width: 14px;
    min-height: 14px;
    padding: 0;
    margin: 0 4px;
    border: none;
    border-radius: 50%;
    box-shadow: none;
    color: transparent;
    -gtk-icon-shadow: none;
    background-size: 100% 100%;
    transition: all 140ms ease;
}
button.titlebutton image { background: none; box-shadow: none; padding: 0; color: transparent; }

headerbar button.titlebutton.close, .titlebar button.titlebutton.close       { background-image: $RED; }
headerbar button.titlebutton.minimize, .titlebar button.titlebutton.minimize { background-image: $YELLOW; }
headerbar button.titlebutton.maximize, .titlebar button.titlebutton.maximize { background-image: $GREEN; }
headerbar button.titlebutton:backdrop, .titlebar button.titlebutton:backdrop { background-image: none; background-color: #b5b5b5; }

headerbar button.titlebutton.close:hover, .titlebar button.titlebutton.close:hover       { background-image: url("mac-buttons/close.svg"), $RED; }
headerbar button.titlebutton.minimize:hover, .titlebar button.titlebutton.minimize:hover { background-image: url("mac-buttons/min.svg"), $YELLOW; }
headerbar button.titlebutton.maximize:hover, .titlebar button.titlebutton.maximize:hover { background-image: url("mac-buttons/max.svg"), $GREEN; }

button.titlebutton:hover  { min-width: 17px; min-height: 17px; }
button.titlebutton:active { min-width: 12px; min-height: 12px; }
$END
EOF
}

firefox_css() {
    local C M X
    C="data:image/svg+xml,$(enc "$(svg_wrap "$ICON_CLOSE")")"
    M="data:image/svg+xml,$(enc "$(svg_wrap "$ICON_MIN")")"
    X="data:image/svg+xml,$(enc "$(svg_wrap "$ICON_MAX")")"
cat <<EOF
$START
.titlebar-buttonbox {
    background-color: rgba(128, 128, 128, 0.18) !important;
    border-radius: 999px !important;
    padding: 3px 5px !important;
    margin: 6px 8px !important;
    align-self: center !important;
    align-items: center !important;
}
.titlebar-button {
    appearance: none !important;
    -moz-appearance: none !important;
    background: none !important;
    border: none !important;
    box-shadow: none !important;
    padding: 0 !important;
    margin: 0 3px !important;
    min-width: 18px !important;
    min-height: 18px !important;
    transition: transform 140ms ease !important;
}
.titlebar-button > .toolbarbutton-icon {
    list-style-image: none !important;
    width: 16px !important;
    height: 16px !important;
    padding: 0 !important;
    margin: 0 !important;
    border-radius: 50% !important;
    background-size: 100% 100% !important;
    background-repeat: no-repeat !important;
    fill: transparent !important;
    color: transparent !important;
}
.titlebar-close > .toolbarbutton-icon { background-image: $RED !important; }
.titlebar-min > .toolbarbutton-icon   { background-image: $YELLOW !important; }
.titlebar-max > .toolbarbutton-icon,
.titlebar-restore > .toolbarbutton-icon { background-image: $GREEN !important; }

.titlebar-close:hover > .toolbarbutton-icon { background-image: url("$C"), $RED !important; }
.titlebar-min:hover > .toolbarbutton-icon   { background-image: url("$M"), $YELLOW !important; }
.titlebar-max:hover > .toolbarbutton-icon,
.titlebar-restore:hover > .toolbarbutton-icon { background-image: url("$X"), $GREEN !important; }

:root:-moz-window-inactive .titlebar-button > .toolbarbutton-icon {
    background-image: none !important;
    background-color: #b5b5b5 !important;
}
/* Firefox has two "maximize" buttons (max + restore): show only the right one */
:root:not([sizemode="maximized"]):not([sizemode="fullscreen"]) .titlebar-restore { display: none !important; }
:root[sizemode="maximized"] .titlebar-max { display: none !important; }

.titlebar-button:hover  { transform: scale(1.18) !important; }
.titlebar-button:active { transform: scale(0.88) !important; }
$END
EOF
}

firefox_userjs() {
cat <<EOF
$START
user_pref("toolkit.legacyUserProfileCustomizations.stylesheet", true);
$END
EOF
}

# ---------------------------------------------------------------- what we touch
GTK_BASES=("$CFG")
for d in "$HOME"/snap/*/; do
    [ -d "$d" ] || continue
    name=$(basename "$d")
    case "$name" in
        core*|bare|snapd*|gnome-*|gtk-*|mesa-*|firefox) continue ;;
    esac
    [ -d "$d/current" ] && GTK_BASES+=("$d/current/.config")
done

FF_PROFILES=()
for root in "$HOME/.mozilla/firefox" "$HOME/.config/mozilla/firefox" \
            "$HOME/snap/firefox/common/.mozilla/firefox" \
            "$HOME/.var/app/org.mozilla.firefox/.mozilla/firefox"; do
    [ -d "$root" ] || continue
    while IFS= read -r f; do
        FF_PROFILES+=("$(dirname "$f")")
    done < <(find "$root" -maxdepth 2 -name prefs.js 2>/dev/null)
done

FLATPAK_OVERRIDE="$HOME/.local/share/flatpak/overrides/global"

TARGETS=()
for b in "${GTK_BASES[@]}"; do
    for v in gtk-3.0 gtk-4.0; do
        TARGETS+=("$b/$v/gtk.css" "$b/$v/mac-buttons")
    done
done
for p in "${FF_PROFILES[@]}"; do
    TARGETS+=("$p/chrome/userChrome.css" "$p/user.js")
done
TARGETS+=("$FLATPAK_OVERRIDE")

# ---------------------------------------------------------------- 1) snapshot (first run only)
if [ ! -f "$BK/manifest" ]; then
    mkdir -p "$BK/files"
    : > "$BK/manifest.tmp"
    for p in "${TARGETS[@]}"; do
        n=$(printf '%s' "$p" | md5sum | cut -c1-16)
        if [ -e "$p" ]; then
            cp -a "$p" "$BK/files/$n"
            echo "P|$n|$p" >> "$BK/manifest.tmp"
        else
            echo "A|$n|$p" >> "$BK/manifest.tmp"
        fi
    done
    gsettings get org.gnome.desktop.wm.preferences button-layout > "$BK/button-layout"
    mv "$BK/manifest.tmp" "$BK/manifest"
    echo "[1/5] Backup saved in $BK"
else
    echo "[1/5] Backup already exists (kept as is)."
fi

# ---------------------------------------------------------------- 2) GTK 3/4 (+ Snap folders)
for base in "${GTK_BASES[@]}"; do
    for v in gtk-3.0 gtk-4.0; do
        mkdir -p "$base/$v/mac-buttons"
        write_icons "$base/$v/mac-buttons"
        strip_block "$base/$v/gtk.css"
    done
    gtk4_css >> "$base/gtk-4.0/gtk.css"
    gtk3_css >> "$base/gtk-3.0/gtk.css"
done
echo "[2/5] GTK 3/4 applied (${#GTK_BASES[@]} location(s), including Snap apps found)."

# ---------------------------------------------------------------- 3) Flatpak
if command -v flatpak >/dev/null 2>&1; then
    flatpak override --user --filesystem=xdg-config/gtk-3.0:ro --filesystem=xdg-config/gtk-4.0:ro
    echo "[3/5] Flatpak apps allowed to read the style."
else
    echo "[3/5] Flatpak not installed, skipped."
fi

# ---------------------------------------------------------------- 4) Firefox
if [ "${#FF_PROFILES[@]}" -gt 0 ]; then
    for p in "${FF_PROFILES[@]}"; do
        mkdir -p "$p/chrome"
        strip_block "$p/chrome/userChrome.css"
        firefox_css >> "$p/chrome/userChrome.css"
        strip_block "$p/user.js"
        firefox_userjs >> "$p/user.js"
    done
    echo "[4/5] Firefox styled (${#FF_PROFILES[@]} profile(s))."
else
    echo "[4/5] No Firefox profile found, skipped."
fi

# ---------------------------------------------------------------- 5) buttons on the left
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
echo "[5/5] Buttons moved to the left."

echo
if pgrep -x firefox >/dev/null 2>&1 || pgrep -x firefox-bin >/dev/null 2>&1; then
    echo "Firefox is open: close it completely and open it again."
fi
echo "Done. Log out and log in again."
echo "Not happy with the result? Run ./uninstall.sh to go back exactly to how things were before."
