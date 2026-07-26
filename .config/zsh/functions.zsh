# --------------------------------------------------
# Custom Functions
# --------------------------------------------------

# Create a directory and enter it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# --------------------------------------------------
# Terminal Title
# --------------------------------------------------

autoload -Uz add-zsh-hook

function set_terminal_title() {
    print -Pn "\e]2;${PWD:t}\a"
}

add-zsh-hook precmd set_terminal_title