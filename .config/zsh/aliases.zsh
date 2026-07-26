# --------------------------------------------------
# Modern CLI Aliases
# --------------------------------------------------

# eza
alias ls='eza --icons=always --group-directories-first'
alias la='eza -a --icons=always --group-directories-first'
alias ll='eza -lah --git --icons=always --group-directories-first --header --git-ignore'
alias l='eza -1 --icons=always --group-directories-first'
alias lt='eza --tree --level=2 --icons=always --group-directories-first'
alias tree='eza --tree --icons=always --group-directories-first'

# bat
alias bat='batcat'
alias cat='batcat --paging=never'

# ripgrep
alias grep='rg'
alias rg='rg --smart-case'

# fd
alias fd='fdfind'

# clear
alias cls='clear'

# mkdir
alias mkdir='mkdir -pv'

# disk usage
alias df='df -h'
alias du='du -sh'

# navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'