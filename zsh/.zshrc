# .zshrc - Zsh configuration file

# History configuration
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt sharehistory
setopt incappendhistory

# Enable completion system
autoload -Uz compinit
compinit -u

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Colorize ls output
export CLICOLOR=1
export LSCOLORS=ExFxCxDxBxegedabagacad



## ALIASES
# Basic aliases
alias ll='ls -la'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'

# Git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'
alias gl='git pull'
alias glog='git log --oneline --graph'
alias gd='git diff'

# Personalized aliases
alias gohome="cd ~"
alias gocode="cd ~/code"
alias godot="cd ~/code/dotfiles"
alias reload="source ~/.zshrc"
alias vim="nvim"
alias ez="nvim ~/.zshrc"


## ADDING TO PATH
# Adding common paths
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"
# Homebrew
export PATH="/opt/homebrew/bin:$PATH"
# Local 
export PATH="/Users/ericfer/.local/bin:$PATH"



## CUSTOM FUNCTIONS
mkcd() {
    mkdir -p "$1" && cd "$1"
}



## LOADING LIBS (at the end of file)

# Load local customizations if they exist
if [ -f ~/.zshrc.local ]; then
    source ~/.zshrc.local
fi

# Autocomplete (Does it need to be here or more in the beginning?)
autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform

# Initiating Starhip prompt
eval "$(starship init zsh)"

# Enable fzf key bindings and fuzzy completion
eval "$(fzf --zsh)"

## work
# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/eric.fer/Downloads/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/eric.fer/Downloads/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/eric.fer/Downloads/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/eric.fer/Downloads/google-cloud-sdk/completion.zsh.inc'; fi
