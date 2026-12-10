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

# install oh-my-zsh
if [ -f ~/.oh-my-zsh/oh-my-zsh.sh ] && git -C ~/.oh-my-zsh rev-parse -q --verify HEAD &>/dev/null; then
    echo "oh-my-zsh exists..."
else
    rm -rf ~/.oh-my-zsh
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# install plugins
ZSH_CUSTOM_DIR=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

clone_repo https://github.com/zsh-users/zsh-autosuggestions.git $ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions

clone_repo https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM_DIR/plugins/zsh-syntax-highlighting

clone_repo https://github.com/TamCore/autoupdate-oh-my-zsh-plugins.git $ZSH_CUSTOM_DIR/plugins/autoupdate

clone_repo https://github.com/romkatv/powerlevel10k.git $ZSH_CUSTOM_DIR/themes/powerlevel10k --depth=1

# link dotfiles
DOTFILES=(".zshenv" ".zshrc" ".p10k.zsh" ".zshrc_kali" ".zshrc_mac" ".zshenv_mac")
DOTFILES_PATH=$HOME/workspace/git/handy/dotfiles

for FILE in "${DOTFILES[@]}"
do
    if [ -f ~/$FILE ]; then
        rm ~/$FILE
    fi
    ln -sv $DOTFILES_PATH/$FILE ~
done
