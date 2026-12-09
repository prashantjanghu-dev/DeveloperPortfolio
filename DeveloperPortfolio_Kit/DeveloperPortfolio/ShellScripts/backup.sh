#!/bin/bash
# Author: Prashant Janghu (Roll No: 2601420024)
# Description: Creates a timestamped .tar.gz backup of a folder

if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: folder '$1' does not exist."
    exit 1
fi

SRC=$(realpath "$1")
DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"

STAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_${STAMP}.tar.gz"

if tar -czf "$DEST/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$DEST/$FILE" | cut -f1)
    echo "Backup successful: $FILE (size: $SIZE)"
    echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $FILE | $SIZE" >> "$DEST/backup.log"
else
    echo "Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') | FAILED | $1" >> "$DEST/backup.log"
    exit 1
fi
