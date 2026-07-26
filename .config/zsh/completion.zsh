# --------------------------------------------------
# Zsh Completion
# --------------------------------------------------

autoload -Uz compinit
compinit

# Better completion menu
zstyle ':completion:*' menu select

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Colored completion
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"