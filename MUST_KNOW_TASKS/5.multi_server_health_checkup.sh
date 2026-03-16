#!/bin/bash

############################################################
# TASK: Multi-Server Health Check & Port Monitoring
#
# DESCRIPTION:
# Read server IPs from file (servers.txt)
# - Ping servers
# - Check ports 80 & 443
# - Log unreachable servers
############################################################

#!/bin/bash

SERVER_LIST="serverfile.txt"
TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"
LOG_FILE="/var/log/server_port.log"

while IFS= read -r server; do
        [[ -z "$server" ]] && continue

        if ! ping -c 1 -W 2 "$server" &>/dev/null; then
                echo "${TIME_STAMP} - $server not reachable" >> "$LOG_FILE"
        else
                for port in 80 443; do
                        if ! nc -z -w 2 "$server" "$port" &>/dev/null; then
                                echo "${TIME_STAMP} - $server port $port is CLOSED" >> "$LOG_FILE"
                        else
                                echo "${TIME_STAMP} - $server port $port is OPEN" >> "$LOG_FILE"
                        fi
                done
      	fi
done < "$SERVER_LIST"

#OR

# !/bin/bash

# SERVER_LIST array containing services/servers to check
# SERVER_LIST=(nginx mysql)
#
# TIME_STAMP stores current date and time for logs
# TIME_STAMP="$(date '+%Y.%m.%d-%H.%M.%S')"
#
# LOG_FILE is the path where log entries will be stored
# LOG_FILE="/var/log/server_port.log"
#
# Check if SERVER_LIST is empty
# if [[ ${#SERVER_LIST[@]} -eq 0 ]]; then
#         echo "NO SERVER PRESENT..EXITING...." >> "$LOG_FILE"
#         exit 1
# fi
#
# Loop through each server in the SERVER_LIST array
# for server in "${SERVER_LIST[@]}"; do
#         # Ping the server, check if reachable
#         if ! ping -c 1 -W 2 "$server" &>/dev/null; then
#                 # Log if server is not reachable
#                 echo "${TIME_STAMP} - $server not reachable" >> "$LOG_FILE"
#         else
#                 # Loop through ports 80 (HTTP) and 443 (HTTPS)
#                 for port in 80 443; do
#                         # Use nc to check if the port is open
#                         if ! nc -z -w 2 "$server" "$port" &>/dev/null; then
#                                 # Log if port is closed
#                                 echo "${TIME_STAMP} - $server port $port is closed" >> "$LOG_FILE"
#                         else
#                                 # Log if port is open
#                                 echo "${TIME_STAMP} - $server port $port is open" >> "$LOG_FILE"
#                         fi
#                 done
#         fi
# done
		       
 
	
