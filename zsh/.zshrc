# ~/.zshrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

export TERM=xterm-kitty
export EDITOR="nvim"

export PATH="$PATH:~/.local/bin/"
export PATH="$HOME/.local/share/supabase:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"

eval "$(starship init zsh)"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
eval "$(fnm env)"

source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

autoload -Uz compinit
compinit

# If we are inside a tmux session...
if [[ -n "$TMUX" ]]; then
    # ...and a VIRTUAL_ENV variable exists but the deactivate function does not
    if [[ -n "$VIRTUAL_ENV" ]] && ! type deactivate >/dev/null 2>&1; then
        # Unset the phantom environment variable so Starship hides it
        unset VIRTUAL_ENV
    fi
fi

# If there is a .secrets file available
if [ -f ~/dotfiles/.secrets ]; then
    source ~/dotfiles/.secrets
fi

cat ~/cat-banner.txt

