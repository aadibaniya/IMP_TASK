#!/bin/bash

SERVER_LIST="servers.txt"
PORTS=(80 443)
LOG_FILE="/var/log/server_port.log"
TIME_STAMP=$(date '+%Y.%m.%d-%H.%M.%S')

while IFS= read -r server ;do 
	[[ -z "$server" ]] && continue
	if ! ping -c 2 -W 2 "$server" &>/dev/null;then

		echo "($TIME_STAMP) - $server not reachable " >> "$LOG_FILE"
	else
		for port in "${PORTS[@]}"; do
			if ! nc  -z -W 2 "$server" "$port" &/dev/null; then
				echo "($TIME_STAMP) - $port is not open" >> "$LOG_FILE"

			else

				echo "($TIME_STAMP) - $server port $port is reachable and open" >> "$LOG_FILE"
			fi
		done
	fi
done

