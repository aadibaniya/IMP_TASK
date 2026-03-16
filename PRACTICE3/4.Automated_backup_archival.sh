#!/bin/bash

SOURCE_DIR="/var/app/data"
BACKUP_DIR="/var/app/backup"
TIME_STAMP="$(date '+%Y.%m.%d-%H:%M:%S')"
LOG_FILE="${BACKUP_DIR}/backup.log"
COMPRESSED_FILE="$BACKUP_DIR/backup_${TIME_STAMP}tar.gz"
mkdir -p "$BACKUP_DIR"

if [[ -d "$SOURCE_DIR" ]]; then
	
	if tar -czf "$COMPRESSED_FILE" "$SOURCE_DIR" &>/dev/null ; then
		
		echo "$TIME_STAMP - $SOURCE_DIR COMPRESSED TO $COMPRESSED_FILE" >> "$LOG_FILE"
	else
		echo "$TIME_STAMP - $SOURCE_DIR COMPRESSION UNSUCCESSFULL" >> "$LOG_FILE"
	fi
fi

