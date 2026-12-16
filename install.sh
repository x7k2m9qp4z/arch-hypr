#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$PWD"

VM=0
if [ "${1:-}" = "--vm" ]; then VM=1; fi

list() { sed -e 's/#.*//' -e '/^[[:space:]]*$/d' "$1"; }

echo "==> Paquets"
PACMAN_OPTS=(--needed)
if [ "${ASSUME_YES:-0}" = 1 ]; then PACMAN_OPTS+=(--noconfirm); fi
install_list() {
  local pkgs
  mapfile -t pkgs < <(list "$1")
  sudo pacman -S "${PACMAN_OPTS[@]}" "${pkgs[@]}"
}
install_list packages.txt
if [ "$VM" = 1 ]; then
  install_list packages-vm.txt
  sudo systemctl enable --now qemu-guest-agent
fi

echo "==> Dotfiles"
mkdir -p "$HOME/.config"
for pkg in dotfiles/*/; do
  name=$(basename "$pkg")
  if [ -z "$(find "$pkg" -type f ! -name .gitkeep -print -quit)" ]; then
    echo "   - $name : vide, ignoré"
    continue
  fi
  for entry in "$pkg".config/*; do
    [ -e "$entry" ] || continue
    target="$HOME/.config/$(basename "$entry")"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      mv "$target" "$target.bak.$(date +%s)"
    fi
  done
  stow --restow --ignore='\.gitkeep' -d dotfiles -t "$HOME" "$name"
  echo "   + $name"
done

echo "==> Wallpapers"
mkdir -p "$HOME/Pictures"
if [ -e "$HOME/Pictures/wallpapers" ] && [ ! -L "$HOME/Pictures/wallpapers" ]; then
  mv "$HOME/Pictures/wallpapers" "$HOME/Pictures/wallpapers.bak.$(date +%s)"
fi
ln -sfn "$ROOT/wallpapers" "$HOME/Pictures/wallpapers"

echo "==> Apps"
while read -r name url <&3; do
  [ -z "${name:-}" ] && continue
  case "$name" in \#*) continue ;; esac
  if [ -d "apps/$name/.git" ]; then
    git -C "apps/$name" pull --ff-only
  else
    git clone "$url" "apps/$name"
  fi
  if [ -x "apps/$name/install.sh" ]; then "apps/$name/install.sh"; fi
done 3< apps/apps.txt

if [ ! -f dotfiles/hypr/.config/hypr/hyprland.lua ]; then
  echo "!! Pas de hyprland.lua dans dotfiles/hypr : Hyprland utilisera sa config par défaut."
fi
echo "Terminé."
