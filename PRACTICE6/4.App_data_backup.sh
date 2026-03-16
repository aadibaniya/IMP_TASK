#!/bin/bash

SOURCE_DIR="/var/app/data"
DEST_DIR="/var/backup"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"
LOG_FILE="/var/backup.log"
BACKUP_FILE="${DEST_DIR}/app_backup_${TIME_STAMP}.tar.gz"

mkdir -p "$DEST_DIR"

if tar -czf  "$BACKUP_FILE" "$SOURCE_DIR"; then 
	echo "$TIME_STAMP - $SOURCE_DIR BACKUP CRATED IN $BACKUP_FILE" >> "$LOG_FILE"
else
	echo "$TIME_STAMP - BACKUP  COULDNOT BE CREATED" >> "$LOG_FILE"
fi


