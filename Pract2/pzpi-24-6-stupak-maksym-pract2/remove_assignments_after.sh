#!/usr/bin/env bash
set -euo pipefail

normalize_track_name() {
  local source_path="$1"
  local relative_name="${source_path#./}"
  local clean_name="${relative_name%.flac}_clean.flac"
  printf '%s\n' "${clean_name}"
}
