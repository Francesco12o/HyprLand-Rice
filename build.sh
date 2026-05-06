#!/usr/bin/env bash

# ============================================================
#  PEACE WAS NEVER AN OPTION — Hyprland Config Rice
#  Arch Linux Only. No exceptions.
# ============================================================

set -e

# ─── COLOR CODES ────────────────────────────────────────────
RESET="\e[0m"
BOLD="\e[1m"
DIM="\e[2m"

# Regular colors
BLACK="\e[30m"
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
MAGENTA="\e[35m"
CYAN="\e[36m"
WHITE="\e[37m"

# Bright colors
BBLACK="\e[90m"
BRED="\e[91m"
BGREEN="\e[92m"
BYELLOW="\e[93m"
BBLUE="\e[94m"
BMAGENTA="\e[95m"
BCYAN="\e[96m"
BWHITE="\e[97m"

# Background colors
BG_BLACK="\e[40m"
BG_RED="\e[41m"
BG_GREEN="\e[42m"
BG_BLUE="\e[44m"
BG_MAGENTA="\e[45m"
BG_CYAN="\e[46m"

# ─── ASCII ANIME CHARACTER ───────────────────────────────────
clear
echo ""
echo -e "${BMAGENTA}${BOLD}                    ／￣￣￣￣＼${RESET}"
echo -e "${BMAGENTA}${BOLD}                  ／   ／ ＼   ＼${RESET}"
echo -e "${BMAGENTA}${BOLD}                ／  ／       ＼  ＼${RESET}"
echo -e "${BCYAN}${BOLD}               ｜  ｜  ${BYELLOW}◉  ◉${BCYAN}  ｜  ｜${RESET}"
echo -e "${BCYAN}${BOLD}               ｜  ｜   ${BWHITE}▽${BCYAN}      ｜  ｜${RESET}"
echo -e "${BCYAN}${BOLD}               ｜  ｜  ${BRED}───${BCYAN}     ｜  ｜${RESET}"
echo -e "${BMAGENTA}${BOLD}                ＼  ＼            ／ ／${RESET}"
echo -e "${BMAGENTA}${BOLD}                  ＼  ＼＿＿＿／ ／${RESET}"
echo -e "${BBLUE}${BOLD}          ／￣￣  ＿｜￣￣￣￣｜＿  ￣￣＼${RESET}"
echo -e "${BBLUE}${BOLD}         ｜      ／  ｜       ｜  ＼      ｜${RESET}"
echo -e "${BCYAN}${BOLD}         ｜     ｜   ｜       ｜   ｜     ｜${RESET}"
echo -e "${BCYAN}${BOLD}         ｜     ｜   ｜       ｜   ｜     ｜${RESET}"
echo -e "${BMAGENTA}${BOLD}          ＼    ＼  ｜       ｜  ／    ／${RESET}"
echo -e "${BBLUE}${BOLD}            ＼   ＼ ｜       ｜ ／   ／${RESET}"
echo -e "${BBLUE}${BOLD}         ／￣｜   ｜ ｜       ｜ ｜   ｜￣＼${RESET}"
echo -e "${BCYAN}${BOLD}        ｜   ｜   ｜ ｜       ｜ ｜   ｜   ｜${RESET}"
echo -e "${BMAGENTA}${BOLD}        ｜   ｜   ｜  ＿＿＿  ｜ ｜   ｜   ｜${RESET}"
echo -e "${BBLUE}${BOLD}         ＼  ＼  ／ ／     ＼ ＼  ／  ／${RESET}"
echo -e "${BCYAN}${BOLD}           ＼＿＼／  ＿     ＿  ＼／＿／${RESET}"
echo -e "${BMAGENTA}${BOLD}                  ｜ ｜   ｜ ｜${RESET}"
echo -e "${BBLUE}${BOLD}                  ｜ ｜   ｜ ｜${RESET}"
echo -e "${BCYAN}${BOLD}                  ｜＿｜   ｜＿｜${RESET}"
echo ""

sleep 0.5

# ─── TITLE BANNER ───────────────────────────────────────────
echo -e "${BBLUE}${BOLD}"
echo "  ██████╗ ███████╗ █████╗  ██████╗███████╗    ██╗    ██╗ █████╗ ███████╗"
echo "  ██╔══██╗██╔════╝██╔══██╗██╔════╝██╔════╝    ██║    ██║██╔══██╗██╔════╝"
echo "  ██████╔╝█████╗  ███████║██║     █████╗      ██║ █╗ ██║███████║███████╗"
echo "  ██╔═══╝ ██╔══╝  ██╔══██║██║     ██╔══╝      ██║███╗██║██╔══██║╚════██║"
echo "  ██║     ███████╗██║  ██║╚██████╗███████╗    ╚███╔███╔╝██║  ██║███████║"
echo "  ╚═╝     ╚══════╝╚═╝  ╚═╝ ╚═════╝╚══════╝     ╚══╝╚══╝ ╚═╝  ╚═╝╚══════╝"
echo ""
echo "  ███╗   ██╗███████╗██╗   ██╗███████╗██████╗      █████╗ ███╗   ██╗"
echo "  ████╗  ██║██╔════╝██║   ██║██╔════╝██╔══██╗    ██╔══██╗████╗  ██║"
echo "  ██╔██╗ ██║█████╗  ██║   ██║█████╗  ██████╔╝    ███████║██╔██╗ ██║"
echo "  ██║╚██╗██║██╔══╝  ╚██╗ ██╔╝██╔══╝  ██╔══██╗    ██╔══██║██║╚██╗██║"
echo "  ██║ ╚████║███████╗ ╚████╔╝ ███████╗██║  ██║    ██║  ██║██║ ╚████║"
echo "  ╚═╝  ╚═══╝╚══════╝  ╚═══╝  ╚══════╝╚═╝  ╚═╝    ╚═╝  ╚═╝╚═╝  ╚═══╝"
echo -e "${RESET}"

echo -e "${BWHITE}${BOLD}           ~~~ HyprLand Config Rice — binnewbs/arch-hyprland ~~~${RESET}"
echo ""
sleep 1

# ─── OS DETECTION ───────────────────────────────────────────
echo -e "${BWHITE}${BOLD}[*] Detecting your operating system...${RESET}"
sleep 0.5

OS_ID=""
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS_ID="${ID}"
    OS_NAME="${NAME}"
elif [ -f /etc/arch-release ]; then
    OS_ID="arch"
    OS_NAME="Arch Linux"
else
    OS_ID="unknown"
    OS_NAME="Unknown"
fi

if [ "${OS_ID}" = "gentoo" ]; then
    echo ""
    echo -e "${BMAGENTA}${BOLD}"
    echo "  ╔══════════════════════════════════════════════════════════════╗"
    echo "  ║                                                              ║"
    echo "  ║   Oh! I apologize, my king, but this is not Arch.           ║"
    echo "  ║   I was trained for that.                                    ║"
    echo "  ║                                                              ║"
    echo "  ║   Your Gentoo throne is magnificent, but I cannot serve      ║"
    echo "  ║   you here. Please accept my humble withdrawal.              ║"
    echo "  ║                                                              ║"
    echo "  ╚══════════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"
    exit 1
fi

if [ "${OS_ID}" != "arch" ]; then
    echo ""
    echo -e "${BRED}${BOLD}"
    echo "  ╔══════════════════════════════════════════════════════════════╗"
    echo "  ║                                                              ║"
    echo "  ║   Thanks, but I'm not doing this, you stupid.               ║"
    echo "  ║   Switch to Arch btw right now, noob.                        ║"
    echo "  ║                                                              ║"
    echo -e "  ║   Detected: ${BYELLOW}${OS_NAME}${BRED}                 "
    echo "  ║                                                              ║"
    echo "  ╚══════════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"
    exit 1
fi

echo -e "${BGREEN}${BOLD}[✓] Arch Linux detected. Let's cook.${RESET}"
echo ""
sleep 0.5

# ─── HEADER FUNCTION ────────────────────────────────────────
print_step() {
    echo ""
    echo -e "${BBLUE}${BOLD}╔══════════════════════════════════════════════════════════════╗${RESET}"
    echo -e "${BBLUE}${BOLD}║  ${BWHITE}$1${BBLUE}${BOLD}"
    echo -e "${BBLUE}${BOLD}╚══════════════════════════════════════════════════════════════╝${RESET}"
    echo ""
}

print_ok() {
    echo -e "${BGREEN}${BOLD}  [✓] $1${RESET}"
}

print_info() {
    echo -e "${BCYAN}  [i] $1${RESET}"
}

print_warn() {
    echo -e "${BYELLOW}  [!] $1${RESET}"
}

# ─── STEP 1: CLEAN OLD HYPRLAND CONFIG ──────────────────────
print_step "STEP 1 — Cleaning old Hyprland config (keeping structure)"

HYPR_CONFIG_DIR="$HOME/.config/hypr"

if [ -d "$HYPR_CONFIG_DIR" ]; then
    print_info "Found existing Hyprland config at $HYPR_CONFIG_DIR"
    print_info "Clearing contents (preserving directory structure)..."

    find "$HYPR_CONFIG_DIR" -type f | while read -r f; do
        > "$f"
        print_ok "Cleared: $f"
    done

    print_ok "Hyprland config directory cleaned (files emptied, structure preserved)"
else
    print_info "No existing Hyprland config found. Creating directory..."
    mkdir -p "$HYPR_CONFIG_DIR"
    print_ok "Created $HYPR_CONFIG_DIR"
fi

# ─── STEP 2: CREATE CONFIGS FOLDER AND CLONE REPO ───────────
print_step "STEP 2 — Cloning arch-hyprland rice repo"

CONFIGS_DIR="$HOME/Configs"

if [ ! -d "$CONFIGS_DIR" ]; then
    mkdir -p "$CONFIGS_DIR"
    print_ok "Created ~/Configs directory"
else
    print_info "~/Configs already exists"
fi

REPO_DIR="$CONFIGS_DIR/arch-hyprland"

if [ -d "$REPO_DIR" ]; then
    print_warn "arch-hyprland already cloned. Pulling latest changes..."
    git -C "$REPO_DIR" pull
    print_ok "Repo updated"
else
    print_info "Cloning https://github.com/binnewbs/arch-hyprland.git ..."
    git clone https://github.com/binnewbs/arch-hyprland.git "$REPO_DIR"
    print_ok "Repo cloned to $REPO_DIR"
fi

# ─── STEP 3: INSTALL DEPENDENCIES ───────────────────────────
print_step "STEP 3 — Installing packages via pacman"

print_info "Updating package database..."
sudo pacman -Sy

print_info "Installing core Hyprland stack and tools..."
sudo pacman -S --needed --noconfirm \
    hyprland \
    xdg-desktop-portal-hyprland \
    waybar \
    kitty \
    zsh \
    starship \
    wofi \
    mako \
    grim \
    slurp \
    swappy \
    wl-clipboard \
    cliphist \
    swww \
    matugen \
    pipewire \
    pipewire-pulse \
    wireplumber \
    pavucontrol \
    brightnessctl \
    thunar \
    gvfs \
    polkit-gnome \
    networkmanager \
    git \
    curl \
    ttf-jetbrains-mono \
    ttf-firacode-nerd \
    noto-fonts \
    noto-fonts-emoji

print_ok "All packages installed"

# ─── STEP 4: ENABLE SYSTEM SERVICES ─────────────────────────
print_step "STEP 4 — Enabling system services"

print_info "Enabling NetworkManager..."
sudo systemctl enable --now NetworkManager
print_ok "NetworkManager enabled"

print_info "Enabling PipeWire audio services..."
systemctl --user enable --now pipewire pipewire-pulse wireplumber
print_ok "PipeWire, PipeWire-Pulse, WirePlumber enabled"

# ─── STEP 5: INSTALL AUR PACKAGES (optional, yay) ───────────
print_step "STEP 5 — Checking AUR helper (yay)"

if ! command -v yay &>/dev/null; then
    print_info "yay not found. Installing yay AUR helper..."
    TEMP_YAY="$(mktemp -d)"
    git clone https://aur.archlinux.org/yay.git "$TEMP_YAY/yay"
    (cd "$TEMP_YAY/yay" && makepkg -si --noconfirm)
    rm -rf "$TEMP_YAY"
    print_ok "yay installed"
else
    print_ok "yay is already installed"
fi

print_info "Installing AUR packages (hyprshot, hyprpicker, etc.)..."
yay -S --needed --noconfirm \
    hyprshot \
    hyprpicker \
    wlogout \
    swww \
    swaylock-effects || print_warn "Some AUR packages may have failed — check manually"

print_ok "AUR packages done"

# ─── STEP 6: COPY CONFIGS ───────────────────────────────────
print_step "STEP 6 — Deploying configs from cloned repo"

DOTFILES="$REPO_DIR"

# Copy all .config subdirectories
if [ -d "$DOTFILES/.config" ]; then
    print_info "Copying .config/* to ~/.config/ ..."

    for dir in "$DOTFILES/.config"/*/; do
        dirname=$(basename "$dir")
        dest="$HOME/.config/$dirname"

        mkdir -p "$dest"
        cp -r "$dir"* "$dest/" 2>/dev/null || true
        print_ok "Deployed config: ~/.config/$dirname"
    done
else
    print_warn ".config directory not found in cloned repo. Skipping."
fi

# Copy wallpapers
if [ -d "$DOTFILES/wallpapers" ]; then
    print_info "Copying wallpapers to ~/Pictures/wallpapers/ ..."
    mkdir -p "$HOME/Pictures/wallpapers"
    cp -r "$DOTFILES/wallpapers/"* "$HOME/Pictures/wallpapers/"
    print_ok "Wallpapers copied to ~/Pictures/wallpapers/"
else
    print_warn "No wallpapers directory found in repo"
fi

# Copy .zshrc
if [ -f "$DOTFILES/.zshrc" ]; then
    print_info "Copying .zshrc to ~/ ..."
    cp "$DOTFILES/.zshrc" "$HOME/.zshrc"
    print_ok ".zshrc installed"
else
    print_warn ".zshrc not found in repo"
fi

# ─── STEP 7: SET ZSH AS DEFAULT SHELL ───────────────────────
print_step "STEP 7 — Setting Zsh as default shell"

if [ "$SHELL" != "$(which zsh)" ]; then
    print_info "Changing default shell to Zsh..."
    chsh -s "$(which zsh)"
    print_ok "Default shell changed to Zsh (re-login to take effect)"
else
    print_ok "Zsh is already the default shell"
fi

# ─── STEP 8: STARSHIP PROMPT INIT ───────────────────────────
print_step "STEP 8 — Verifying Starship prompt"

if command -v starship &>/dev/null; then
    print_ok "Starship is installed"
else
    print_info "Starship not found via pacman. Installing via curl..."
    curl -sS https://starship.rs/install.sh | sh -s -- --yes
    print_ok "Starship installed"
fi

# ─── STEP 9: MATUGEN INITIAL SETUP ──────────────────────────
print_step "STEP 9 — Matugen color scheme setup"

FIRST_WALL=$(find "$HOME/Pictures/wallpapers" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" -o -name "*.webp" \) | head -n 1)

if command -v matugen &>/dev/null && [ -n "$FIRST_WALL" ]; then
    print_info "Running matugen on first wallpaper: $FIRST_WALL ..."
    matugen image "$FIRST_WALL" || print_warn "matugen run failed — run it manually after login"
    print_ok "Matugen color scheme generated"
elif ! command -v matugen &>/dev/null; then
    print_warn "matugen not found in PATH — generate colors manually after login"
else
    print_warn "No wallpaper found. Add wallpapers to ~/Pictures/wallpapers/ then run: matugen image <wallpaper>"
fi

# ─── STEP 10: POLKIT GNOME AUTOSTART ────────────────────────
print_step "STEP 10 — Polkit autostart check"

HYPR_AUTOSTART="$HOME/.config/hypr/autostart.conf"
if [ -f "$HYPR_AUTOSTART" ] || [ -f "$HOME/.config/hypr/hyprland.conf" ]; then
    print_info "Checking if polkit-gnome is configured for autostart..."
    if ! grep -qr "polkit-gnome" "$HOME/.config/hypr/" 2>/dev/null; then
        print_warn "polkit-gnome may not be set to autostart in your Hyprland config."
        print_warn "Add this to your hyprland.conf exec-once section:"
        echo -e "${BWHITE}    exec-once = /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1${RESET}"
    else
        print_ok "polkit-gnome autostart found in config"
    fi
else
    print_warn "hyprland.conf not found. Deploy configs first then verify polkit autostart."
fi

# ─── STEP 11: SET CORRECT PERMISSIONS ───────────────────────
print_step "STEP 11 — Fixing script permissions"

find "$HOME/.config/hypr" -name "*.sh" -exec chmod +x {} \;
find "$HOME/.config/waybar" -name "*.sh" -exec chmod +x {} \;
print_ok "Script permissions fixed"

# ─── STEP 12: XDG PORTAL SETUP ──────────────────────────────
print_step "STEP 12 — XDG Desktop Portal configuration"

XDG_PORTAL_CONF="/usr/share/xdg-desktop-portal/hyprland-portals.conf"
if [ -f "$XDG_PORTAL_CONF" ]; then
    print_ok "xdg-desktop-portal-hyprland config found"
else
    print_warn "XDG portal config not found. Ensure xdg-desktop-portal-hyprland is installed"
fi

# ─── FINAL: KEYBINDS SUMMARY ────────────────────────────────
print_step "KEYBINDS & HOTKEYS REFERENCE"

echo -e "${BBLUE}${BOLD}"
echo "  ╔══════════════════════════════════════════════════════════════════════╗"
echo "  ║               HYPRLAND KEYBINDS REFERENCE                          ║"
echo "  ╠══════════════════════════════════════════════════════════════════════╣"
echo "  ║                                                                      ║"
echo "  ║  SUPER          = Windows/Meta key (modifier)                        ║"
echo "  ║                                                                      ║"
echo "  ╠════════════════════════╦═════════════════════════════════════════════╣"
echo "  ║  KEYBIND               ║  ACTION                                     ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo -e "  ║${BWHITE}  SUPER + Return         ${BBLUE}║  Launch Kitty terminal                    ║${RESET}${BBLUE}${BOLD}"
echo "  ║  SUPER + Q             ║  Close active window                        ║"
echo "  ║  SUPER + E             ║  Launch Thunar file manager                 ║"
echo "  ║  SUPER + Space         ║  Launch Wofi app launcher                   ║"
echo "  ║  SUPER + L             ║  Lock screen (swaylock)                     ║"
echo "  ║  SUPER + M             ║  Exit Hyprland (logout)                     ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  MOVEMENT & WINDOWS    ║                                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  SUPER + H/J/K/L       ║  Move focus left/down/up/right (vim)        ║"
echo "  ║  SUPER + Arrow Keys    ║  Move focus directionally                   ║"
echo "  ║  SUPER+SHIFT + H/J/K/L ║  Move window in direction                   ║"
echo "  ║  SUPER + F             ║  Toggle fullscreen                          ║"
echo "  ║  SUPER + V             ║  Toggle floating window                     ║"
echo "  ║  SUPER + P             ║  Toggle pseudo-tiling                       ║"
echo "  ║  SUPER + J             ║  Toggle split layout                        ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  WORKSPACES            ║                                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  SUPER + 1–9           ║  Switch to workspace 1–9                    ║"
echo "  ║  SUPER+SHIFT + 1–9     ║  Move window to workspace 1–9               ║"
echo "  ║  SUPER + Scroll Up     ║  Go to next workspace                       ║"
echo "  ║  SUPER + Scroll Down   ║  Go to previous workspace                   ║"
echo "  ║  SUPER + S             ║  Toggle special (scratchpad) workspace       ║"
echo "  ║  SUPER+SHIFT + S       ║  Move to special workspace                  ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  SCREENSHOTS           ║                                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  Print                 ║  Screenshot current monitor                 ║"
echo "  ║  SUPER + Print         ║  Screenshot all monitors                    ║"
echo "  ║  SUPER+SHIFT + S       ║  Area screenshot with slurp + swappy        ║"
echo "  ║  ALT + Print           ║  Screenshot active window                   ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  MEDIA / AUDIO         ║                                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  XF86AudioRaiseVolume  ║  Volume Up                                  ║"
echo "  ║  XF86AudioLowerVolume  ║  Volume Down                                ║"
echo "  ║  XF86AudioMute         ║  Mute/Unmute audio                          ║"
echo "  ║  XF86AudioPlay         ║  Play/Pause media                           ║"
echo "  ║  XF86AudioNext         ║  Next track                                 ║"
echo "  ║  XF86AudioPrev         ║  Previous track                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  BRIGHTNESS            ║                                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  XF86MonBrightnessUp   ║  Brightness Up (brightnessctl)              ║"
echo "  ║  XF86MonBrightnessDown ║  Brightness Down (brightnessctl)            ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  CLIPBOARD & MISC      ║                                             ║"
echo "  ╠════════════════════════╬═════════════════════════════════════════════╣"
echo "  ║  SUPER + C             ║  Open clipboard history (cliphist + wofi)   ║"
echo "  ║  SUPER + N             ║  Toggle notification center (mako)          ║"
echo "  ║  SUPER + W             ║  Open wallpaper picker (swww + matugen)     ║"
echo "  ║  SUPER+SHIFT + R       ║  Reload Waybar                              ║"
echo "  ╚════════════════════════╩═════════════════════════════════════════════╝"
echo -e "${RESET}"

echo ""
echo -e "${BGREEN}${BOLD}  ╔══════════════════════════════════════════════════════════════╗${RESET}"
echo -e "${BGREEN}${BOLD}  ║                                                              ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║   Installation complete! Log out and start Hyprland.         ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║                                                              ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║   Tips:                                                      ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║   • Run 'matugen image <wallpaper>' to theme your rice       ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║   • Wallpapers live in ~/Pictures/wallpapers/                ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║   • Check ~/.config/hypr/hyprland.conf for all settings      ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║   • Waybar config is at ~/.config/waybar/                    ║${RESET}"
echo -e "${BGREEN}${BOLD}  ║                                                              ║${RESET}"
echo -e "${BGREEN}${BOLD}  ╚══════════════════════════════════════════════════════════════╝${RESET}"
echo ""
echo -e "${BBLUE}${BOLD}  Peace was never an option. Your rice is ready.${RESET}"
echo ""
