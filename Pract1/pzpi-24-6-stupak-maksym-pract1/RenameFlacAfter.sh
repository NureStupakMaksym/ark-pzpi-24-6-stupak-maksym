#!/usr/bin/env bash

set -euo pipefail
readonly TARGET_EXT=".flac"

# Перейменовує файл із додаванням " - " після номера.
# Arguments:
#   $1 - ім'я вхідного файлу
# Outputs:
#   Відформатоване ім'я файлу у stdout

format_filename() {
  local filename="$1"
  if [[ "${filename}" =~ ^([0-9]+)[[:space:]]+([^[:space:]].*)$ ]]; then
    local track="${BASH_REMATCH[1]}"
    local title="${BASH_REMATCH[2]}"
    printf '%s - %s' "${track}" "${title}"
  else
    printf '%s' "${filename}"
  fi
}

main() {
  local apply=false
  [[ "${1:-}" == "--apply" ]] && apply=true
  local file new_name
  for file in *"${TARGET_EXT}"; do
    [[ -e "${file}" ]] || continue
    new_name="$(format_filename "${file}")"
    [[ "${file}" == "${new_name}" ]] && continue
    if [[ "${apply}" == true ]]; then
      mv -- "${file}" "${new_name}"
      printf 'Перейменовано: %s -> %s\n' "${file}" "${new_name}"
    else
      printf '[DRY-RUN] %s -> %s\n' "${file}" "${new_name}"
    fi
  done
}

main "$@"
