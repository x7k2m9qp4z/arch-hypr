#!/usr/bin/env bash
# Lance tous les tests test_*.sh
cd "$(dirname "$0")" || exit 1
rc=0
for t in test_*.sh; do
  echo "== $t"
  bash "$t" || rc=1
done
if [ "$rc" = 0 ]; then echo "Tous les tests passent."; else echo "Des tests ont échoué."; fi
exit "$rc"
