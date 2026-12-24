#!/usr/bin/env bash

set -euo pipefail

usage() {
  printf 'Usage: %s SOURCE_DIR [BACKUP_DIR]\n' "${0##*/}" >&2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
  exit 2
fi

if [[ ! -d "$1" ]]; then
  printf 'Error: source directory does not exist: %s\n' "$1" >&2
  exit 1
fi

source_dir=$(cd -- "$1" && pwd -P)
source_parent=$(dirname -- "$source_dir")
source_name=$(basename -- "$source_dir")
backup_dir=${2:-"$PWD/backups"}

mkdir -p -- "$backup_dir"
backup_dir=$(cd -- "$backup_dir" && pwd -P)

case "$backup_dir/" in
  "$source_dir/"*)
    printf 'Error: backup directory must not be inside the source directory.\n' >&2
    exit 1
    ;;
esac

timestamp=$(date '+%Y%m%d_%H%M%S')
archive="$backup_dir/${source_name}_${timestamp}.tar.gz"

if [[ -e "$archive" ]]; then
  printf 'Error: backup already exists: %s\n' "$archive" >&2
  exit 1
fi

tar -czf "$archive" -C "$source_parent" "$source_name"
printf 'Backup created: %s\n' "$archive"
