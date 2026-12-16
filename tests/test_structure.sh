#!/usr/bin/env bash
# Vérifie que les fichiers et dossiers attendus existent
source "$(dirname "$0")/lib.sh"
cd "$ROOT" || exit 1

for f in install.sh packages.txt packages-vm.txt apps/apps.txt README.md .gitignore; do
  [ -f "$f" ] && pass "$f présent" || fail "$f manquant"
done
[ -x install.sh ] && pass "install.sh exécutable" || fail "install.sh non exécutable"
[ -d wallpapers ] && pass "wallpapers/ présent" || fail "wallpapers/ manquant"

for pkg in dotfiles/*/; do
  name=$(basename "$pkg")
  [ -d "$pkg.config" ] && pass "dotfiles/$name/.config" || fail "dotfiles/$name n'a pas de .config"
done
exit $((FAILS > 0))
