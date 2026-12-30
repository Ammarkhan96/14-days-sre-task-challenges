#!/bin/bash

SOURCE_DIR="data"
BACKUP_DIR="backups"
LOG_FILE="logs/backup.log"
REPORT_FILE="reports/backup-report.txt"

DATE=$(date '+%Y-%m-%d_%H-%M-%S')
BACKUP_FILE="$BACKUP_DIR/backup-$DATE.tar.gz"

mkdir -p "$BACKUP_DIR" logs reports

echo "=================================="

if [ ! -d "$SOURCE_DIR" ] || [ -z "$(find "$SOURCE_DIR" -type f -print -quit)" ]; then
    echo "ERROR: Source directory is missing or empty"
    exit 1
fi

echo "Starting backup..."

if tar -czf "$BACKUP_FILE" "$SOURCE_DIR"; then

    echo "Backup created successfully!"

    CHECKSUM=$(sha256sum "$BACKUP_FILE" | awk '{print $1}')

    echo "$CHECKSUM  $(basename "$BACKUP_FILE")" > "$BACKUP_FILE.sha256"

    if sha256sum -c "$BACKUP_FILE.sha256"; then
        STATUS="SUCCESS"
        MESSAGE="Backup created and integrity verified"
    else
        STATUS="FAILED"
        MESSAGE="Backup integrity verification failed"
    fi

else
    STATUS="FAILED"
    MESSAGE="Backup creation failed"
fi

# Keep only the latest 5 backups.
BACKUP_COUNT=$(find "$BACKUP_DIR" -maxdepth 1 -type f -name 'backup-*.tar.gz' | wc -l)

if [ "$BACKUP_COUNT" -gt 5 ]; then
    find "$BACKUP_DIR" -maxdepth 1 -type f -name 'backup-*.tar.gz' -printf '%f\n' |
        sort | head -n -5 |
        while read -r file; do
            rm -f "$BACKUP_DIR/$file" "$BACKUP_DIR/$file.sha256"
        done
fi

{
    echo "Linux Backup Report"
    echo "Date: $DATE"
    echo "Status: $STATUS"
    echo "Message: $MESSAGE"
    echo "Backup: $BACKUP_FILE"
} > "$REPORT_FILE"

echo "[$DATE] $STATUS - $MESSAGE" >> "$LOG_FILE"

echo "$MESSAGE"
echo "Backup file: $BACKUP_FILE"
echo "=================================="

if [ "$STATUS" != "SUCCESS" ]; then
    exit 1
fi
