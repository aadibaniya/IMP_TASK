#!/bin/bash


SOURCE_DIR="/var/app/data"
DEST_DIR="/var/app"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"
mkdir -p "$DEST_DIR"
BACKUP_FILE="$DEST_DIR/backup_${TIME_STAMP}.tar.gz"
LOG_FILE="/var/log"

if [[ ! -d "$SOURCE_DIR" ]]; then
	echo "$SOURCE_DIR NOT PRESENT...EXITING...." >> "$LOG_FILE"
	exit 1
fi

if tar -cvf "$BACKUP_FILE" "$SOURCE_DIR";then
	echo "$TIME_STAMP - $SOURCE_DIR backed up to $BACKUP_FILE" >> "$LOG_FILE"
else
	echo "$TIME_STAMP - backup unsuccessful" >> "$LOG_FILE"
fi

