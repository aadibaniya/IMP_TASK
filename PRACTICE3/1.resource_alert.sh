#!/bin/bash

LOG_FILE="/temp/sys_alert.log"
TIME_STAMP="$(date '+%Y.%.m.%d-%H.%M.%S')"


CPU_USAGE="$(top -bn1 | grep "Cpu(s)" |awk -F"," '{print(100 - $4}' | awk '{print $1}')" 
#CPU_USAGE="$(top -bn1 | grep "Cpu(s)" |awk -F"," '{print int(100 - $4)}')"
MEMORY_FREE="$(free | grep "Mem:" | awk '{printf("%.0f", $4/$2 * 100}')"
#MEMORY_FREE="$(free | awk '/Mem:/ { printf("%.0f", $4/$2 * 100}')"
#MEMORY_FREE="$(free | awk '/Mem:/ {print int($4/$2 *100)}')"

DISK_USAGE="$(df / |awk 'NR==2 {gsub("%","","$5"); print $5}')"
#DISK_USAGE="$(df / |awk 'NR==2 {print $5}' | sed 's/%//')"

if [[ "$CPU_USAGE" -gt 80 ]]; then 
	echo "$TIME_STAMP - HOGH CPU USAGE: $CPU_USAGE" >> "$LOG_FILE"
fi 

if [[ "$MEMORY_FREE" -lt 20 ]]; then
	echo "$TIME_STAMP - LOW MEMORY: $MEMORY_FREE" >> "$LOG_FILE"
fi

if [[ "$DISK_USAGE" -gt 80 ]]; than
	echo "$TIME_STAMP - HIGH DISK USAGE: $DISK_USAGE" >> "$LOG_FILE"
fi

