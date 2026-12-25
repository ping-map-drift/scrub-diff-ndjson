#!/bin/sh
set -eu
ts=$(date -u +%Y-%m-%dT%H:%M:%SZ)
while IFS= read -r line; do
  case "$line" in
    +*scrub*|+*midi*) printf '{"ts":"%s","line":"%s"}\n' "$ts" "$(printf '%s' "$line" | tr -d '"')" ;;
  esac
done