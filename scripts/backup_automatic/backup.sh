#!/bin/bash

SOURCE="/home/logs"
BACKUPDIR="/home/scripts/backup_automatic"

filename="backup_$(date +%F).tar.gz"

# Create backup directory if not exists
mkdir -p "$BACKUPDIR"

# Check source directory
if [ ! -d "$SOURCE" ]
then
    echo "ERROR: Source directory does not exist!"
    exit 1
fi

# Create backup
tar -czf "$BACKUPDIR/$filename" "$SOURCE"

# Check backup status
if [ $? -eq 0 ]
then
    echo "Backup Completed Successfully!"
else
    echo "Backup Failed!"
fi
