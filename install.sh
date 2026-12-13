#!/usr/bin/env bash
#
#

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

link_file() {
  echo "Linking file \"$1\" to \"$2/$(basename $1)\""

  if [ -e "$2/$(basename $1)" ]; then
    echo "Existed \"$2/$(basename $1)\" has been overwrite"
  fi

  ln -sf "$1" "$2"
}

link_dir() {
  echo "Linking dir \"$1\" to \"$2/$(basename $1)\""

  if [ -e "$2/$(basename $1)" ]; then
    echo "Existed \"$2/$(basename $1)\" has been overwrite"
  fi

  rm -rf "$2/$(basename $1)"
  ln -sf "$1" "$2"
}

link_file "$DOTFILES_DIR/home/.bashrc"            "$HOME"
link_file "$DOTFILES_DIR/home/.vimrc"             "$HOME"
link_file "$DOTFILES_DIR/home/.gitconfig"         "$HOME"

link_dir  "$DOTFILES_DIR/home/.config/my-bash"    "$HOME/.config"
link_dir  "$DOTFILES_DIR/home/.config/fastfetch"  "$HOME/.config"
link_dir  "$DOTFILES_DIR/home/.config/kitty"      "$HOME/.config"
link_dir  "$DOTFILES_DIR/home/.config/pip"        "$HOME/.config"

