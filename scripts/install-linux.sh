#!/usr/bin/env bash

set -e

echo "======================================"
echo "🚀 Setting up development environment"
echo "======================================"

echo
echo "Updating package index..."
sudo apt update

###############################################################################
# Packages
###############################################################################

PACKAGES=(
    git
    curl
    wget
    unzip
    gpg
    gh
    tree
    zsh
    fzf
    zoxide
    ripgrep
    fd-find
    bat
    btop
    build-essential
)

MISSING_PACKAGES=()

for pkg in "${PACKAGES[@]}"; do
    if ! dpkg -s "$pkg" >/dev/null 2>&1; then
        MISSING_PACKAGES+=("$pkg")
    fi
done

if [ ${#MISSING_PACKAGES[@]} -gt 0 ]; then
    echo
    echo "Installing missing packages..."
    sudo apt install -y "${MISSING_PACKAGES[@]}"
else
    echo
    echo "✓ All required packages already installed."
fi

###############################################################################
# eza
###############################################################################

echo
echo "Checking eza..."

if command -v eza >/dev/null 2>&1; then
    echo "✓ eza already installed."
else
    echo "Installing eza..."

    sudo mkdir -p /etc/apt/keyrings

    wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc \
        | sudo gpg --dearmor -o /etc/apt/keyrings/eza.gpg

    echo "deb [signed-by=/etc/apt/keyrings/eza.gpg] http://deb.gierens.de stable main" \
        | sudo tee /etc/apt/sources.list.d/eza.list >/dev/null

    sudo apt update
    sudo apt install -y eza
fi

###############################################################################
# Oh My Posh
###############################################################################

echo
echo "Checking Oh My Posh..."

if command -v oh-my-posh >/dev/null 2>&1; then
    echo "✓ Oh My Posh already installed."
else
    echo "Installing Oh My Posh..."
    curl -s https://ohmyposh.dev/install.sh | bash -s
fi

###############################################################################
# NVM
###############################################################################

echo
echo "Checking NVM..."

if [ ! -d "$HOME/.nvm" ]; then
    echo "Installing NVM..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash
else
    echo "✓ NVM already installed."
fi

export NVM_DIR="$HOME/.nvm"

[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

if ! command -v nvm >/dev/null 2>&1; then
    echo "❌ Failed to load NVM."
    exit 1
fi

###############################################################################
# Node
###############################################################################

echo
echo "Checking Node.js..."

if command -v node >/dev/null 2>&1; then
    echo "✓ Node $(node -v) already installed."
else
    echo "Installing Node.js 22..."
    nvm install 22
    nvm alias default 22
fi

###############################################################################
# Corepack / pnpm
###############################################################################

echo
echo "Checking Corepack..."

if command -v corepack >/dev/null 2>&1; then
    corepack enable
else
    echo "⚠ Corepack not available."
fi

echo
echo "Checking pnpm..."

if command -v pnpm >/dev/null 2>&1; then
    echo "✓ pnpm $(pnpm -v) already installed."
else
    corepack prepare pnpm@latest --activate
fi

###############################################################################
# Angular CLI
###############################################################################

echo
echo "Checking Angular CLI..."

if command -v ng >/dev/null 2>&1; then
    echo "✓ Angular CLI already installed."
else
    npm install -g @angular/cli
fi

###############################################################################
# Zsh plugins
###############################################################################

echo
echo "Installing Zsh plugins..."

for pkg in zsh-autosuggestions zsh-syntax-highlighting; do
    if ! dpkg -s "$pkg" >/dev/null 2>&1; then
        sudo apt install -y "$pkg"
    fi
done

###############################################################################
# Configuration
###############################################################################

echo
echo "Copying configuration..."

mkdir -p ~/.config

cp -rn .config/* ~/.config/

if [ ! -f ~/.zshrc ]; then
    cp .zshrc ~/
else
    echo "✓ ~/.zshrc already exists. Skipping."
fi

###############################################################################
# Default shell
###############################################################################

echo
echo "Configuring default shell..."

if [ "$SHELL" != "$(which zsh)" ]; then
    chsh -s "$(which zsh)"
else
    echo "✓ Zsh already the default shell."
fi

###############################################################################
# Done
###############################################################################

echo
echo "======================================"
echo "✅ Installation complete!"
echo "======================================"
echo
echo "Restart your terminal."
echo
echo "Verify:"
echo "  zsh --version"
echo "  node -v"
echo "  npm -v"
echo "  pnpm -v"
echo "  ng version"
echo "  oh-my-posh version"