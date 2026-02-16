#!/bin/bash

set -e

DOTFILES_DIR="$HOME/dotfiles"

# * backup
backup_file() {
  if [ -f "$HOME/$1" ]; then
    mv "$HOME/$1" "$HOME/$1.backup"
  fi
}
backup_file ".zshrc"
backup_file ".bashrc"

# * copy
cp "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
cp "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"