#!/bin/bash

LOG_FILE="/var/log/alert.log"
TIMESTAMP="$(date '+%Y.%m.%d-%H.%M.%S')"


CPU_USAGE="$(top -bn1 | grep "%Cpu(s)" | awk -F"," '{print $5}' | awk '{print int($1)}')"
FREE_MEMORY="$(free  | awk '/Mem:/ {printf("%.0f", $4/$2 * 100}')"
DISK_USAGE="$(df -h | awk 'NR == 2 {print $5}' | sed 's/%//')"
 
if [[ "$CPU_USAGE" -gt 70 ]]; then
	echo "$TIMESTAMP - HIGH CPU USAGE:${CPU_USAGE}" |tee -a "$LOG_FILE"
fi
if [[ "$FREE_MEMORY" -lt 20 ]]; then
	echo "$TIMESTAMP -LOW MEMORY:${FREE_MEMORY}" | tee -a "$LOG_FILE"
fi

if [[ "$DISK_USAGE" -gt 80 ]]; then
	echo "$TIMESTAMP - HIGH DISK USAGE:${DISK_USAGE}" | tee -a "$LOG_FILE"
fi



  ############################################################
# FILE: system_resource_alert_reference.vim
# PURPOSE: Reference & extra knowledge for CPU/Memory/Disk alert script
# NOTES:
# - Use this as a Vim-style study guide.
# - Includes tips, things to be careful about, and alternative commands.
############################################################

# TASK DESCRIPTION:
# Monitor system resources and alert if:
#  - CPU usage > 70%
#  - Memory free < 20%
#  - Disk usage > 80%
# Log events with timestamps in /var/log/alert.log
# Cron-compatible

############################################################
# VARIABLES
# LOG_FILE -> file where alerts are stored
# TIMESTAMP -> current date/time in YYYY.MM.DD-HH.MM.SS format
############################################################

# CPU USAGE
# Original method:
# CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print int(100 - $8)}')
# Be careful:
#  - $8 is idle CPU; different OS or top versions may vary field positions
#  - top output may differ in locales, so test on target system
# Alternatives:
#  - Using mpstat (requires sysstat package):
#    CPU_USAGE=$(mpstat 1 1 | awk '/Average/ {printf("%d",100-$12)}')
#  - Using /proc/stat:
#    CPU_IDLE=$(awk '/^cpu /{print $5}' /proc/stat)
#    CPU_USAGE=$((100 - CPU_IDLE))   # simplified, needs delta calculation

# MEMORY FREE
# Original method:
# FREE_MEMORY=$(free | awk '/Mem:/ {printf("%d",$4/$2*100)}')
# Be careful:
#  - $4 = free memory, $2 = total memory
#  - Use %d to convert float to integer for bash comparison
# Alternatives:
#  - Use "available" memory (more accurate):
#    FREE_MEMORY=$(free | awk '/Mem:/ {printf("%d",$7/$2*100)}')
#  - Using vmstat:
#    FREE_MEMORY=$(vmstat -s | awk '/free memory/ {printf("%d", $1/16000*100)}')  # adjust total

# DISK USAGE
# Original method:
# DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
# Be careful:
#  - NR==2 assumes df output is standard; root partition may differ
#  - sed removes % symbol for integer comparison
# Alternatives:
#  - Using df with -P for portability:
#    DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')
#  - Using stat (more complex, less common):
#    df output is simpler and preferred

############################################################
# LOGGING ALERTS
# Be careful:
#  - echo adds newline automatically, printf does not
#  - Use | tee -a "$LOG_FILE" to append and also print to console
#  - Always include timestamp
############################################################

# EXAMPLES:
# Using printf:
# printf "%s - HIGH CPU USAGE: %d%%\n" "$TIMESTAMP" "$CPU_USAGE" | tee -a "$LOG_FILE"
# Using echo:
# echo "$TIMESTAMP - HIGH CPU USAGE: $CPU_USAGE%" | tee -a "$LOG_FILE"

############################################################
# CRON SETUP
# - Use absolute paths for scripts and commands when running in cron
# - Example cron (every 5 min):
#   */5 * * * * /usr/local/bin/system_resource_alert.sh
# - Logs go to /var/log/alert.log
############################################################

# GENERAL TIPS:
# 1. Always test script manually before cron
# 2. Use integers for bash comparisons; convert floats with printf("%d",...)
# 3. Keep logs readable; use \n with printf if needed
# 4. Alternative commands give flexibility:
#    - top, mpstat, /proc/stat for CPU
#    - free, vmstat for memory
#    - df, stat for disk
# 5. Consider email/Slack integration for production alerts
############################################################
# END OF FILE
############################################################     



