#!/bin/bash
# GnoDots uninstaller
#   ./uninstall.sh          -> go back EXACTLY to the state before install.sh (uses the saved backup)
#   ./uninstall.sh --clean  -> just remove everything GnoDots added (keeps your other settings)
set -e

BK="$HOME/.local/share/gnodots/backup"
CFG="$HOME/.config"

strip_block() {
    if [ -f "$1" ]; then
        sed -i '/>>> GnoDots START >>>/,/<<< GnoDots END <<</d' "$1"
    fi
}

remove_if_empty() {
    if [ -f "$1" ] && [ ! -s "$1" ]; then
        rm -f "$1"
    fi
}

clean_mode() {
    gsettings reset org.gnome.desktop.wm.preferences button-layout

    BASES=("$CFG")
    for d in "$HOME"/snap/*/; do
        [ -d "$d/current/.config" ] && BASES+=("$d/current/.config")
    done
    for b in "${BASES[@]}"; do
        for v in gtk-3.0 gtk-4.0; do
            strip_block "$b/$v/gtk.css"
            remove_if_empty "$b/$v/gtk.css"
            rm -rf "$b/$v/mac-buttons"
        done
    done

    for root in "$HOME/.mozilla/firefox" "$HOME/.config/mozilla/firefox" \
                "$HOME/snap/firefox/common/.mozilla/firefox" \
                "$HOME/.var/app/org.mozilla.firefox/.mozilla/firefox"; do
        [ -d "$root" ] || continue
        while IFS= read -r f; do
            p=$(dirname "$f")
            strip_block "$p/chrome/userChrome.css"; remove_if_empty "$p/chrome/userChrome.css"
            strip_block "$p/user.js";               remove_if_empty "$p/user.js"
        done < <(find "$root" -maxdepth 2 -name prefs.js 2>/dev/null)
    done

    OV="$HOME/.local/share/flatpak/overrides/global"
    if [ -f "$OV" ]; then
        sed -i 's#xdg-config/gtk-[34]\.0:ro;\{0,1\}##g' "$OV"
        sed -i '/^filesystems=;*$/d' "$OV"
        if ! grep -q '=' "$OV"; then rm -f "$OV"; fi
    fi
}

restore_mode() {
    while IFS='|' read -r kind n p; do
        case "$kind" in
            P) rm -rf "$p"; mkdir -p "$(dirname "$p")"; cp -a "$BK/files/$n" "$p" ;;
            A) rm -rf "$p"; rmdir "$(dirname "$p")" 2>/dev/null || true ;;
        esac
    done < "$BK/manifest"

    layout=$(cat "$BK/button-layout")
    gsettings set org.gnome.desktop.wm.preferences button-layout "$layout"
    rm -rf "$HOME/.local/share/gnodots"
}

if [ "$1" = "--clean" ]; then
    clean_mode
    rm -rf "$HOME/.local/share/gnodots"
    echo "GnoDots fully removed."
elif [ -f "$BK/manifest" ]; then
    restore_mode
    echo "Everything is back exactly as it was before install.sh."
else
    echo "No backup found, doing a clean removal instead."
    clean_mode
fi

echo "Log out and log in again (and restart Firefox)."
