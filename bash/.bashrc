# If not running interactively, don't do anything (leave this at the top of this file)
[[ $- != *i* ]] && return

# Aliases e funções que vinham do Omarchy (agora em ~/.config/bash/)
source ~/.config/bash/rc

[ -f ~/.bash_aliases ] && source ~/.bash_aliases

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

export PATH="$PATH:$HOME/scripts"
export PATH=$PATH:/usr/local/go/bin
export PATH=$PATH:$HOME/go/bin

bind -x '"\C-f":"tmux-sessionizer"'

alias ff="fzf --preview 'bat --style=numbers --color=always {}'"
alias fv='nvim $(fzf --preview="bat --color=always {}")'
alias nv='nvim .'


# Alias para iniciar o daemon do tablet wacom 
alias tablet='otd-daemon'


export PATH="$HOME/.config/herd-lite/bin:$PATH"
export PHP_INI_SCAN_DIR="$HOME/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"
