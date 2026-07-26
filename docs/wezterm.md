# WezTerm

WezTerm is the primary terminal emulator used across all supported platforms.

## Why WezTerm?

- Windows
- Linux
- macOS
- Lua configuration
- Excellent performance
- GPU acceleration
- Active development

---

## Configuration Structure

```
.config/wezterm/

assets/
modules/
wezterm.lua
```

---

### Modules

```
appearance.lua
fonts.lua
keys.lua
launch.lua
tabs.lua
```

Each module is responsible for one area of configuration.

---

## Appearance

Current configuration includes:

- Catppuccin Mocha
- Acrylic background (Windows)
- Custom wallpaper
- Minimal tab bar
- Custom tab titles

---

## Fonts

JetBrains Mono Nerd Font

---

## Keybindings

Leader key:

```
Ctrl + A
```

Pane navigation:

```
Leader + h
Leader + j
Leader + k
Leader + l
```

Pane splitting:

```
Leader + -
Leader + \
```

Quick navigation:

```
Alt + Arrow Keys
```

---

## Design Goals

- Minimal
- Fast
- Consistent
- Cross-platform