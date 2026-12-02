#!/bin/bash

SOURCE="$HOME/DeveloperPortfolio"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

DATE=$(date +%Y-%m-%d_%H-%M-%S)

tar --exclude="$SOURCE/.git" \
-czf "$BACKUP_DIR/backup_$DATE.tar.gz" \
-C "$HOME" DeveloperPortfolio

echo "=================================="
echo "       BACKUP SCRIPT REPORT"
echo "=================================="
echo "Backup completed successfully!"
echo "Source: $SOURCE"
echo "Destination: $BACKUP_DIR"
echo "Backup file: backup_$DATE.tar.gz"
echo "=================================="
