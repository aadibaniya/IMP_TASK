#!/bin/bash

SOURCE_DIR="/var/app/data"
BACKUP_DIR="/var/backup"
LOG_FILE="$BACKUP_DIR/app_data.log"
BACKUP_FILE="$BACKUP_DIR/backup_$(date '+%Y.%m.%d-%H.%M.%S').tar.gz"

mkdir -p "$BACKUP_DIR"
if [[ ! -d "$SOURCE_DIR" ]]; then 
	echo "$(date '+%Y.%m.%d-%H.%M.%S') -SOURCE DIR NOT FOUND ..EXITING.." >> "$LOG_FILE"
	exit 1
fi

tar -czf "$BACKUP_FILE" "$SOURCE_DIR"
if [[ $? -eq 0 ]];then
	echo "$(date '+%Y.%m.%d-%H.%M.%S')- BACKUP SUCCESSFUL" >> "$LOG_FILE"
else
	echo "$(date '+%Y.%m.%d-%H.%M.%S')- BACKUP FAILED" >> "$LOG_FILE"
fi


