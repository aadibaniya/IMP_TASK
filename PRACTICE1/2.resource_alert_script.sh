#!/bin/bash

LOG_FILE="/var/log/resource_alert.log"
TIMESTAMP="$(date '+%Y.%m.%d-%H.%M.%S')"

CPU_USAGE="$(top -bn1 | grep "Cpu(s)" | awk -F"," '{print int(100-$4)}')"
#CPU_USAGE="$(top -bn1 | grep "Cpu(s)" | awk -F"," '{print $4}'| cut -d" " -f1)"
MEMORY_FREE="$(free | awk '/Mem:/ {printf("%.0f", $4/$2 * 100)}')"
#MEMORY_FREE ="$(free | awk '/Mem:/ {print $4/$2  *100}' | cut -d"." -f1)"
DISK_USAGE="$( df  | awk 'NR == 2 { print $5}' | sed 's/%//')"
#DISK_USAGE="$(df | awk 'NR==2 {gsub("%","",$5); print $5}')"

if [[ "$CPU_USAGE"  -gt 80 ]]; then
	echo "$TIMESTAMP - HIGH CPU USAGE: $CPU_USAGE" >> "$LOG_FILE"
fi
	
	
if  [[ "$MEMORY_FREE" -lt 20 ]];then
       echo "$TIMESTAMP - LOW MEMORY: $MEMORY_FREE" >> "$LOG_FILE"
fi
       
if [[ "$DISK_USAGE" -gt 70 ]];then
	echo "$TIMESTAMP -HIGH DISK USAGE: $DISK_USAGE" >> "$LOG_FILE"
fi



