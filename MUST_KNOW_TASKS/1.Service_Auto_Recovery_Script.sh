#!/bin/bash
##############################################################################
# TASK:Production Service Auto-Recovery Script
#
# Description
# Supervise reported downtime due to stopped service.
# This script checks if critical services are running.
# If stopped, restart again and log the event.

# Services:
- nginx
- docker
- mysql
#
# Logs:
# /var/log/service_monitor.log
# 
# Cron compatible :YES
###############################################################################

LOG_FILE="/var/log/service_monitor.log"
SERVICES=("nginx" "docker" "mysql")

for SERVICE in "${SERVICES[@]}"
do
	if ! systemctl is-active --quiet "$SERVICE"; then
		echo " $(date)- $SERVICE is down.....attempting restart"  >> "$LOG_FILE"
	
	
		systemctl restart "$SERVICE"
		if systemctl is-active  --quiet "$SERVICE"; then
			echo "$(date)- $SERVICE is succussfully restarted" >> "$LOG_FILE"
		else
			echo "$(date) - Failed to restart $SERVICE..check log file"  >> "$LOG_FILE"
		fi
	fi
done


