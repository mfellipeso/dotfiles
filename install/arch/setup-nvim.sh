#!/bin/bash
set -euo pipefail

# =============================================================================
# NEOVIM + LAZYGIT  (Arch)
# =============================================================================
# Configs linkadas via stow: nvim/.config/nvim e lazygit/.config/lazygit.
# Requer neovim 0.13+. Os plugins vêm do vim.pack, nas versões do nvim-pack-lock.json.

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/common.sh"

PACKAGES=(
  neovim
  lazygit
  git
  base-devel       # gcc/make p/ compilar o telescope-fzf-native
  ripgrep          # grep do telescope
  fd               # files do telescope
  fzf
  unzip            # mason
  wl-clipboard     # clipboard no Wayland
)

# --- 1. Pacotes ---------------------------------------------------------------
info "Verificando pacotes do neovim..."
pacman_install "${PACKAGES[@]}"

# --- 2. Configs ---------------------------------------------------------------
info "Verificando symlinks..."
link_pkg nvim .config/nvim
link_pkg lazygit .config/lazygit

# --- 3. Plugins (versões do nvim-pack-lock.json) ------------------------------
info "Instalando plugins..."
nvim --headless +qa
ok "plugins em dia"

ok "Setup do neovim concluído."
