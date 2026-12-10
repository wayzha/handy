#!/usr/bin/env bash

# clone repo, or re-clone if the destination is not a complete git repo
clone_repo() {
    local url=$1 dest=$2
    shift 2
    if git -C "$dest" rev-parse -q --verify HEAD &>/dev/null &&
        [ "$(git -C "$dest" rev-parse --show-toplevel)" = "$(cd "$dest" && pwd -P)" ]; then
        echo "$(basename "$dest") exists..."
        return
    fi
    rm -rf "$dest"
    git clone "$@" "$url" "$dest"
}

# dotfiles
RM_DOTFILES=(".tmux.conf" ".tmux.conf.local")
LN_DOTFILES=(".tmux.conf.local")
DOTFILES_PATH=$HOME/workspace/git/handy/dotfiles

for FILE in "${RM_DOTFILES[@]}"
do
    if [ -f ~/$FILE ]; then
        rm ~/$FILE
    fi
done

clone_repo https://github.com/gpakosz/.tmux.git ~/.tmux
ln -sv ~/.tmux/.tmux.conf ~

for FILE in "${LN_DOTFILES[@]}"
do
    ln -sv $DOTFILES_PATH/$FILE ~
done
