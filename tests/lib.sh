#!/usr/bin/env bash
# Fonctions communes aux tests
# shellcheck disable=SC2034  # utilisé par les scripts qui sourcent ce fichier
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FAILS=0
pass() { echo "  ok   $1"; }
fail() { echo "  FAIL $1"; FAILS=$((FAILS+1)); }
skip() { echo "  skip $1"; }
list() { sed -e 's/#.*//' -e '/^[[:space:]]*$/d' "$1"; }
is_empty_pkg() { [ -z "$(find "$1" -type f ! -name .gitkeep -print -quit)" ]; }
