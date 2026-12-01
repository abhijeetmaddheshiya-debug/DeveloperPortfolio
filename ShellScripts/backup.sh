#!/bin/bash
# Author: Abhijeet Maddheshiya
# Roll No: 2601201038
# Description: Creates a timestamped tar.gz backup of a target folder and logs the result.

set -u

# 1. Validate CLI argument
if [ "$#" -lt 1 ] || [ -z "${1:-}" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_INPUT="$1"

# 2. Validate source directory exists
if [ ! -d "$SOURCE_INPUT" ]; then
    echo "Error: Source folder '$SOURCE_INPUT' does not exist or is not a directory." >&2
    exit 1
fi

# Resolve source directory cleanly
SOURCE_ABS="$(cd "$SOURCE_INPUT" && pwd)"
SOURCE_PARENT="$(dirname "$SOURCE_ABS")"
SOURCE_NAME="$(basename "$SOURCE_ABS")"

# 3. Prepare backup destination and timestamped filename
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
LOG_TIME="$(date '+%Y-%m-%d %H:%M:%S')"
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="${BACKUP_DIR}/${BACKUP_FILE}"
LOG_FILE="${BACKUP_DIR}/backup.log"

# 4. Create compressed archive and log result
if tar -czf "$BACKUP_PATH" -C "$SOURCE_PARENT" "$SOURCE_NAME"; then
    BACKUP_SIZE="$(du -h "$BACKUP_PATH" | cut -f1)"
    echo "Backup created successfully: $BACKUP_PATH (Size: $BACKUP_SIZE)"
    echo "[$LOG_TIME] SUCCESS: Created $BACKUP_FILE ($BACKUP_SIZE) from $SOURCE_ABS" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive for '$SOURCE_ABS'." >&2
    echo "[$LOG_TIME] FAILED: Could not back up $SOURCE_ABS" >> "$LOG_FILE"
    exit 1
fi
