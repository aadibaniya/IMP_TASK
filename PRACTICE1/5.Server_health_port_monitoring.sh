#!/bin/bash

SERVER_LIST="serverfile.txt"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"
LOG_FILE="/var/log/server_port.log"


while IFS= read -r server  ;do 
	[[ -z "$server" ]] && continue
	if ! ping -c 1  -W 2 "$server" &>/dev/null; then
		echo "${TIME_STAMP} - $server not reachable" >> "$LOG_FILE"
	else
		for port in 80 433; do
			if ! nc -z  -w 2 "$server" "$port" &>/dev/null; then 
				echo "${TIME_STAMP} - ${server}'s  $port is closed" >> "$LOG_FILE"
			else
				echo "${TIME_STAMP} - $server port  $port is open" >> "$LOG_FILE"
			fi
		done
	fi
done < "$SERVER_LIST"
