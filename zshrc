PROMPT='%F{cyan}%n%f@%F{green}%m%f:%F{yellow}%~%f %F{purple}$%f '

export CLICOLOR=1
alias ls='ls -G'
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -e
zstyle :compinstall filename '$HOME/.zshrc'
autoload -Uz compinit
compinit

source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/local/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
