# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=65536
SAVEHIST=65536
setopt autocd beep nomatch notify
unsetopt extendedglob
bindkey -e
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/lime/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

autoload -Uz promptinit
promptinit

# Options
setopt HIST_IGNORE_DUPS
#setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY
setopt EXTENDED_HISTORY
setopt HIST_VERIFY

unsetopt correct

zstyle ':completion:' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' # Case-insensitive completion

bindkey "^[[1~" beginning-of-line   # Home key
bindkey "^[[4~" end-of-line         # End key
bindkey "^[[3~" delete-char         # Delete key

# Aliases
alias cp="cp -i"
alias df='df -h'
alias free='free -h'
alias np='nano -w PKGBUILD'
alias more=less
alias ll="eza -lbmr --smart-group --time-style long-iso -s time --color=never"
alias ls="ls -t --color=always"
alias sedit="sudo rnano"
alias rendermd='f() { pandoc "$1" --standalone -o "$1.html" --data-dir=~/Projects/Code/pandoc/ --template=bootstrap-dark --no-highlight --toc --toc-depth 2 --mathjax; }; f'
alias get_idf='. $HOME/esp/esp-idf/export.sh' # ESP32 IDF
alias pycheck='ruff --config ~/.config/ruff/ruff.toml format .; ruff --config ~/.config/ruff/ruff.toml check .; pyright .'
alias hexd='xxd -u -g 1'

# Prompts
PROMPT='%(?.%F{#44a300}*.%F{#ff3232}*)%f %(!.%B%F{#ff3232}%n%b.%F{#5b9639}%n)%f:%F{#3078c3}%3~%f %# '
RPROMPT='%F{#b8a920}[%*]%f'

# Variables
export EDITOR=nvim
export VISUAL=nvim
export PATH="$HOME/.local/bin:$PATH"


# Directories
hash -d dl=~/Downloads
hash -d p=~/Projects
hash -d e=~/eff
