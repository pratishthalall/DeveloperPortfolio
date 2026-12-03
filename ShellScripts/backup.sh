#!/bin/bash

# Author: Pratishtha Lall
# Backup Script

echo "=============================="
echo "       BACKUP SCRIPT"
echo "=============================="
echo "Enter the folder path you want to back up:"
read folder
if [ -z "$folder" ]; then
    echo "Error: No folder path entered."
    exit 1
fi
if [ ! -d "$folder" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi
backup_dir="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$backup_dir"
timestamp=$(date +"%Y%m%d_%H%M%S")

backup_file="$backup_dir/backup_$timestamp.tar.gz"

tar -czf "$backup_file" -C "$(dirname "$folder")" "$(basename "$folder")"
if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup file: $backup_file"
    du -h "$backup_file"
else
    echo "Backup failed!"
    exit 1
fi
echo "$(date): Backup created - $backup_file" >> "$backup_dir/backup.log"

echo "Backup details saved in log file."
