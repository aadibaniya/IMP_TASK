#!/bin/bash

SOURCE_DIR="/var/log"
LOG_DIR="/var/log/error_logs"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"
mkdir -p "$LOG_DIR"
LOG_ACTIVITY="$LOG_DIR/error.log"

for file in "$SOURCE_DIR"/*; do
	[[ ! -f "$file" ]] && continue 
	if grep -i -q -E "FATAL|ERROR" "$file"; then
		base_name="$(basename "$file")"
		new_name="$LOG_DIR/${base_name}_${TIME_STAMP}"

		if mv "$file" "$new_name" ; then
			echo "$TIME_STAMP - $file moved to $new_name successfully" >> "$LOG_ACTIVITY"
		else
			echo "$TIME_STAMP - couldnot move $file to $new_name" >> "$LOG_ACTIVITY"
		fi
	
	fi
done
