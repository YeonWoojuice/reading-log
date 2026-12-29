#!/bin/sh
set -eu
cd "$(dirname "$0")"
file="reviews/$(date +%Y/%m/%d).md"
mkdir -p "$(dirname "$file")"
if [ ! -e "$file" ]; then
  (set -C; cat template.md > "$file")
fi
printf '%s\n' "$file"
