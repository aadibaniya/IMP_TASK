#!/bin/bash

LOG_FILE="/var/log/sys_alert.log"
CPU_USAGE="$(top -bn1 | awk -F","  '/Cpu\(s\)/ {print int(100 -$4)}')"
MEMORY_FREE="$(free | awk '/Mem:/ {printf "%.0f", $4/$2 * 100}')"
#MEMORY_FREE="$(free | awk '/Mem:/ {print int( $4/$2 *100 )}')"
DISK_USAGE="$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')"

if [[ "$CPU_USAGE" -gt 70  ]]; then
	echo "$(date '+%Y.%m.%d-%H.%M.%S') - HIGH CPU_USAGE: $CPU_USAGE" >> "$LOG_FILE"
fi

if [[ "$MEMORY_FREE" -lt 20 ]]; then
	echo "$(date '+%Y.%m.%d-%H.%M.%S') - LOW MEMORY: $MEMORY_FREE" >> "$LOG_FILE"
fi

if [[ "$DISK_USAGE" -gt 80 ]] ; then
	echo "$(date '+%Y.%m.%d-%H.%M.%S') - HIGH DISK USAGE: $DISK_USAGE" >> "$LOG_FILE"
fi

