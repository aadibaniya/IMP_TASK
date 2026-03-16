#!/bin/bash
 
SOURCE_DIR="/var/log"
DEST_DIR="$SOURCE_DIR/error_logs"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
LOG_FILE="$DEST_DIR/error.log"
mkdir -p "$DEST_DIR"

for file in "$SOURCE_DIR"/*; do
	[[ -f "$file" ]] || continue
	#[[ ! -f "$file" ]] && continue
	[[ -z "$file" ]] && continue
	if grep -q -i -E "ERROR|FATAL" "$file" ; then
		base_name="$(basename "$file")"
		new_name="$DEST_DIR/${base_name}_${TIME_STAMP}"
		if mv "$file" "$new_name"; then
			echo "$TIME_STAMP - $file move to $new_name" >> "$LOG_FILE"
		else
			echo "$file couldnot be moved" >> "$LOG_FILE"
		fi
	fi
done

