#!/bin/bash

SERVICE_LIST="servicelist.txt"
LOG_FILE="/var/log/service_check.log"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')


while IFS= read -r service; do
	[[ -z "$service" ]] && continue
	if ! systemctl is-active --quiet "$service" ; then
		echo "$TIME_STAMP - $service IS NOT ACTIVE...RESTARTING...." >> "$LOG_FILE"
		systemctl restart "$service"
		if [[ $? -eq 0 ]]; then
			echo "$TIME_STAMP - $service RESTARTED SYCCESSFULLY" >> "$LOG_FILE"
		else
			echo "$TIME_STAMP - $service restart failure" >> "$LOG_FILE"
		fi
	fi
done < "$SERVICE_LIST"



