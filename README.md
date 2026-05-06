
## HyprLand Config Rice — Arch Linux Only

> Automated installer for [binnewbs/arch-hyprland](https://github.com/binnewbs/arch-hyprland) — a Hyprland rice using Matugen for dynamic color theming.

---

## What This Does

`build.sh` is a single script that fully sets up the Hyprland rice on a fresh Arch Linux install. It:

1. **Checks your OS** — Only runs on Arch Linux. Gentoo gets a royal apology. Everything else gets roasted.
2. **Cleans your old Hyprland config** — Empties config files without deleting the `.config` directory or any file structure.
3. **Clones the rice repo** — Creates `~/Configs/` and clones `binnewbs/arch-hyprland` into it.
4. **Installs all packages** via `pacman` and AUR (`yay`).
5. **Enables system services** — NetworkManager, PipeWire, WirePlumber.
6. **Deploys configs** — Copies everything from `.config/` in the repo to your `~/.config/`, wallpapers to `~/Pictures/wallpapers/`, and `.zshrc` to `~/`.
7. **Sets Zsh as your default shell** and verifies Starship prompt.
8. **Runs Matugen** on your first wallpaper to generate an initial color scheme.
9. **Fixes permissions** on all shell scripts in the config.
10. **Prints a full keybind reference** at the end.

---

## Requirements

- **Arch Linux** (not Manjaro, not EndeavourOS, not anything else — Arch)
- `sudo` privileges
- Internet connection
- A working base Arch install with `git` and `curl` available

---

## Installation

```bash
git clone https://github.com/binnewbs/arch-hyprland.git ~/Configs/arch-hyprland
chmod +x build.sh
./build.sh
```

Or just run it directly if you already have this repo:

```bash
chmod +x build.sh
./build.sh
```

---

## Packages Installed

### Core Stack (pacman)
| Package | Purpose |
|---|---|
| `hyprland` | The Wayland compositor |
| `xdg-desktop-portal-hyprland` | Screen sharing, file picker |
| `waybar` | Status bar |
| `kitty` | Terminal emulator |
| `zsh` | Shell |
| `starship` | Shell prompt |
| `wofi` | App launcher |
| `mako` | Notification daemon |
| `grim` | Screenshot tool |
| `slurp` | Area selector for screenshots |
| `swappy` | Screenshot annotation |
| `wl-clipboard` | Wayland clipboard |
| `cliphist` | Clipboard history manager |
| `swww` | Animated wallpaper daemon |
| `matugen` | Dynamic Material You color generator |
| `pipewire` + `pipewire-pulse` + `wireplumber` | Audio stack |
| `pavucontrol` | Audio control GUI |
| `brightnessctl` | Screen brightness control |
| `thunar` | File manager |
| `gvfs` | Virtual filesystem (USB, MTP, etc.) |
| `polkit-gnome` | Authentication agent |
| `networkmanager` | Network management |
| `ttf-jetbrains-mono` | Monospace font |
| `ttf-firacode-nerd` | Nerd font for icons |
| `noto-fonts` + `noto-fonts-emoji` | Unicode and emoji support |

### AUR Packages (yay)
| Package | Purpose |
|---|---|
| `hyprshot` | Easy Hyprland screenshot utility |
| `hyprpicker` | Color picker for Wayland |
| `wlogout` | Styled logout/session menu |
| `swaylock-effects` | Fancy lock screen |

---

## Color Theming with Matugen

This rice uses **Matugen** to generate a full color scheme from your wallpaper using Material You design tokens. Every color in every config (Waybar, Kitty, Mako, Wofi, Hyprland) is driven by Matugen output.

### To change your wallpaper and retheme everything:

```bash
matugen image ~/Pictures/wallpapers/your-wallpaper.jpg
```

That single command updates all config colors automatically.

### The wallpaper picker script

The included wallpaper script combines `swww` and `matugen` — it sets the wallpaper and regenerates all colors at the same time. You may need to adjust the script path for your system.

---

## Directory Structure After Install

```
~
├── .config/
│   ├── hypr/          ← Hyprland compositor config
│   ├── waybar/        ← Status bar config + CSS
│   ├── kitty/         ← Terminal config
│   ├── mako/          ← Notification daemon config
│   ├── wofi/          ← App launcher config
│   └── ...
├── Pictures/
│   └── wallpapers/    ← Wallpaper collection
├── Configs/
│   └── arch-hyprland/ ← Cloned rice repo (source of truth)
└── .zshrc             ← Zsh config with Starship
```

---

## Keybinds Reference

### Essential

| Keybind | Action |
|---|---|
| `SUPER + Return` | Launch Kitty terminal |
| `SUPER + Q` | Close active window |
| `SUPER + E` | Launch Thunar file manager |
| `SUPER + Space` | Launch Wofi app launcher |
| `SUPER + L` | Lock screen |
| `SUPER + M` | Exit Hyprland |

### Window Management

| Keybind | Action |
|---|---|
| `SUPER + H/J/K/L` | Move focus (vim-style) |
| `SUPER + Arrow Keys` | Move focus (arrow keys) |
| `SUPER+SHIFT + H/J/K/L` | Move window directionally |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + J` | Toggle split direction |

### Workspaces

| Keybind | Action |
|---|---|
| `SUPER + 1–9` | Switch to workspace |
| `SUPER+SHIFT + 1–9` | Move window to workspace |
| `SUPER + Scroll` | Cycle workspaces |
| `SUPER + S` | Toggle scratchpad workspace |
| `SUPER+SHIFT + S` | Move to scratchpad |

### Screenshots

| Keybind | Action |
|---|---|
| `Print` | Screenshot monitor |
| `SUPER + Print` | Screenshot all monitors |
| `SUPER+SHIFT + S` | Area screenshot (slurp + swappy) |
| `ALT + Print` | Screenshot active window |

### Audio

| Keybind | Action |
|---|---|
| `XF86AudioRaiseVolume` | Volume up |
| `XF86AudioLowerVolume` | Volume down |
| `XF86AudioMute` | Mute toggle |
| `XF86AudioPlay` | Play/Pause |
| `XF86AudioNext` | Next track |
| `XF86AudioPrev` | Previous track |

### Brightness & Misc

| Keybind | Action |
|---|---|
| `XF86MonBrightnessUp` | Brightness up |
| `XF86MonBrightnessDown` | Brightness down |
| `SUPER + C` | Clipboard history (cliphist + wofi) |
| `SUPER + W` | Wallpaper picker (swww + matugen) |
| `SUPER+SHIFT + R` | Reload Waybar |

---

## After Install

1. **Log out** of your current session
2. Select **Hyprland** from your display manager, or run `Hyprland` from a TTY
3. Hyprland will start with your new rice applied
4. Open a terminal: `SUPER + Return`
5. Run `matugen image ~/Pictures/wallpapers/<any-wallpaper>` to theme to your preferred wallpaper

---

## Credits

- **[binnewbs](https://github.com/binnewbs)** — original rice and dotfiles
- **[JaKooLit](https://github.com/JaKooLit)** — scripts and Waybar settings (credited in original rice)
- **[Matugen](https://github.com/InioX/matugen)** — Material You color generation
- **[swww](https://github.com/LGFae/swww)** — animated wallpaper daemon

---

## OS Check Behavior

| OS | Response |
|---|---|
| Arch Linux | Proceeds with installation |
| Gentoo | "Oh! I apologize, my king, but this is not Arch. I was trained for that." |
| Everything else | "Thanks but I'm not doing this, you stupid. Switch to Arch btw right now, noob." |

---


