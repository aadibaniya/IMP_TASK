#!/bin/bash

SERVICES=(nginx mysql docker)
TIME_STAMP="$(date '+%Y.%m.%d - %H.%M.%S')"
LOG_FILE="/var/log/service.log"


for SERVICE in "${SERVICES[@]}"; do
	if ! systemctl is-active --quiet  "$SERVICE"; then
		echo "$TIME_STAMP - $SERVICE IS NOT ACTIVE..RESTARTING.." >> "$LOG_FILE"
		systemctl restart "$SERVICE"
		if systemctl is-active --quiet "$SERVICE"; then

		        echo "$TIME_STAMP - $SERVICE IS ACTIVE" >> "$LOG_FILE"
	       else

			echo "$TIME_STAMP - $SERVICE COULDNOT BE STARTED CHECK LOGGFILE" >> "$LOG_FILE"
		fi
	fi
done




