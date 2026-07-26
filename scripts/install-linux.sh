#!/usr/bin/env bash

set -e

echo "======================================"
echo "🚀 Setting up development environment"
echo "======================================"

echo
echo "Updating system..."
sudo apt update
sudo apt upgrade -y

echo
echo "Installing required packages..."
sudo apt install -y \
    git \
    curl \
    wget \
    unzip \
    gpg \
    gh \
    tree \
    zsh \
    fzf \
    zoxide \
    ripgrep \
    fd-find \
    bat \
    btop \
    build-essential

echo
echo "Installing eza..."

if ! command -v eza >/dev/null 2>&1; then
    sudo mkdir -p /etc/apt/keyrings

    wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc \
        | sudo gpg --dearmor -o /etc/apt/keyrings/eza.gpg

    echo "deb [signed-by=/etc/apt/keyrings/eza.gpg] http://deb.gierens.de stable main" \
        | sudo tee /etc/apt/sources.list.d/eza.list >/dev/null

    sudo apt update
    sudo apt install -y eza
fi

echo
echo "Installing Oh My Posh..."

if ! command -v oh-my-posh >/dev/null 2>&1; then
    curl -s https://ohmyposh.dev/install.sh | bash -s
fi

echo
echo "Installing NVM..."

if [ ! -d "$HOME/.nvm" ]; then
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash
fi

export NVM_DIR="$HOME/.nvm"

if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
fi

if ! command -v nvm >/dev/null 2>&1; then
    echo "❌ Failed to load NVM"
    exit 1
fi

echo
echo "Installing Node.js..."

nvm install 22
nvm alias default 22

echo
echo "Enabling Corepack..."

corepack enable

echo
echo "Installing Angular CLI..."

npm install -g @angular/cli

echo
echo "Installing Zsh plugins..."

sudo apt install -y \
    zsh-autosuggestions \
    zsh-syntax-highlighting

echo
echo "Copying configuration..."

mkdir -p ~/.config

cp -r .config/* ~/.config/
cp .zshrc ~/

echo
echo "Setting Zsh as default shell..."

chsh -s "$(which zsh)"

echo
echo "======================================"
echo "✅ Installation complete!"
echo "======================================"
echo
echo "Restart your terminal (or log out and back in)."
echo
echo "Verify:"
echo "  zsh --version"
echo "  node -v"
echo "  npm -v"
echo "  pnpm -v"
echo "  ng version"
echo "  oh-my-posh version"
echo