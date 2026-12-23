#!/usr/bin/env bash
set -euo pipefail

extract_track_number() {
  local name="$1"
  if [[ "${name}" =~ ^([0-9]+) ]]; then
    printf '%s\n' "${BASH_REMATCH[1]}"
  fi
}
