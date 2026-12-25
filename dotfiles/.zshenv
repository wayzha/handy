# Homebrew (needed for non-interactive SSH sessions)
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

export PATH="$HOME/workspace/git/handy/scripts:$PATH"
export PATH="$HOME/workspace/git/shady/scripts:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="/snap/bin:$PATH"
export PATH="/usr/local/sbin:$PATH"

export PATH="/usr/local/opt/curl/bin:$PATH"

# source .zshrc_local
if [[ -f ~/.zshrc_local ]]; then
  source ~/.zshrc_local
fi

# source .zshenv_mac if that's marked as mac
#if [[ -f ~/.zsh_mac_mark && -f ~/.zshenv_mac ]]; then
#  source ~/.zshenv_mac
#fi
