#!/usr/bin/env bash

set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Create symbolic link
link() {
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"

    if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
        return
    fi

    if [[ -e "$dst" || -L "$dst" ]]; then
        mv -- "$dst" "$dst.bak.$(date +%s)"
    fi

    ln -s "$src" "$dst"
    echo "[LINK] $dst -> $src"
}

# Install packages
# sudo pacman -Syu --needed - < "$DOTFILES/packages.txt"

# Link config
for src in "$DOTFILES"/config/*; do
    [[ -e "$src" ]] || continue
    link "$src" "$HOME/.config/$(basename "$src")"
done

# Link local
for dir in bin share; do
    for src in "$DOTFILES/local/$dir/"*; do
        [[ -e "$src" ]] || continue
        link "$src" "$HOME/.local/$dir/$(basename "$src")"
    done
done

# Link shell configuration
for file in bashrc bash_profile; do
    if [[ -f "$DOTFILES/$file" ]]; then
        link "$DOTFILES/$file" "$HOME/.$file"
    fi
done

echo "Installation complete."
