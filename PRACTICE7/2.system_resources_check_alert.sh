#!/bin/bash

LOG_FILE="/var/log/sys_alert"

CPU_USAGE="$(top -bn1 | awk -F"," '/Cpu\(s\)/ {print int(100 - $4)}')"
MEMORY_FREE="$(free | awk '/Mem:/ {printf"%.0f", $4/$2 *100}')"
DISK_USAGE="$(df / | awk 'NR==2 {gsub("%","",$5); print int($5)}')"

if [[ "$CPU_USAGE" -gt 80 ]]; then 
	echo "HIGH CPU USAGE: $CPU_USAGE" >> "$LOG_FILE"
fi
	
if [[ "$MEMORY_FREE" -lt  20 ]];then
	echo "LOW MEMORY : $MEMORY_FREE" >> "$LOG_FILE"
fi

if [[ "$DISK_USAGE" -gt 80 ]];then
	echo "LOW DISK SPACE: $DISK_USAGE" >> "$LOG_FILE"
fi



