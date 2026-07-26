# Architecture

This repository is designed around a few guiding principles.

## Configure Once

Configuration should be written once and reused everywhere.

The goal is to keep the experience consistent across:

- Windows
- WSL
- Ubuntu
- macOS

---

## Modularity

Large configuration files become difficult to maintain.

Instead, each configuration is split into focused modules.

Example:

```
.config/zsh/

aliases.zsh
completion.zsh
env.zsh
functions.zsh
history.zsh
init.zsh
keybindings.zsh
options.zsh
plugins.zsh
```

The same idea is applied to WezTerm.

---

## Cross Platform

Whenever possible, configuration avoids operating-system-specific behavior.

Examples include:

- WezTerm
- Oh My Posh
- Git
- Nerd Fonts

Shell-specific logic is isolated where necessary.

---

## Repository Structure

```
.config/

├── ohmyposh/
├── wezterm/
└── zsh/
```

Each directory owns one concern.

---

## Philosophy

This repository values:

- Simplicity
- Readability
- Portability
- Performance
- Reproducibility

The goal is not to collect every possible customization but to build an environment that is pleasant to use every day.