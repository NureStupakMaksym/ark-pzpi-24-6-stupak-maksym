#!/usr/bin/env bash

normalize_track_name() {
local input_name="$1"
input_name="${input_name#./}"
input_name="${input_name%.flac}_clean.flac"
printf '%s\n' "${input_name}"
}
