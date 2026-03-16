#!/bin/bash

SOURCE_DIR="/var/app/data"
BACKUP_DIR="/var/backup"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
BACKUP_FILE="${BACKUP_DIR}/backup_${TIME_STAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/app.log"

mkdir -p "$BACKUP_DIR"

if [[ ! -d "$SOURCE_DIR" ]]; then
	echo "$TIME_STAMP - SOURCE DIRECTORY  IS MISSING ..EXITING.."
	exit 1
fi

if tar -czf "$BACKUP_FILE" "$SOURCE_DIR" &>/dev/null; then
	echo "$TIME_STAMP - $SOURCE_DIR BACKED UP IN $BACKUP_FILE" >> "$LOG_FILE"
else
	echo "$TIME_STAMP - BACKUP INSUCCESSFUL" >> "$LOG_FILE"
fi
