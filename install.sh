#!/usr/bin/env bash
# symlink dotfiles vao $HOME
set -e
cd "$(dirname "$0")"
for f in .bashrc .vimrc .tmux.conf .gitconfig; do
  ln -sfv "$PWD/$f" "$HOME/$f"
done
