#!/usr/bin/env bash
# Déploie chaque paquet de dotfiles/ dans un HOME temporaire
source "$(dirname "$0")/lib.sh"
command -v stow > /dev/null || { skip "stow absent"; exit 0; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

for pkg in "$ROOT"/dotfiles/*/; do
  name=$(basename "$pkg")
  if is_empty_pkg "$pkg"; then skip "$name : vide"; continue; fi
  if stow --ignore='\.gitkeep' -d "$ROOT/dotfiles" -t "$tmp" "$name" 2> /dev/null; then
    pass "stow $name"
  else
    fail "stow $name"
  fi
done
exit $((FAILS > 0))
