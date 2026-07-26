# Dotfiles

> Configure once. Use everywhere.

A modular, cross-platform development environment for Windows, WSL, and Linux.

This repository doesn't build a terminal or shell from scratch. Instead, it brings together modern open-source tools—including **WezTerm**, **Zsh**, **Oh My Posh**, and a curated set of CLI utilities—and configures them to provide a consistent development experience across multiple machines.

## Features

- 🖥️ Cross-platform (Windows, WSL, Ubuntu)
- ⚡ Modular WezTerm configuration
- 🐚 Modular Zsh configuration
- 🎨 Custom Oh My Posh theme
- 🔍 Modern CLI tools (`eza`, `bat`, `fzf`, `zoxide`, `ripgrep`, `fd`, `lazygit`)
- 📦 Version-controlled configuration
- 🚀 Reusable on new machines

## Repository Structure

```text
.
├── .config/
│   ├── ohmyposh/
│   ├── wezterm/
│   └── zsh/
├── docs/
├── scripts/
├── .gitconfig
├── .gitignore
└── .zshrc
```

## Installation

Installation scripts are currently in progress.

For now, clone the repository and copy the configuration files to their respective locations.

```bash
git clone https://github.com/<your-username>/dotfiles.git
```

## Documentation

- Architecture
- WezTerm
- Zsh

## Philosophy

- Configure once, use everywhere.
- Keep configuration modular.
- Stay cross-platform.
- Prefer simple, maintainable solutions.