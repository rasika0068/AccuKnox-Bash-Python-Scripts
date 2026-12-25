
#!/bin/bash

# System Health Monitoring Script
# AccuKnox DevOps Trainee Assessment

# Thresholds (in percentage)
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

# Log file
LOG_FILE="$(dirname "$0")/../logs/system_health.log"

# Create log directory if missing
mkdir -p "$(dirname "$LOG_FILE")"

# Function to write logs
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

# CPU usage calculation
read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
IDLE1=$((idle + iowait))
TOTAL1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
IDLE2=$((idle + iowait))
TOTAL2=$((user + nice + system + idle + iowait + irq + softirq + steal))

TOTAL_DIFF=$((TOTAL2 - TOTAL1))
IDLE_DIFF=$((IDLE2 - IDLE1))

if [ "$TOTAL_DIFF" -gt 0 ]; then
    CPU_USAGE=$(( (100 * (TOTAL_DIFF - IDLE_DIFF)) / TOTAL_DIFF ))
else
    CPU_USAGE=0
fi

# Memory usage calculation
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

# Disk usage calculation
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Running process count
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

# Display system report
log_message "========== SYSTEM HEALTH REPORT =========="
log_message "CPU Usage: ${CPU_USAGE}%"
log_message "Memory Usage: ${MEMORY_USAGE}%"
log_message "Disk Usage: ${DISK_USAGE}%"
log_message "Running Processes: ${PROCESS_COUNT}"

# Check thresholds
if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    log_message "ALERT: CPU usage is above ${CPU_THRESHOLD}%"
fi

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    log_message "ALERT: Memory usage is above ${MEMORY_THRESHOLD}%"
fi

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    log_message "ALERT: Disk usage is above ${DISK_THRESHOLD}%"
fi

log_message "========== MONITORING COMPLETED =========="

