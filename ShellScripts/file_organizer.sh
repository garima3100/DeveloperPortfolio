#!/bin/bash
# Usage: ./file_organizer.sh <directory>
# Sorts files into subfolders by extension (e.g. txt/, jpg/, other/).
DIR="${1:-.}"
[ -d "$DIR" ] || { echo "Not a directory: $DIR"; exit 1; }
for f in "$DIR"/*; do
  [ -f "$f" ] || continue
  name="$(basename "$f")"
  case "$name" in
    *.*) ext="${name##*.}" ;;
    *)   ext="other" ;;
  esac
  mkdir -p "$DIR/$ext"
  mv -n "$f" "$DIR/$ext/"
  echo "Moved $name -> $ext/"
done
