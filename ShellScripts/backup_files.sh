#!/bin/bash
# Script 2: Automated Directory Backup Script
# Author: Developer Portfolio (Q2 - CO2)

SOURCE_DIR="../Linux"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="./backup_$TIMESTAMP"

echo "Starting automated backup..."

if [ -d "$SOURCE_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    cp -r "$SOURCE_DIR"/* "$BACKUP_DIR"/
    echo "Success: Files from $SOURCE_DIR backed up to $BACKUP_DIR"
    ls -lh "$BACKUP_DIR"
else
    echo "Error: Source directory $SOURCE_DIR not found."
    exit 1
fi
