### DOOM EMACS ###
if [ -d "$HOME/.config/emacs/bin" ]; then
    export PATH=$HOME/.config/emacs/bin:$PATH
fi


### TMUX ###
export TMUX_CONFIG_DIR="$HOME/.config/tmux"

### PERSONAL BINARIES ###
if [ -d "$HOME/Code/bin" ]; then
    export PATH=$HOME/Code/bin:$PATH
fi

if [ -d "$HOME/Code/scripts" ]; then
    export PATH=$HOME/Code/scripts:$PATH
fi

if [ -d "$HOME/.config/bin" ]; then
    export PATH=$HOME/.config/bin:$PATH
fi

### DOCKER ###
export COMPOSE_BAKE="true"

FPATH="$HOME/.docker/completions:$FPATH"

fpath=(/Users/natew/.docker/completions $fpath)
autoload -Uz compinit
compinit

### PYTHON ###
if [ -d "$HOME/.local/bin" ]; then
    export PATH=$HOME/.local/bin:$PATH
fi

### RUST ###
if [ -d "$HOME/.cargo/bin" ]; then
    export PATH=$HOME/.cargo/bin:$PATH
fi

if [ -d "$HOME/.local/share/cargo/bin" ]; then
    export PATH=$HOME/.local/share/cargo/bin:$PATH
fi

### GO ###
export GOPATH="$HOME/.go"

if [ -d "$GOPATH/bin" ]; then
    export PATH=$GOPATH/bin:$PATH
fi

### RUBY ###
if [ -d "$HOME/.rbenv/bin" ]; then
    export PATH=$HOME/.rbenv/bin:$PATH
fi

### BAT ###
export BAT_THEME="Dracula"

# alias -g -- -h="-h 2>&1 | bat --language=help --style=plain"
alias -g -- --help="--help 2>&1 | bat --language=help --style=plain"

### STARSHIP ###
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"

### RIPGREP ###
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/ripgreprc"


##### FROM ZSH-NEWUSER-INSTALL #####

HISTFILE=~/.config/zsh/.histfile

HISTSIZE=5000
SAVEHIST=5000

zstyle :compinstall filename "$HOME/.config/zsh/.zshrc"

##### ZSH PLUGINS #####

if [[ "$(uname)" = "Darwin" ]]; then
  ZSH_PLUGIN_DIR="$(brew --prefix)/share"
else
  ZSH_PLUGIN_DIR="/usr/share/zsh/plugins"
fi

### AUTOCOMPLETE ###
# source $(brew --prefix)/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh

### SYNTAX HIGHLIGHTING ###
source $ZSH_PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

### # HISTORY SUBSTRING SEARCH ###
source $ZSH_PLUGIN_DIR/zsh-history-substring-search/zsh-history-substring-search.zsh

export ZSH_HIGHLIGHT_HIGHLIGHTERS_DIR="$ZSH_PLUGIN_DIR/zsh-syntax-highlighting/highlighters"

### AUTOSUGGESTIONS ###
source $ZSH_PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh

### VI MODE ###
source $ZSH_PLUGIN_DIR/zsh-vi-mode/zsh-vi-mode.plugin.zsh

export ZVM_LINE_INIT_MODE=$ZVM_MODE_INSERT

export ZVM_VI_HIGHLIGHT_BACKGROUND="#414d58"

function zvm_after_init() {
    ### FZF ###
    source <(fzf --zsh)
    export FZF_DEFAULT_OPTS="--style full"

    ### SYSTEM CLIPBOARD ###
    source $ZSH_PLUGIN_DIR/zsh-system-clipboard/zsh-system-clipboard.zsh

    ### TELEVISION ###
    source $HOME/.config/television/shell/integration.zsh

    ### AUTOSUGGESTIONS ###
    bindkey '^ ' autosuggest-accept
}

##### ZSH CONFIG #####

### OPTIONS ###
setopt correct
setopt extendedglob
setopt nocaseglob
setopt rcexpandparam
setopt nocheckjobs
setopt numericglobsort
setopt nobeep
setopt appendhistory
setopt histignorealldups
setopt autocd
setopt autopushd
setopt pushdignoredups
setopt pushdminus

### COMPLETION ###
zstyle ':completion:*:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*:*' rehash true
zstyle ':completion:*:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:*' menu select
zstyle ':completion:*:*' completer _expand _complete _ignored _approximate
zstyle ':completion:*:*' select-prompt '%SScrolling active: current selection at %p%s'
zstyle ':completion:*:*' accept-exact '*(N)'
zstyle ':completion:*:*' use-cache on
zstyle ':completion:*:*' cache-path ~/.cache/zcache
zstyle ':completion:*:descriptions' format '%U%F{cyan}%d%f%u'

##### SHELL DEFAULTS #####

export EDITOR="nvim"
export PAGER="less"
export LAUNCH_EDITOR="code"
export GPG_TTY=$(tty)

##### APP CONFIG #####

### YAZI ###
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

##### ALIASES #####

### ZSH ###
alias sourcez="source ~/.config/zsh/.zshrc"
alias zsource="source ~/.config/zsh/.zshrc"

### CD ###
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

### TAR ###
alias tarnow="tar -acf "
alias untar="tar -zxvf "

### LS -> EZA ###
alias ls="eza -al --color=always --group-directories-first --icons --sort=extension"
alias la="eza -a --group-directories-first"
alias ll="eza --group-directories-first"
alias lt="eza --color=always --group-directories-first --icons --sort=extension --tree"

### GIT ###
alias glog="git log --decorate --graph --oneline --all"
alias gstat="git status -sb"
alias gcheck="git checkout"
alias gdiff="git diff"

### NERDFETCH ###
alias neofetch="fastfetch"

### GREP ###
alias grep="grep --color=always"

### PYTHON ###
alias python="python3"
alias pip="pip3"

### BAT ###
alias cat="bat"
alias batman="BAT_THEME=\"TwoDark\" batman"
alias man="batman"
alias bman="batman"
alias bdiff="batdiff"

function bgrep() {
    batgrep --terminal-width $(tput cols) "$@"
}

function bfind() {
    find "$@" -exec bat {} +
}

function bfd() {
    fd "$@" -X bat
}

### COWSAY ###
alias cowsay="cowsay -f $HOME/.config/cowsay/elephant.cow"
alias ducksay="cowsay -f $HOME/.config/cowsay/ducklings.cow"

### TELEVISION ###
alias tvt="tv text"

### DOCKER ###
alias dup="docker compose up --build -d"
alias ddown="docker compose down"
alias dwatch="docker compose watch --quiet"
alias dclean="docker compose down --volumes --remove-orphans"
alias dreload="docker compose down && docker compose up --build -d"

### TERRAFORM ###
alias tf="terraform"

### RICH ###
alias rich="rich --panel rounded -ng -d 1,0,0,0"

### MISC ###
alias vi="nvim"
alias ranger="yazi"
alias clip="pbcopy"
alias psql="psql-18"

### STARSHIP ###
type starship_zle-keymap-select >/dev/null || \
  {
    eval "$(starship init zsh)"
  }

##### EVAL #####
eval "$($HOME/.local/bin/mise activate zsh)"
eval "$(uv generate-shell-completion zsh)"
