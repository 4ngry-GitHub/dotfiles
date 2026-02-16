#!/bin/bash

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="$HOME"

# * backup
backup_file() {
  if [ -f "$HOME_DIR/$1" ]; then
    mv "$HOME_DIR/$1" "$HOME_DIR/$1.backup"
  fi
}
backup_file ".zshrc"
backup_file ".bashrc"

# * copy
cp "$DOTFILES_DIR/.zshrc" "$HOME_DIR/.zshrc"
cp "$DOTFILES_DIR/.bashrc" "$HOME_DIR/.bashrc"