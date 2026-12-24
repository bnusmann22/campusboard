#!/usr/bin/env bash

set -uo pipefail

usage() {
  printf 'Usage: %s [OUTPUT_FILE]\n' "${0##*/}" >&2
}

if [[ $# -gt 1 ]]; then
  usage
  exit 2
fi

if [[ $# -eq 1 ]]; then
  if ! exec > "$1"; then
    printf 'Error: cannot write report to: %s\n' "$1" >&2
    exit 1
  fi
fi

print_section() {
  printf '\n=== %s ===\n' "$1"
}

print_section "System"
printf 'Generated: %s\n' "$(date)"
printf 'Hostname: %s\n' "$(hostname 2>/dev/null || printf 'unavailable')"
printf 'Kernel: %s\n' "$(uname -sr 2>/dev/null || printf 'unavailable')"
printf 'Architecture: %s\n' "$(uname -m 2>/dev/null || printf 'unavailable')"

if [[ -r /etc/os-release ]]; then
  print_section "Operating System"
  grep -E '^(PRETTY_NAME|NAME|VERSION)=' /etc/os-release || true
fi

print_section "Uptime"
if command -v uptime >/dev/null 2>&1; then
  uptime
else
  printf 'uptime command unavailable\n'
fi

print_section "Memory"
if command -v free >/dev/null 2>&1; then
  free -h
else
  printf 'free command unavailable\n'
fi

print_section "Filesystem Usage"
if command -v df >/dev/null 2>&1; then
  df -h
else
  printf 'df command unavailable\n'
fi

print_section "Network Interfaces"
if command -v ip >/dev/null 2>&1; then
  ip address
elif command -v ifconfig >/dev/null 2>&1; then
  ifconfig
else
  printf 'ip and ifconfig commands unavailable\n'
fi
