#!/bin/bash
# Author: Sakshi Saraswat

if [ -z "$1" ]; then
    echo "Error: Please provide a source folder."
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_$DATE.tar.gz"

tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$1")" "$(basename "$1")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)
    echo "Backup successful: $FILENAME"
    echo "Backup size: $SIZE"
    echo "$(date): SUCCESS - $FILENAME" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$(date): FAILED" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
