#!/bin/bash

SOURCE_DIR="/var/log"
DEST_DIR="$SOURCE_DIR/error_logs"
LOG_FILE="$DEST_DIR/error_fatal.log"

mkdir -p "$DEST_DIR"

if [[ ! -d "$SOURCE_DIR" ]];then
	echo "$(date '+%Y.%m.%d-%H.%M.%S') - $SOURCE_DIR NOT FOUND...EXITING.." >> "$LOG_FILE"
	exit 1
fi

for file in "$SOURCE_DIR"/*;do
	[[ -d "$file" ]] && continue
	[[ -z "$file" ]] && continue
	if grep -i -q -E "ERROR|FATAL" "$file"; then
		base_name=$(basename "$file")
		new_name="$DEST_DIR/${base_name}_$(date '+%Y.%m.%d-%H.%M.%S')"
		mv "$file" "$new_name"
		if [[ $? -eq 0 ]];then
			echo "$file moved to $new_name" >> "$LOG_FILE"
		else
			echo "$file movement failed" >> "$LOG_FILE"
		fi
	fi
done
