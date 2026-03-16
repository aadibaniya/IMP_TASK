#!/bin/bash

############################################################
# TASK: Automated Backup & Archival System
#
# DESCRIPTION:
# Create daily backups of application data.
# - Check if directory exists
# - Compress into .tar.gz
# - Add timestamp
# - Log success/failure
#
# Example:
# backup-20260226-220501.tar.gz
############################################################

#!/bin/bash

SOURCE_DIR="/var/app/data"
BACKUP_DIR="/var/backup"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
BACKUP_FILE="${BACKUP_DIR}/backup_${TIME_STAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/app.log"

# Create backup directory and log file
mkdir -p "$BACKUP_DIR"
[ ! -f "$LOG_FILE" ] && echo "Application Backup Log" > "$LOG_FILE"

# Check if source directory exists
if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "$TIME_STAMP - SOURCE DIRECTORY IS MISSING ..EXITING.." >> "$LOG_FILE"
    exit 1
fi

# Perform backup
if tar -czf "$BACKUP_FILE" "$SOURCE_DIR" &>/dev/null; then
    echo "$TIME_STAMP - $SOURCE_DIR BACKED UP IN $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "$TIME_STAMP - BACKUP INSUCCESSFUL" >> "$LOG_FILE"
    exit 1
fi

#OR

#SOURCE_DIR="/var/www/html"
#BACKUP_DIR="/backup"
#LOG_FILE="/var/log/backup.log"

#mkdir -p  "$BACKUP_DIR"
#TIMESTAMP="$(date '+%Y.%m.%d-%H%M%S')"
#BACKUP_FILE="${BACKUP_DIR}/backup_${TIMESTAMP}.tar.gz"

#if [[ -d "$SOURCE_DIR" ]]; then
#	tar -cvzf "$BACKUP_FILE" "$SOURCE_DIR"
#	if [[ $? -eq 0 ]]; then
#		echo "$(date)- Backup Successful : $BACKUP_FILE" >> "$LOG_FILE"
#	else
#		echo "$(date)- Backup unsuccessful" >> "$LOG_FILE"
#	fi
#fi






#SOURCE_DIR="/var/www/html"
#BACKUP_DIR="/backup"
#LOG_FILE="/var/log/backup.log"

#mkdir -p "$BACKUP_DIR"

#TIMESTAMP="$(date '+%Y.%m.%d-%H%M%S')"
#BACKUP_FILE="${BACKUP_DIR}/backup_${TIMESTAMP}.tar.gz"

#if [[ -d "$SOURCE_DIR" ]]; then

#    if tar -czf "$BACKUP_FILE" "$SOURCE_DIR"; then
#        echo "$(date) - Backup Successful: $BACKUP_FILE" >> "$LOG_FILE"
#    else
#        echo "$(date) - Backup FAILED for $SOURCE_DIR" >> "$LOG_FILE"
#    fi

#else
#    echo "$(date) - Source directory not found: $SOURCE_DIR" >> "$LOG_FILE"
#fi



