#!/usr/bin/env bash
# install.sh - install the sai-hyprland-rice configs (Hyprland / Noctalia / Kitty / hypridle / fastfetch / fish)
set -euo pipefail

SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

safe_backup() {
    local target="$1"
    if [ -e "$target" ]; then
        mv "$target" "${target}.bak.${STAMP}"
        echo "Backed up existing: $target -> ${target}.bak.${STAMP}"
    fi
}

echo "==> Hyprland"
mkdir -p "$HOME/.config"
safe_backup "$HOME/.config/hypr"
cp -a "$SRC/hyprland" "$HOME/.config/hypr"

echo "==> Kitty"
safe_backup "$HOME/.config/kitty"
cp -a "$SRC/kitty" "$HOME/.config/kitty"

echo "==> Noctalia"
mkdir -p "$HOME/.local/state/noctalia/community-palettes"
for f in settings.toml state.toml kwin-active-window.js; do
    if [ -f "$HOME/.local/state/noctalia/$f" ]; then
        safe_backup "$HOME/.local/state/noctalia/$f"
    fi
    cp -a "$SRC/noctalia/$f" "$HOME/.local/state/noctalia/$f"
done
cp -a "$SRC/noctalia/community-palettes/." "$HOME/.local/state/noctalia/community-palettes/"

echo "==> fastfetch"
mkdir -p "$HOME/.config/fastfetch/themes"
for f in art.txt config.jsonc; do
    if [ -f "$HOME/.config/fastfetch/$f" ]; then
        safe_backup "$HOME/.config/fastfetch/$f"
    fi
    cp -a "$SRC/fastfetch/$f" "$HOME/.config/fastfetch/$f"
done
cp -a "$SRC/fastfetch/themes/." "$HOME/.config/fastfetch/themes/"

echo "==> fish"
mkdir -p "$HOME/.config/fish"
for f in config.fish fish_variables; do
    if [ -f "$HOME/.config/fish/$f" ]; then
        safe_backup "$HOME/.config/fish/$f"
    fi
    cp -a "$SRC/fish/$f" "$HOME/.config/fish/$f"
done

echo
echo "Done. Log out and back in (or reboot) to apply the configs."
echo "Set your own wallpaper and avatar in Noctalia settings."
