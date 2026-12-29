#!/bin/bash

SERVICE="cron"
LOG_FILE="logs/recovery.log"
REPORT_FILE="reports/service-report.txt"

mkdir -p logs reports

DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "==================================="

if systemctl is-active --quiet "$SERVICE"; then

    STATUS="RUNNING"
    ACTION="No action required"

    echo "[$DATE] $SERVICE is running"

else

    STATUS="DOWN"
    echo "[$DATE] ALERT: $SERVICE is down"

    echo "Attempting to restart $SERVICE..."

    if sudo systemctl restart "$SERVICE"; then

        sleep 2

        if systemctl is-active --quiet "$SERVICE"; then
            STATUS="RECOVERED"
            ACTION="Service restarted successfully"
            echo "[$DATE] SUCCESS: $SERVICE recovered"
        else
            STATUS="FAILED"
            ACTION="Restart command completed but service is still down"
            echo "[$DATE] ERROR: Recovery failed"
        fi

    else
        STATUS="FAILED"
        ACTION="Unable to restart service"
        echo "[$DATE] ERROR: Restart command failed"
    fi

fi

{
    echo "Service Monitoring Report"
    echo "Date: $DATE"
    echo "Service: $SERVICE"
    echo "Status: $STATUS"
    echo "Action: $ACTION"
} > "$REPORT_FILE"

echo "[$DATE] Status: $STATUS | Action: $ACTION" >> "$LOG_FILE"

echo "Report: $REPORT_FILE"
echo "=================================="
