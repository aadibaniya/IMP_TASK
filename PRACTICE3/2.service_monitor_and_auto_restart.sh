#!/bin/bash

SERVICES=(nginx docker mysql)
LOG_FILE="/var/log/service_monitor.log"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"

for service in "${SERVICES[@]}"; do 
	[[ -z "$service" ]] && continue
	if ! systemcti is-active --quiet "$service"; then
		echo "$TIME_STAMP-$service is not running...restarting ..." >> "$LOG_FILE"
		systemclt restart "$service"
		if systemctl is-active --quiet "$service"; then
			echo "$TIME_STAMP-$service is running" >> "$LOG_FILE"
		else
			echo "$service restart failure ...check log file" >> "$LOG_FILE"
		fi
	fi
done

