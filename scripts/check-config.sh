#!/bin/bash
set -u
file=${1:-config/inventory.env}
if [[ ! -f $file || ! -r $file ]]; then
  printf 'Cannot read configuration: %s\n' "$file" >&2
  exit 2
fi
value=$(cat -- "$file") || exit 2
if [[ ! $value =~ ^REQUEST_TIMEOUT_SECONDS=([1-9]|[12][0-9]|30)$ ]]; then
  printf 'Invalid config: expected REQUEST_TIMEOUT_SECONDS between 1 and 30\n' >&2
  exit 1
fi
printf 'Config OK: %s\n' "$value"
