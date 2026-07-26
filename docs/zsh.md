# Zsh Configuration

Zsh is the primary shell used for development.

The configuration is intentionally modular to make maintenance easier.

---

## Directory Structure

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

---

## Responsibilities

### env.zsh

Environment variables.

---

### history.zsh

Shell history behavior.

---

### options.zsh

Zsh options and shell behavior.

---

### completion.zsh

Completion engine configuration.

---

### init.zsh

Initialization of external tools.

Examples:

- NVM
- Oh My Posh
- fzf
- zoxide

---

### plugins.zsh

Loads Zsh plugins.

Current plugins:

- zsh-autosuggestions
- zsh-syntax-highlighting

---

### keybindings.zsh

Keyboard shortcuts.

Examples:

- Native Zsh completion
- Future custom bindings

---

### aliases.zsh

Common aliases.

Examples:

- ls → eza
- cat → bat

---

### functions.zsh

Reusable shell functions.

---

## Design Goals

- Small files
- Easy to understand
- Easy to extend
- Fast startup
- Portable