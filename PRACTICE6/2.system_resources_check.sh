#!/bin/bash

LOG_FILE="/var/log/system_alert.log"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')
log(){
	echo "($TIME_STAMP) - $1" | tee -a "$LOG_FILE"
}
CPU_USAGE="$( top -bn1 | awk -F"," '/Cpu\(s\)/ {print (100 - $4)}')"
#CPU_USAGE="$(top -bn1 | awk '/Cpu\(s\)/ {print (100 - $8)}')"

MEMORY_FREE="$(free | awk '/Mem:/ { printf "%.0f", $4/$2 *100}')"
DISK_USAGE="$(df / | awk 'NR==2 { gsub("%","",$5); print $5}')"


if [[ "$CPU_USAGE" -gt 70 ]]; then
	log "HIGH CPU USAGE: $CPU_USAGE"
fi
 if [[ "$MEMORY_FREE" -lt 20 ]];then
	 log "LOW MEMORY:$MEMORY_FREE"
 fi

 if [[ "$DISK_USAGE" -gt 80 ]];then 
	 log "HIGH DISK USAGE:$DISK_USAGE"
 fi

