#!/usr/bin/env bash
# Syntaxe bash et shellcheck (si installé)
source "$(dirname "$0")/lib.sh"
cd "$ROOT" || exit 1

for f in install.sh tests/*.sh; do
  bash -n "$f" && pass "syntaxe $f" || fail "syntaxe $f"
done

if command -v shellcheck > /dev/null; then
  shellcheck -x -S warning install.sh tests/*.sh && pass "shellcheck" || fail "shellcheck"
else
  skip "shellcheck absent"
fi
exit $((FAILS > 0))
