#!/usr/bin/env bash

# Створює резервну копію вказаної директорії
set -euo pipefail

readonly BACKUP_DIR="/tmp/app_backups"
readonly DATE_STAMP="$(date +%Y%m%d_%H%M%S)"


# Виводить повідомлення про помилку в stderr
log_error() {
  echo "[ERROR] $*" >&2
}

# Копіює вміст вихідної директорії в архівну
# Globals:
#   BACKUP_DIR
#   DATE_STAMP
# Arguments:
#   source_dir - шлях до директорії для копіювання
# Returns:
#   0 у разі успіху, 1 у разі помилки

create_backup() {
  local source_dir="$1"
  local target_dir="${BACKUP_DIR}/backup_${DATE_STAMP}"

  if [[ ! -d "${source_dir}" ]]; then
    log_error "Директорія не існує: ${source_dir}"
    return 1
  fi

  mkdir -p "${target_dir}"
  cp -a "${source_dir}/." "${target_dir}/"
  echo "Резервну копію створено: ${target_dir}"
}

main() {
  if [[ $# -ne 1 ]]; then
    log_error "Використання: $0 <шлях_до_директорії>"
    exit 1
  fi

  create_backup "$1"
}

main "$@"
