#!/bin/bash
set -e
mkdir -p ~/.config/gtk-4.0 ~/.config/gtk-3.0
rm -rf ~/.config/gtk-4.0/mac-glass ~/.config/gtk-3.0/mac-glass

# inner symbols
svg() { echo "<svg xmlns='http://www.w3.org/2000/svg' width='56' height='56' viewBox='0 0 14 14'>$1</svg>"; }
for v in gtk-4.0 gtk-3.0; do
    d=~/.config/$v/mac-buttons
    mkdir -p $d
    svg "<path d='M4.8 4.8l4.4 4.4M9.2 4.8L4.8 9.2' stroke='#a3252d' stroke-width='1.25' stroke-linecap='round'/>" > $d/close.svg
    svg "<path d='M4.6 7h4.8' stroke='#8a6400' stroke-width='1.25' stroke-linecap='round'/>" > $d/min.svg
    svg "<path fill='#036b0c' d='M4 4.9Q4 4 4.9 4H7.8Q8.8 4 8.1 4.7L4.7 8.1Q4 8.8 4 7.8ZM10 9.1Q10 10 9.1 10H6.2Q5.2 10 5.9 9.3L9.3 5.9Q10 5.2 10 6.2Z'/>" > $d/max.svg
done

# clean colors without edge dots
RED='linear-gradient(135deg, #ff5a64, #f72a36)'
YELLOW='linear-gradient(135deg, #ffd52e, #f6bd08)'
GREEN='linear-gradient(135deg, #12d657, #02bd40)'

# backup existing gtk.css files before modifying
for v in gtk-4.0 gtk-3.0; do
    css_file="$HOME/.config/$v/gtk.css"
    bak_file="$HOME/.config/$v/gtk.css.gnodots-bak"
    if [ -f "$css_file" ] && [ ! -f "$bak_file" ]; then
        cp "$css_file" "$bak_file"
    fi
    # remove previous GnoDots block if re-running install.sh
    if [ -f "$css_file" ]; then
        sed -i '/\/\* >>> GnoDots START >>> \*\//,/\/\* <<< GnoDots END <<< \*\//d' "$css_file"
    fi
done

# GTK 4
cat >> ~/.config/gtk-4.0/gtk.css <<EOF
/* >>> GnoDots START >>> */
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
/* <<< GnoDots END <<< */
EOF

# GTK 3
cat >> ~/.config/gtk-3.0/gtk.css <<EOF
/* >>> GnoDots START >>> */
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
/* <<< GnoDots END <<< */
EOF

# buttons on the left
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'
echo "Done. Log out and log in again."
