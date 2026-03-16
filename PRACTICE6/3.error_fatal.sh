#!/bin/bash

SOURCE_DIR="/var/log"
DEST_DIR="/var/error"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')

mkdir -p "$DEST_DIR"

for file in "${SOURCE_DIR}"/* ; do 
	[[ -z "$file" ]] && continue
	[[ -f "$file" ]] || continue
	if grep -i -q -E "ERROR|FATAL" "$file" ;then
		base_name=$(basename "$file")
		new_name="$DEST_DIR/${base_name}_${TIME_STAMP}"

		mv "$file" "$new_name"
		if [[ $? -eq 0 ]]; then 
			echo "${TIME_STAMP} - $file moved to $new_name successfully"
		else
			echo "${TIME_STAMP} - $file couldnot be moved"
		fi
	fi
done

