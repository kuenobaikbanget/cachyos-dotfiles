# CachyOS + KDE Plasma 6 Dotfiles

![CachyOS Desktop Preview](./assets/desktop-preview.jpg)

Personal **CachyOS** desktop configuration running **KDE Plasma 6 (Wayland)** with **Krohnkite** dynamic tiling, **Layan** Plasma theme, **Konsole** (Catppuccin Mocha), **Fish**, **fastfetch**, and an **rmpc + mpd + cava** terminal music setup.

## System Specs

| Component | Details |
| --- | --- |
| **OS** | CachyOS x86_64 (`linux-cachyos`) |
| **Machine** | Lenovo Legion Slim 5 16APH8 (Ryzen 7 7840HS · RTX 4050 Max-Q) |
| **DE / WM** | KDE Plasma 6 · KWin (Wayland) |
| **Tiling** | Krohnkite (KWin script, 8px gaps) |
| **Theme & Effects** | Layan · Better Blur DX · Rounded Corners · Panel Colorizer |
| **Terminal** | Konsole (`Catppuccin-Mocha` · Hack 10pt) |
| **Shell** | Fish (`cachyos-fish-config` + `nvm.fish`) |
| **Music & TUI** | `rmpc` + `mpd` + `cava` + `fastfetch` |

## Repository Structure

```text
.
├── assets/             # Desktop preview screenshot
├── config/
│   ├── cava/           # Audio visualizer config & themes
│   ├── fastfetch/      # System info layout (config.jsonc)
│   ├── fish/           # Fish shell config & fisher plugins
│   ├── kde/            # konsolerc, plasmarc, kwinrc, kwinrulesrc
│   ├── mpd/            # Music Player Daemon (PipeWire + FIFO for cava)
│   └── rmpc/           # Terminal MPD client config & theme
├── local/
│   └── share/konsole/  # kueno.profile & Catppuccin-Mocha colorscheme
├── packages/
│   ├── pkglist-native.txt  # Official + CachyOS repo packages
│   ├── pkglist-aur.txt     # AUR packages
│   └── flatpak.txt         # Flatpak apps
└── install.sh          # Safe backup-first config installer
```

## Quick Install

> **Note:** `install.sh` backs up any existing files to `~/.dotfiles-backup-<timestamp>/` before copying, and only installs user configs (it does not overwrite `/etc`).

```bash
git clone https://github.com/kuenobaikbanget/cachyos-dotfiles.git
cd cachyos-dotfiles
chmod +x install.sh
./install.sh
```

### Optional: Install Packages

Review the package lists in `packages/` before installing on your machine:

```bash
# Native + CachyOS repo packages
sudo pacman -S --needed - < packages/pkglist-native.txt

# AUR packages (using paru)
paru -S --needed - < packages/pkglist-aur.txt
```

### KDE Plasmoids & KWin Scripts Used

- **Krohnkite** (KWin tiling script)
- **Better Blur DX** & **KDE Rounded Corners** (KWin effects)
- **Panel Colorizer** (`luisbocanegra.panel.colorizer`)
- **PlasMusic Toolbar** (`plasmusic-toolbar`)
