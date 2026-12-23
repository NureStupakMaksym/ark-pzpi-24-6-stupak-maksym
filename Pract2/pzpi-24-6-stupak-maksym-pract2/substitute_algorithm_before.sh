#!/usr/bin/env bash

extract_track_number() {
  local name="$1"
  echo "${name}" | sed -E 's/^([0-9]+).*/\1/'
}
