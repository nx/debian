#!/bin/sh

set -eu

[ "$(id -u)" -ne 0 ] || { echo "Run without sudo" >&2; exit 1; }

dir=$(realpath "$(dirname "$0")")

sudo apt update
sudo apt install -y \
    i3 \
    xorg \
    xterm \
    xclip \
    xinput \
    maim \
    pipewire \
    pipewire-pulse \
    wireplumber \
    fonts-jetbrains-mono \
    curl \
    git \
    vim

mkdir -p "$HOME/.vim"
ln -sf "$dir/vim/.vimrc" "$HOME/.vimrc"
ln -sfT "$dir/vim/colors" "$HOME/.vim/colors"

ln -sf "$dir/x11/.Xresources" "$HOME/.Xresources"
[ -z "${DISPLAY:-}" ] || xrdb -merge "$HOME/.Xresources"
