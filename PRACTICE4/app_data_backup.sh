#!/bin/bash

SOURCE_DIR="/var/app/data"
BACKUP_DIR="/BACKUP"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
BACKUP_FILE="$BACKUP_DIR/backup_${TIME_STAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

if [[ -d "$SOURCE_DIR" ]]; then
	tar -czf "$BACKUP_FILE" "$SOURCE_DIR"
	if [[ $? -eq 0 ]] ; then
	
		echo "$TIME_STAMP - $SOURCE_DIR BACKED UP IN $BACKUP_FILE" >> "$LOG_FILE"
	else
		echo "$TIME_STAMP - $SOURCE_DIR BACKUP UNSUCCESSFUL" >> "$LOG_FILE"

	fi
else
	echo "$TIME_STAMP - $SOURCE_DIR NOT FOUND" >> "$LOG_FILE"
fi
