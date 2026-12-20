#!/usr/bin/env bash
# Copyright (c) 2026 Oleksandr Tishchenko / Marketing America Corp
set -euo pipefail

repo_root="$(cd -- "${1:-.}" && pwd -P)"
cd -- "$repo_root"

if ! command -v php >/dev/null 2>&1; then
  echo "Native quality requires PHP CLI." >&2
  exit 2
fi

# The owner pack has PHP tooling files, not an application src/ tree.
# Parse the tracked PHP files without loading or executing them.
git ls-files -z -- '*.php' | (
  count=0
  while IFS= read -r -d '' file; do
    if [[ ! -f "$file" || -L "$file" ]]; then
      echo "Expected a regular tracked PHP file: $file" >&2
      exit 2
    fi
    php -n -l "./$file" || exit 1
    count=$((count + 1))
  done
  printf 'Owner-pack PHP syntax: PASS (%s tracked PHP file(s)).\n' "$count"
)
