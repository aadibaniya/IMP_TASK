#!/bin/bash

SOURCE_DIR="/var/log"
DEST_DIR="/var/error"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
LOG_FILE="$DEST_DIR/error_fatal.log"

mkdir -p "$DEST_DIR"

for file in "$SOURCE_DIR"/*; do 

	[[ -f "$file" ]] || continue
	if grep -i -q -E "ERROR|FATAL" "$file"; then
		BASE_NAME=$(basename "$file")
		NEW_NAME="$DEST_DIR/${BASE_NAME}_${TIME_STAMP}"
		
		cp "$file" "$NEW_NAME"
		if [[ $? -eq 0 ]]; then
			echo "$TIME_STAMP- $file  MOVED TO $NEW_NAME" >> "$LOG_FILE"
		else
			echo "$TIME_STAMP - $file couldnot be moved" >> "$LOG_FILE"
		fi
	fi
done


