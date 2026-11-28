#!/usr/bin/env bash
set -euo pipefail

if [[ ${1:-} == --help || ${1:-} == -h ]]; then
  printf 'Usage: bash %s [elizoscog-checkout]\n' "${0##*/}"
  exit 0
fi

if (( $# > 1 )); then
  printf 'Usage: bash %s [elizoscog-checkout]\n' "${0##*/}" >&2
  exit 2
fi

CDPATH= cd -- "${1:-.}"
if [[ ! -f test_integration_basic.py || ! -f src/bridges/elizaos_opencog.py ]]; then
  printf 'Expected an elizoscog checkout: %s\n' "$PWD" >&2
  exit 2
fi

exec python3 -B test_integration_basic.py
