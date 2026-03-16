#!/bin/bash


LOG_FILE="/var/log/system_resource_alert.log"

CPU_USAGE="$(top -bn1 | awk '/Cpu\(s\)/ {print int(100 -$8)}')"
#CPU_USAGE="$(top -bn1 |awk -F"," '/Cpu\(s\)/ { print(100 - $4)}')"
#CPU_USAGE ="$(top -bn1 | awk '/Cpu\(s\)/ {print $4}' | cut -d"" -f1)"
FREE_MEMORY="$(free | awk '/Mem:/ {printf "%.0f", $4/$2 * 100}')"
DISK_USAGE="$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')"

if [[ "$CPU_USAGE" -gt 70 ]] ;then
	echo "$(date '+%Y.%m.%h-%H.%M.%S') -HIGH CPU USAGE: $CPU_USAGE" >> "$LOG_FILE"
fi
if [[ "$FREE_MEMORY" -lt 20 ]] ;then
	echo "$(date '+%Y.%m.%h-%H.%M.%S') - LOW MEMORY : $FREE_MEMORY" >> "$LOG_FILE"
fi
if [[ "$DISK_USAGE" -gt 80 ]]; then
	echo "$(date '+%Y.%m.%h-%H.%M.%S') - HIGH DISK USAGE: $DISK_USAGE" >> "$LOG_FILE"
fi

