#!/bin/bash

# Disk Space Monitoring Script

LOG_FILE="logs/disk-monitor.log"
REPORT_FILE="reports/disk-report.txt"

WARNING_THRESHOLD=80
CRITICAL_THRESHOLD=90

DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "===================================="
echo "Linux Disk Space Monitoring"
echo "Date: $DATE"
echo "===================================="

mkdir -p logs reports

# Get disk usage information
df -P -x tmpfs -x devtmpfs | awk 'NR > 1 {
    filesystem=$1
    usage=$5
    mountpoint=$6

    gsub("%", "", usage)

    if (usage >= 90) {
        status="CRITICAL"
    } else if (usage >= 80) {
        status="WARNING"
    } else {
        status="HEALTHY"
    }

    printf "%s %s %s %s\n", filesystem, usage, mountpoint, status
}' > /tmp/disk-monitor-data.txt

{
    echo "Linux Disk Monitoring Report"
    echo "Date: $DATE"
    echo "------------------------------------"
    printf "%-25s %-10s %-15s %-10s\n" "FILESYSTEM" "USAGE" "MOUNTPOINT" "STATUS"

    while read -r filesystem usage mountpoint status; do

        printf "%-25s %-10s %-15s %-10s\n" \
            "$filesystem" "${usage}%" "$mountpoint" "$status"

        if [ "$status" = "CRITICAL" ]; then
            echo "[$DATE] CRITICAL: $mountpoint disk usage is ${usage}%" >> "$LOG_FILE"
        elif [ "$status" = "WARNING" ]; then
            echo "[$DATE] WARNING: $mountpoint disk usage is ${usage}%" >> "$LOG_FILE"
        else
            echo "[$DATE] HEALTHY: $mountpoint disk usage is ${usage}%" >> "$LOG_FILE"
        fi

    done < /tmp/disk-monitor-data.txt

} | tee "$REPORT_FILE"

rm -f /tmp/disk-monitor-data.txt

echo "------------------------------------"
echo "Monitoring completed."
echo "Report saved: $REPORT_FILE"
echo "Log saved: $LOG_FILE"
