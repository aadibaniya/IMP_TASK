#!/bin/bash

SERVICES=( mysql nginx docker )
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
LOG_FILE="/var/log/system_report.log"

for service in "${SERVICES[@]}"; do
	[[ -z "$service" ]] && continue
	if systemctl is-active --quiet "$service"; then
		echo "$TIME_STAMP - $service is running" >>"$LOG_FILE"
	else
		echo "$TIME_STAMP - $service is down...restarting" >> "$LOG_FILE"
		systemctl restart "$service"
		if systemctl is-active --quiet "$service"; then
			echo "$TIME_STAMP - $service has successfully restarted" >> "$LOG_FILE"
		else
			echo "$TIME_STAMP - $service restart attempt unsuccessfull" >> "$LOG_FILE"
		fi
	fi
done
