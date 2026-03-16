#!/bin/bash

SERVICES=(nginx docker mysql)
LOG_FILE="/var/log/service_monitor.log"
TIMESTAMP="$(date '+%Y.%m.%d-%H.%M.%S')"


for service in "${SERVICES[@]}"; do
	[[ -z "$service" ]] && continue
	if systemctl is-active --quiet "$service"; then
		echo "$TIMESTAMP-$service is active" |tee -a "$LOG_FILE"
	else
		echo "$TIMESTAMP-$service is not active ..restarting.." | tee -a "$LOG_FILE"
		systemctl restart "$service"
		if systemctl is-active --quiet "$service"; then
			echo "$TIMESTAMP-$service restarted" | tee -a "$LOG_FILE"
		else
			echo "$TIMESTAMP- $service restart unsuccessful check logfile" | tee -a  "$LOG_FILE"
		fi
	fi
done


	
#========================
# Bash Arrays & Script Quick Notes – DevOps
#========================

# 1️⃣ Arrays – ( )
# Use parentheses to define arrays
# Quotes around elements only if element contains spaces
# SERVICES=(nginx docker mysql)
# SERVICES=("web server" "db server")  # quotes required for spaces

# Access array element
# echo "${SERVICES[0]}"      # first element (nginx)

# Access all elements individually
# echo "${SERVICES[@]}"      # nginx docker mysql

# Access all elements as single string
# echo "${SERVICES[*]}"      # nginx docker mysql (all together)

# Add element to array
# SERVICES+=(redis)

# Number of elements
# echo "${#SERVICES[@]}"     # 4

# 2️⃣ Quotes " "
# Preserve spaces and avoid word splitting
# echo "$service"           # always quote variables in loops
# for service in "${SERVICES[@]}"; do
#     echo "$service"
# done

# 3️⃣ Curly Braces { }
# Clearly mark variable name
# file="log"
# echo "${file}.txt"        # log.txt
# echo "$file.txt"          # ❌ wrong, Bash looks for variable file.txt

# Arrays always need braces
# echo "${SERVICES[1]}"     # docker
# echo "${SERVICES[@]}"     # all elements

# 4️⃣ @ vs *
# @ → each array element separately (preferred in loops)
# * → all elements combined as one string
# SERVICES=("web server" "db server")
# for s in "${SERVICES[@]}"; do
#     echo "$s"
# done

# for s in "${SERVICES[*]}"; do
#     echo "$s"             # outputs: web server db server (single string)
# done

# 5️⃣ Array Indexing
# echo "${SERVICES[0]}"      # first element
# echo "${SERVICES[1]}"      # second element

# 6️⃣ -z → check if string is empty
# [[ -z "$service" ]] && continue

# 7️⃣ -f → check if file exists
# if [[ -f "/etc/passwd" ]]; then
#     echo "File exists"
# fi

# 8️⃣ $( ) → command substitution
# TIMESTAMP=$(date '+%Y.%m.%d-%H.%M.%S')

# 9️⃣ Looping through array – DevOps style
# SERVICES=(nginx docker mysql)
# LOG_FILE="/var/log/service_monitor.log"
# for service in "${SERVICES[@]}"; do
#     [[ -z "$service" ]] && continue
#     if systemctl is-active --quiet "$service"; then
#         echo "$TIMESTAMP | $service is active" | tee -a "$LOG_FILE"
#     else
#         echo "$TIMESTAMP | $service is not active... restarting" | tee -a "$LOG_FILE"
#         systemctl restart "$service"
#         if systemctl is-active --quiet "$service"; then
#             echo "$TIMESTAMP | $service restarted successfully" | tee -a "$LOG_FILE"
#         else
#             echo "$TIMESTAMP | $service restart failed" | tee -a "$LOG_FILE"
#         fi
#     fi
# done

# 10️⃣ Quick Memory Table
# ( ) → define array or multiple values
# " " → preserve spaces, prevent splitting
# { } → clearly expand variable, required for arrays/concatenation
# [0] → array first element
# [@] → all array elements separately
# [*] → all elements as one string
# -z → string empty check
# -f → file exists check
# $( ) → run command and expand output

# ��� Pro Tips:
# Always use "${ARRAY[@]}" in loops
# Always quote variables
# Arrays make scripts reusable for multiple services/servers
