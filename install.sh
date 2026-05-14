#!/bin/bash
DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
PACKAGES=(hypr waybar rofi kitty)

for pkg in "${PACKAGES[@]}"; do
  echo "→ Stowing $pkg..."
  stow -d "$DOTFILES_DIR" -t "$HOME" "$pkg"
done
echo "✓ Listo!"
