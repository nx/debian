#!/bin/sh

set -eu

[ "$(id -u)" -ne 0 ] || { echo "Run without sudo" >&2; exit 1; }

dir=$(realpath "$(dirname "$0")")

echo "Installing packages"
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
    vim

echo "Linking Vim config"
mkdir -p "$HOME/.vim"
ln -sf "$dir/vim/vimrc" "$HOME/.vimrc"
ln -sfT "$dir/vim/colors" "$HOME/.vim/colors"

echo "Linking Xresources"
ln -sf "$dir/x11/Xresources" "$HOME/.Xresources"
if [ -n "${DISPLAY:-}" ]; then
    xrdb -merge "$HOME/.Xresources"
    echo "Merged Xresources"
fi

echo "Linking Git config"
ln -sf "$dir/git/gitconfig" "$HOME/.gitconfig"

echo "Linking i3 config"
mkdir -p "$HOME/.config/i3"
ln -sf "$dir/i3/config" "$HOME/.config/i3/config"
if i3-msg reload >/dev/null 2>&1; then
    echo "Reloaded i3"
fi
