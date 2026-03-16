#!/bin/bash

SERVICE_LIST="service_list.txt"
LOG_FILE="/var/log/service_monitor.log"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')

if [[ ! -f  "$SERVICE_LIST" ]]; then
	echo "$SERVICE_LIST FILE NOT FOUND ....EXITING.."
	exit 1
fi


while IFS=  read -r service; do
	[[ -z "$service" ]] && continue
	if ! systemctl is-active --quiet "$service" ; then
		echo "$TIME_STAMP - $server is not running...restarting.. " >> "$LOG_FILE"
		systemctl restart "$service"
		if systemctl is-active --quiet "$service"; then
			echo "$TIME_STAMP - $service is successfull restarted" >> "$LOG_FILE"
		else
			echo "$TIME_STAMP - $service restart unsuccessful" >> "$LOG_FILE"
		fi
	fi
done < "$SERVICE_LIST"
