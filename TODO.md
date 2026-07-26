# TODO

## High Priority

### Make WezTerm cross-platform
- [ ] Detect Windows vs Linux in `modules/launch.lua`.
- [ ] Use `wsl.exe` only on Windows.
- [ ] Let WezTerm use the default shell on native Linux.

---

### Install WezTerm automatically
- [ ] Add WezTerm installation to `install-linux.sh`.
- [ ] Add the official WezTerm APT repository automatically.
- [ ] Skip installation if WezTerm is already installed.

---

### Install required Nerd Fonts
- [ ] Install JetBrainsMono Nerd Font automatically.
- [ ] Install Symbols Nerd Font automatically.
- [ ] Refresh font cache after installation.
- [ ] Remove manual font installation step from setup.

---

### Improve installer
- [ ] Remove Corepack download confirmation (`COREPACK_ENABLE_DOWNLOAD_PROMPT=0`).
- [ ] Replace `cp -rn` with a more portable solution.
- [ ] Print installed versions at the end instead of only showing verification commands.
- [ ] Install missing Zsh plugins in a single step.

---

## Medium Priority

### Move to symlink-based dotfiles
Current installer copies configuration files.

Instead:
- [ ] Symlink `~/.config/zsh`
- [ ] Symlink `~/.config/wezterm`
- [ ] Symlink `~/.config/ohmyposh`
- [ ] Symlink `~/.zshrc`

Benefits:
- Single source of truth
- No duplicated configs
- Editing repository files immediately updates the system
- No need to rerun installer after config changes

---

### Improve installer safety
- [ ] Backup existing configs before replacing/symlinking.
- [ ] Ask before overwriting user files.
- [ ] Support re-running safely on existing systems.

---

## Documentation

- [ ] Update setup guide after installer improvements.
- [ ] Document supported platforms:
  - Windows + WSL
  - Native Ubuntu
- [ ] Add troubleshooting section.

---

## Nice to Have

### Interactive installer
- [ ] Ask which components to install.
- [ ] Skip optional tools.
- [ ] Show progress for each step.

---

### Platform support
- [ ] Separate installers if needed:
  - Linux
  - Windows
  - WSL

(or keep a single installer with platform detection)

---

### WezTerm

- [ ] Improve background image management.
- [ ] Allow selecting background image from configuration.
- [ ] Add automatic reload instructions after config changes.

---

## Validation

Test the complete setup on:

- [x] Personal laptop (Windows + WSL)
- [x] Work laptop (Native Ubuntu)

Test again after completing the improvements above