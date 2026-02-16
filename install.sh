#!/bin/bash

set -e

HOME_DIR="$HOME"
DOTFILES_DIR="$HOME/dotfiles"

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