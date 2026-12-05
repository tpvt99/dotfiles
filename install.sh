#!/bin/sh
# Link configs from this repo into place. Safe to re-run.
set -e
DOT="$HOME/dotfiles"
mkdir -p "$HOME/.config"

# 1. For tmux >= 3.1 later, can use .config/tmux folder
ln -sfn "$DOT/tmux" "$HOME/.config/tmux"

# 2. For vim >= 9.1.0327, no ~/.vimrc or ~/.vim/vimrc
ln -sfn "$DOT/vim" "$HOME/.config/vim"


# 3. git
#
#
# 4. ghostty
#
#
# Wezterm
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
Darwin) ln -sfn "$DOT/karabiner" "$HOME/.config/karabiner" ;;
Linux) ln -sfn "$DOT/kanata" "$HOME/.config/kanata" ;;
esac

# zsh
#
#
# vscode
