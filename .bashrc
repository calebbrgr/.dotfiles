
# ~/.bashrc
# Bash configuration migrated from Zsh
# Theme: Powerlevel10k-inspired cyan / purple / green

############################################################
# Interactive shells only
############################################################
case $- in
    *i*) ;;
      *) return ;;
esac

############################################################
# History
############################################################
export HISTFILE="$HOME/.bash_history"
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth:erasedups
export HISTIGNORE="history:clear:exit:ls:pwd"

shopt -s histappend
shopt -s cmdhist
shopt -s checkwinsize
shopt -s histverify

# Synchronize history across Bash sessions.
# Append new commands, then read commands from other sessions.
__sync_history() {
    history -a
    history -n
}

############################################################
# Shell behavior
############################################################
shopt -s autocd
shopt -s cdspell
shopt -s dirspell
shopt -s globstar
shopt -s checkhash

# Case-insensitive completion and menu cycling
bind 'set completion-ignore-case on'
bind 'set show-all-if-ambiguous on'
bind 'set colored-stats on'
bind 'set colored-completion-prefix on'
bind 'set menu-complete-display-prefix on'
bind 'set mark-symlinked-directories on'
bind 'set completion-map-case on'

# Emacs-style editing
set -o emacs

# History prefix search with arrow keys
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
bind '"\eOA": history-search-backward'
bind '"\eOB": history-search-forward'

# Tab completion cycling
bind '"\t": menu-complete'
bind '"\e[Z": menu-complete-backward'

############################################################
# Colors
############################################################
export LS_COLORS='di=01;36:ln=01;35:so=01;33:pi=33:ex=01;32:bd=33;01:cd=33;01:su=31;01:sg=31;01:tw=32;01:ow=34;01'

if command -v dircolors >/dev/null 2>&1; then
    if [[ -f "$HOME/.dircolors" ]]; then
        eval "$(dircolors -b "$HOME/.dircolors")"
    fi
fi

export CLICOLOR=1
export LESS='-R'

############################################################
# PATH
############################################################
path_prepend() {
    [[ -d "$1" ]] || return 0
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1:$PATH" ;;
    esac
}

path_append() {
    [[ -d "$1" ]] || return 0
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$PATH:$1" ;;
    esac
}

path_prepend "$HOME/.local/bin"
path_prepend "$HOME/.opencode/bin"
path_append "/usr/local/go/bin"

export PYENV_ROOT="$HOME/.pyenv"
path_prepend "$PYENV_ROOT/bin"

export PATH

############################################################
# Development environments
############################################################

# Rust / Cargo
if [[ -f "$HOME/.cargo/env" ]]; then
    . "$HOME/.cargo/env"
fi

# Python / pyenv
if command -v pyenv >/dev/null 2>&1; then
    eval "$(pyenv init - bash)"
fi

# Node / NVM
export NVM_DIR="$HOME/.nvm"

if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    . "$NVM_DIR/nvm.sh"
fi

if [[ -s "$NVM_DIR/bash_completion" ]]; then
    . "$NVM_DIR/bash_completion"
fi

############################################################
# Bash completion
############################################################
if ! shopt -oq posix; then
    if [[ -f /usr/share/bash-completion/bash_completion ]]; then
        . /usr/share/bash-completion/bash_completion
    elif [[ -f /etc/bash_completion ]]; then
        . /etc/bash_completion
    fi
fi

############################################################
# FZF
############################################################
if command -v fzf >/dev/null 2>&1; then
    if fzf --help 2>&1 | grep -q -- '--bash'; then
        eval "$(fzf --bash)"
    elif [[ -f /usr/share/doc/fzf/examples/key-bindings.bash ]]; then
        . /usr/share/doc/fzf/examples/key-bindings.bash
        [[ -f /usr/share/doc/fzf/examples/completion.bash ]] &&
            . /usr/share/doc/fzf/examples/completion.bash
    fi
fi

# FZF colors matching the prompt
export FZF_DEFAULT_OPTS='
--height=40%
--layout=reverse
--border
--info=inline
--color=fg:#cdd6f4,bg:#1e1e2e,hl:#cba6f7
--color=fg+:#ffffff,bg+:#313244,hl+:#89dceb
--color=info:#89b4fa,prompt:#a6e3a1,pointer:#f5c2e7
--color=marker:#a6e3a1,spinner:#f9e2af,header:#94e2d5
'

############################################################
# Aliases
############################################################

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias c='clear'
alias lh='ls -lh'
alias ll='ls -lah'
alias la='ls -A'
alias ls='ls --color=auto'

# Tools
alias v='vim'
alias apt='sudo apt'
alias ssh='TERM=xterm-256color ssh'

# Systemd
alias sc-enabled='systemctl list-unit-files --type=service --state=enabled'
alias sc-running='systemctl list-units --type=service --state=running'
alias sc-reload='systemctl --user daemon-reload'

############################################################
# Netmap
############################################################
export NETMAP_ROOT="$HOME/Documents/scripts/netmap"
export NETMAP_SCANS="$NETMAP_ROOT/scans"
export NETMAP_LOGS="$NETMAP_ROOT/logs"

alias nmi="$NETMAP_ROOT/scripts/netmap-improved.sh"
alias nmi-tool="python3 $NETMAP_ROOT/netmap-tool/netmap_tool.py"
alias nmi-history="python3 $NETMAP_ROOT/netmap-tool/netmap_tool.py --list-hosts"
alias nmi-diff="python3 $NETMAP_ROOT/netmap-tool/netmap_tool.py --diff"
alias nmi-pick="python3 $NETMAP_ROOT/netmap-tool/netmap_tool.py --pick"

############################################################
# User aliases
############################################################
if [[ -f "$HOME/.bash_aliases" ]]; then
    . "$HOME/.bash_aliases"
fi


############################################################
# Zoxide
############################################################
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init --cmd cd bash)"
fi
