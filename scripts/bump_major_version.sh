#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel)"
file="$repo_root/thunder-star.html"

if [[ ! -f "$file" ]]; then
  echo "Version bump failed: $file not found" >&2
  exit 1
fi

current_major="$(grep -Eo 'const APP_VERSION_MAJOR = [0-9]+' "$file" | head -n1 | grep -Eo '[0-9]+' || true)"
if [[ -z "$current_major" ]]; then
  echo "Version bump failed: APP_VERSION_MAJOR constant not found" >&2
  exit 1
fi

next_major=$((current_major + 1))

sed -i -E "0,/const APP_VERSION_MAJOR = [0-9]+/s//const APP_VERSION_MAJOR = ${next_major}/" "$file"

echo "Bumped major version: ${current_major} -> ${next_major}"
