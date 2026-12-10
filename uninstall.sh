#!/bin/bash
set -e

gsettings reset org.gnome.desktop.wm.preferences button-layout

for v in gtk-4.0 gtk-3.0; do
    css_file="$HOME/.config/$v/gtk.css"
    bak_file="$HOME/.config/$v/gtk.css.gnodots-bak"
    btn_dir="$HOME/.config/$v/mac-buttons"

    rm -rf "$btn_dir"

    if [ -f "$bak_file" ]; then
        mv "$bak_file" "$css_file"
    elif [ -f "$css_file" ]; then
        sed -i '/\/\* >>> GnoDots START >>> \*\//,/\/\* <<< GnoDots END <<< \*\//d' "$css_file"
        if [ ! -s "$css_file" ]; then
            rm -f "$css_file"
        fi
    fi
done

echo "Uninstalled. Log out and log in again."
