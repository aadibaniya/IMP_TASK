#!/bin/bash

SOURCE_DIR="/var/log"
DEST_DIR="/var/log/error_logs"
LOG_FILE="/var/log/error.log"
TIMESTAMP="$(date '+%Y.%m.%d-%H.%M.%S')"

# Create destination directory if not exists
mkdir -p "$DEST_DIR"

# Loop through files in source directory
for file in "$SOURCE_DIR"/*; do
    # Check if file contains ERROR or FATAL
    if grep -q -E "ERROR|FATAL" "$file"; then
        base_name="$(basename "$file")"
        new_name="$DEST_DIR/${base_name}_${TIMESTAMP}"
        
        # Move the file
        mv "$file" "$new_name"
        
        # Log the move
        echo "$TIMESTAMP - $file moved to $new_name successfully" >> "$LOG_FILE"
    fi
done


