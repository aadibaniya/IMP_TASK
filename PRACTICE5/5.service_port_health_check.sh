#!/bin/bash

SERVER_LIST="serverlist.txt"
PORTS=( 80 443 )
LOG_FILE="/var/log/service_health.log"

if [[ ! -f "$SERVER_LIST" ]]; then
	echo "$(date '+%Y.%m.%d-%H.%M.%S')- $SERVICE_LIST MISSING ...EXITING .." >> "$LOG_FILE"
	exit 1
fi

while IFS= read -r server; do
	[[ -z "$server" ]] &&  continue
	if ! ping -c 2 -W 2 "$server" &>/dev/null; then
		echo "$(date '+%Y.%m.%d-%H.%M.%S') - $server not reachable" >> "$LOG_FILE"
	else
		for port in "${PORTS[@]}"; do
			if ! nc -z -w 2 "$server" "$port" &>/dev/null; then
				echo "$(date '+%Y.%m.%d-%H.%M.%S') - $server port $port closed" >> "$LOG_FILE"
			else
				echo "$(date '+%Y.%m.%d-%H.%M.%S') - $server is reachable and port $port is open" >> "$LOG_FILE"
			fi
		done
	fi
done <  "$SERVER_LIST"

