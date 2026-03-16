#!/bin/bash

SERVICE_LIST="servicelist.txt"
LOG_FILE="/var/log/service_check.log"

if [[ ! -f "$SERVICE_LIST" ]]; then
	echo " $(date '+%Y.%m.%d-%H.%M.%S') - $SERVICE_LIST FILE NOT PRESENT -- EXITING --"
	exit 1
fi

while IFS= read -r service;do
	[[ -z "$service" ]] && continue
	if ! systemctl is-active --quiet "$service"; then
		echo "$(date '+%Y.%m.%d-%H.%M.%S') - $service is not active..restarting.." >> "$LOG_FILE"
		systemctl  restart "$service"
		if systemctl is-active --quiet  "$service";then
			echo "$(date '+%Y.%m.%d-%H.%M.%S') - $service is active" >> "$LOG_FILE"
		else
			echo "$(date '+%Y.%m.%d-%H.%M.%S') - $service restart failed" >> "$LOG_FILE"
		fi
	fi
done < "$SERVICE_LIST"
