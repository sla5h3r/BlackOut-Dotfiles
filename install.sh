#!/usr/bin/env bash
set -eu
src=${1:-$(dirname "$0")/config}
dest=$HOME/.config
mkdir -p "$dest" "$HOME/.local/state"
backup=$(mktemp -d "$HOME/.local/state/noir.XXXXXXXX")
echo "Sauvegarde dans $backup"
for app in hypr kitty waybar wofi cava btop; do
    test -d "$src/$app"
    if [[ -e "$dest/$app" || -L "$dest/$app" ]]; then
        mv "$dest/$app" "$backup/"
    fi
    cp -RL "$src/$app" "$dest/"
    chmod -R u+rwX "$dest/$app"
    echo "$app installé"
done
