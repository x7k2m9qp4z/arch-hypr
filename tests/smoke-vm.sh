#!/usr/bin/env bash
# À lancer dans la VM APRÈS ./install.sh --vm (hors de tests/run.sh)
source "$(dirname "$0")/lib.sh"
cd "$ROOT" || exit 1

for p in $(list packages.txt); do
  pacman -Q "$p" > /dev/null 2>&1 && pass "installé : $p" || fail "non installé : $p"
done

for pkg in dotfiles/*/; do
  name=$(basename "$pkg")
  if is_empty_pkg "$pkg"; then skip "$name : vide"; continue; fi
  for entry in "$pkg".config/*; do
    t="$HOME/.config/$(basename "$entry")"
    [ -L "$t" ] && pass "lien $t" || fail "lien manquant : $t"
  done
done

[ -L "$HOME/Pictures/wallpapers" ] && pass "lien wallpapers" || fail "lien wallpapers manquant"
command -v Hyprland > /dev/null && pass "Hyprland dans le PATH" || fail "Hyprland introuvable"
exit $((FAILS > 0))
