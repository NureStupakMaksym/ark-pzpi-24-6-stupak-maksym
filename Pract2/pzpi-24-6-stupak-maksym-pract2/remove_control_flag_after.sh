#!/usr/bin/env bash
set -euo pipefail

check_conflicts() {
  local target
  for target in "$@"; do
    if [[ -e "${target}" ]]; then
      printf 'Конфлікт: %s\n' "${target}" >&2
      return 1
  fi
done
