#!/bin/sh
# Link configs from this repo into place. Safe to re-run.
set -e
DOT="$HOME/dotfiles"

# 1. For tmux >= 3.1 later, can use .config/tmux folder
mkdir -p "$HOME/.config/tmux"
ln -sfn "$DOT/.tmux.conf" "$HOME/.config/tmux/tmux.conf"

# 2. For neovim


# 3. git
#
#
# 4. ghostty
#
#
# Wezterm
#
#
# kitty
#
#
# alacritty
#
#
#

# Keyboard remapping: Karabiner for macOS, kanata on Linux
case "$(uname)" in
Darwin)
  # Karabiner: link the whole folder (Karabiner may miss changes made through a file symlink)
  if [ -d "$HOME/.config/karabiner" ] && [ ! -L "$HOME/.config/karabiner" ]; then
    mv "$HOME/.config/karabiner" "$HOME/.config/karabiner.bak"
  fi
  ln -sfn "$DOT/karabiner" "$HOME/.config/karabiner"
  ;;
Linux)
  # kanata (run with: kanata -c ~/.config/kanata/kanata.kbd)
  mkdir -p "$HOME/.config/kanata"
  ln -sfn "$DOT/kanata.kbd" "$HOME/.config/kanata/kanata.kbd"
  ;;
esac

# zsh
#
#
# vscode
