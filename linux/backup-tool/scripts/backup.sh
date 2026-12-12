#!/bin/bash
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$BASE_DIR/config/backup.conf"
KEEP="${KEEP:-7}"
mkdir -p "$BACKUP_DIR"
STAMP=$(date +%F_%H%M%S)
FILE="$BACKUP_DIR/backup_$STAMP.tar.gz"
tar -czf "$FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"
echo "Backup created: $FILE"
FILES=$(ls -1t "$BACKUP_DIR"/backup_*.tar.gz)
echo "$FILES" | tail -n +$((KEEP + 1)) | while read -r OLD; do
  rm -f "$OLD"
  echo "Removed old backup: $OLD"
done
