#!/bin/bash

SOURCE_DIR="/var/app/data"
BACKUP_DIR="/var/backup"
LOG_FILE="$BACKUP_DIR/add_data.log"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
BACKUP_FILE="$BACKUP_DIR/backup_${TIME_STAMP}.tar.gz"

tar -czf "$BACKUP_FILE" "$SOURCE_DIR"
if [[ $? -eq 0 ]]; then
	echo "$TIME_STAMP - $SOURCE_DIR backed up successfully" >> "$LOG_FILE"
else
	echo "$TIME_STAMP - $SOURCE_DIR backup unsuccessfull" >> "$LOG_FILE"
fi
