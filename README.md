# MonarchDots

[![GitHub](https://img.shields.io/badge/GitHub-MonarchDots-black?logo=github)](https://github.com/Cypher-Monarch/MonarchDots)
[![OS](https://img.shields.io/badge/Platform-Arch%20Linux-blue?logo=arch-linux)]()
[![License](https://img.shields.io/badge/License-MIT-gold)](LICENSE)

**A cohesive, Hyprland-centric desktop environment for Arch Linux.**

MonarchDots is a curated collection of configurations, scripts, and integrations for building a polished Wayland desktop. It brings together window management, application launchers, panels, notifications, shell customisation, and system utilities in a consistent setup.

The repository includes a bootstrap installer to simplify deployment on a fresh Arch Linux installation.

> *“Why spend time looking at a boring desktop, when you can look at a pretty one.”*

---

## Features

### Desktop environment

- **Hyprland** — dynamic tiling Wayland compositor
- **Hyprlock** — screen locking
- **Waybar** — status bar and system information
- **Waypaper** — wallpaper management
- **Eww** — desktop widgets
- **nwg-dock-hyprland** — application dock
- **SwayNC** — notification centre
- **Fuzzel** and **Rofi** — application launchers and menus
- **Kitty** — terminal emulator
- **Wlogout** — session and power menu
- **CAVA** — audio visualisation
- Utility scripts for power management, screenshots, wallpapers, and everyday tasks

### Dynamic theming

MonarchDots uses **Matugen** to generate colour schemes from the current wallpaper. A central configuration at `~/.config/matugen` provides templates for the desktop and supported applications, keeping their appearance coordinated.

The integration covers:

| Area | Supported components |
| --- | --- |
| Window management and lock screen | Hyprland window colours, Hyprlock |
| Panels, docks, and widgets | Waybar, nwg-dock, Eww |
| Launchers and session utilities | Fuzzel, Rofi, wlogout |
| Notifications | SwayNC |
| GTK and Qt | GTK 3, GTK 4, Qt |
| Terminal and shell | Kitty, CAVA, btop, GNU dircolors, Powerlevel10k |
| Editors | Neovim, Zed |
| Other integrations | CypherGate, Lightning, ZapFast |

The wallpaper workflow runs Matugen alongside Wallust and refreshes the supported integrations. Existing Waybar presets remain available rather than being forcibly replaced on every wallpaper change.

### Shell environment

The repository also includes shell configuration and tooling such as **Zsh**, **Powerlevel10k**, **Zinit**, **FZF**, **Pyenv**, and themed `LS_COLORS`.

---

## Installation

### Quick install

Download and run the bootstrap installer from the latest GitHub release:

```bash
curl -fsSL https://github.com/Cypher-Monarch/MonarchDots/releases/latest/download/bootstrap-v2.0.sh -o install.sh
chmod +x install.sh
./install.sh
```

The installer can:

- Install the required official-repository and AUR packages
- Deploy the repository's home-directory configuration
- Enable selected system services
- Configure Zsh as the login shell
- Optionally install wallpapers and apply the GRUB theme
- Optionally configure Chaotic-AUR

Review the installer's prompts and options before proceeding. A new session or reboot may be required for all changes to take effect.

### Manual installation

Clone the repository:

```bash
git clone https://github.com/Cypher-Monarch/MonarchDots.git
```

Deploy the configuration files:

```bash
rsync -a MonarchDots/home/ ~/
```

Install the required packages and enable any services you need manually. Review machine-specific settings—particularly monitor configuration—before starting the desktop session.

---

## Requirements

- Arch Linux
- Wayland
- Hyprland
- PipeWire and WirePlumber
- Nerd Fonts

The bootstrap installer handles much of the package installation and initial setup. Some integrations and optional components may require additional configuration depending on the machine.

---

## Screenshots

![MonarchDots screenshot 1](https://cypher-monarch.github.io/arsenal/assets/hypr1-bare.png)
![MonarchDots screenshot 2](https://cypher-monarch.github.io/arsenal/assets/hypr2-bare.png)
![MonarchDots screenshot 3](https://cypher-monarch.github.io/arsenal/assets/hypr3-bare.png)
![MonarchDots screenshot 4](https://cypher-monarch.github.io/arsenal/assets/hypr4-bare.png)
![MonarchDots screenshot 5](https://cypher-monarch.github.io/arsenal/assets/hypr5-bare.png)
![MonarchDots screenshot 6](https://cypher-monarch.github.io/arsenal/assets/hypr6-bare.png)
![MonarchDots screenshot 7](https://cypher-monarch.github.io/arsenal/assets/hypr7-bare.png)
![MonarchDots screenshot 8](https://cypher-monarch.github.io/arsenal/assets/hypr8-bare.png)

---

## Roadmap

- Improve bootstrap reliability and environment detection
- Add automatic monitor and resolution profiles
- Expand Waybar themes and layout presets
- Improve laptop and desktop power-profile handling
- Add an optional minimal installation mode
- Tune startup performance
- Explore multi-distribution bootstrap support
- Add automatic GPU detection for Intel, AMD, and NVIDIA hardware
- Provide selectable theming presets during installation

---

## License

MonarchDots is released under the [MIT License](LICENSE). You are welcome to reuse and adapt the configurations in accordance with its terms.
