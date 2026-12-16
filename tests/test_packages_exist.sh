#!/usr/bin/env bash
# Vérifie que chaque paquet existe dans les dépôts (uniquement sur Arch)
source "$(dirname "$0")/lib.sh"
command -v pacman > /dev/null || { skip "pacman absent : test à lancer sur Arch"; exit 0; }
cd "$ROOT" || exit 1

for p in $(list packages.txt; list packages-vm.txt); do
  pacman -Si "$p" > /dev/null 2>&1 && pass "paquet $p" || fail "paquet introuvable : $p"
done
exit $((FAILS > 0))
