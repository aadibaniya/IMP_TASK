#!/bin/bash

# ===============================
# Centralized Log Error Scanner
# ===============================
# Description:
# - Scan /var/log for ERROR or FATAL messages
# - Move logs containing errors to /var/log/error-logs/ with a timestamp
# - Log script activity
# ==============================
#

#!/bin/bash

# Source and destination directories
SOURCE_DIR="/var/log"
DEST_DIR="$SOURCE_DIR/error_logs"
LOG_FILE="$DEST_DIR/error.log"

# Create destination directory and log file if missing
mkdir -p "$DEST_DIR"
[ ! -f "$LOG_FILE" ] && echo "System Error Log" > "$LOG_FILE"

# Loop through every file in the source directory
for file in "$SOURCE_DIR"/*; do
	[[ -z "$file" ]] && continue
    [[ ! -f "$file" ]] && continue  # skip non-regular files

    # Check if file contains ERROR or FATAL
    if grep -q -i -E "ERROR|FATAL" "$file"; then
        TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
        base_name="$(basename "$file")"
        new_name="$DEST_DIR/${base_name}_$TIME_STAMP"

        # Move the file and log result
        if mv "$file" "$new_name"; then
            echo "$TIME_STAMP - $file moved to $new_name" >> "$LOG_FILE"
        else
            echo "$TIME_STAMP - $file could not be moved" >> "$LOG_FILE"
        fi
    fi
done


#OR
##!/bin/bash

# Source and destination directories
#SOURCE_DIR="/var/log"
#DEST_DIR="$SOURCE_DIR/error_logs"
#LOG_FILE="$DEST_DIR/error.log"

# Create destination directory and log file if missing
#mkdir -p "$DEST_DIR"
#[ ! -f "$LOG_FILE" ] && echo "System Error Log" > "$LOG_FILE"

# Use grep to find all files containing ERROR or FATAL, then process each file
#grep -l -i -E "ERROR|FATAL" "$SOURCE_DIR"/* 2>/dev/null | while read -r file; do
   # [[ ! -f "$file" ]] && continue  # skip directories / non-regular files

    #TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
    #base_name="$(basename "$file")"
    #new_name="$DEST_DIR/${base_name}_$TIME_STAMP"

    # Move the file and log result
   # if mv "$file" "$new_name"; then
    #    echo "$TIME_STAMP - $file moved to $new_name" >> "$LOG_FILE"
   # else
  #      echo "$TIME_STAMP - $file could not be moved" >> "$LOG_FILE"
 #   fi
#done


	
