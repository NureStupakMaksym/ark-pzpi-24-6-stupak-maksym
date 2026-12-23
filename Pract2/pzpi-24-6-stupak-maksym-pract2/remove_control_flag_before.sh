#!/usr/bin/env bash

has_conflict=0
for target in "$@"; do
  if [[ -e "${target}" && "${has_conflict}" -eq 0 ]]; then
    echo "Конфлікт: ${target}"
    has_conflict=1
  fi
done
