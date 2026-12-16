#!/usr/bin/env bash
# Vérifie le format de packages*.txt et apps/apps.txt
source "$(dirname "$0")/lib.sh"
cd "$ROOT" || exit 1

for f in packages.txt packages-vm.txt; do
  bad=$(list "$f" | grep -vE '^[a-z0-9@._+-]+$' || true)
  [ -z "$bad" ] && pass "$f : format valide" || fail "$f : lignes invalides : $bad"
done

dups=$( { list packages.txt; list packages-vm.txt; } | sort | uniq -d)
[ -z "$dups" ] && pass "aucun paquet en double" || fail "doublons : $dups"

while read -r name url extra; do
  if [[ "$name" =~ ^[A-Za-z0-9._-]+$ && "$url" =~ ^(https://|git@) && -z "$extra" ]]; then
    pass "app $name"
  else
    fail "ligne invalide dans apps.txt : $name $url $extra"
  fi
done < <(list apps/apps.txt)
exit $((FAILS > 0))
