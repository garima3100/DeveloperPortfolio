#!/bin/bash
# Usage: ./backup.sh <source_dir> [dest_dir]
# Creates a timestamped .tar.gz backup of a directory.
set -e
SRC="$1"
DEST="${2:-$HOME/backups}"
if [ -z "$SRC" ] || [ ! -d "$SRC" ]; then
  echo "Usage: $0 <source_dir> [dest_dir]"; exit 1
fi
mkdir -p "$DEST"
FILE="$DEST/backup_$(basename "$SRC")_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"
echo "Backup created: $FILE"
