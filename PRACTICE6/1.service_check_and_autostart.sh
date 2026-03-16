#!/bin/bash

SERVICE=(nginx mysql docker)
LOG_FILE="/var/log/service_status_check.log"
TIMESTAMP=$(date '+%Y.%m.%d-%H.%M.%S')

for file in "${SERVICE[@]}"; do 
	if ! systemctl is-active --quiet "$file"; then
		echo "($TIMESTAMP)- $file IS NOT ACTIVE ....RESTARTING..." >> "$LOG_FILE"
		systemctl restart "$file"
		if systemctl is-active --quiet "$file"; then
			echo "($TIMESTAMP) - $file SUCCESSFULLY RESTARTED" >> "$LOG_FILE"
		else
			echo "($TIMESTAMP) - $file SERVICE RESTART FAILURE" >> "$LOG_FILE"
		fi
	fi
done
