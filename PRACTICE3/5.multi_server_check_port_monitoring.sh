#!/bin/bash

SERVER_LIST="servers.txt"
LOG_FILE="/var/log/server_check.log"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"

while IFS= read -r server ; do

	[[ -z  "$server" ]] && continue
	if ! ping -c 1 -W 2 "$server" &>/dev/null; then
		echo "$TIME_STAMP - $server NOT REACHABLE" >> "$LOG_FILE"
	else
		for port in 80 443 ; do
			if ! nc -z -w 2 "$server" "$port" &>/dev/null; then
				echo "$TIME_STAMP - $server port  $port  not connected" >> "$LOG_FILE"
			else
				echo "$TIME_STAMP - $server port $port is reachable and open" >> "$LOG_FILE"
			fi
		done
	fi
done < "$SERVER_LIST"

			
