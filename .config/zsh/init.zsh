# --------------------------------------------------
# NVM
# --------------------------------------------------

[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# --------------------------------------------------
# Angular CLI Completion
# --------------------------------------------------

command -v ng >/dev/null 2>&1 && source <(ng completion script)

# --------------------------------------------------
# fzf
# --------------------------------------------------

export FZF_COMPLETION_TRIGGER='**'

eval "$(fzf --zsh)"

# --------------------------------------------------
# zoxide
# --------------------------------------------------

eval "$(zoxide init zsh --cmd cd)"

# --------------------------------------------------
# Oh My Posh
# --------------------------------------------------

eval "$(oh-my-posh init zsh --config ~/.config/ohmyposh/theme.omp.json)"