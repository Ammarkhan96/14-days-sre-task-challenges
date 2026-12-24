#!/bin/bash

LOG_FILE="logs/application.log"
REPORT_DIR="reports"

mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/log-report.txt"

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: Log file not found!"
    exit 1
fi

ERROR_COUNT=$(grep -ci "ERROR" "$LOG_FILE")
WARNING_COUNT=$(grep -ci "WARNING" "$LOG_FILE")
INFO_COUNT=$(grep -ci "INFO" "$LOG_FILE")

{
    echo "=================================="
    echo "       SRE LOG MONITOR REPORT"
    echo "=================================="
    echo "Date: $(date)"
    echo ""
    echo "Total Errors: $ERROR_COUNT"
    echo "Total Warnings: $WARNING_COUNT"
    echo "Total Info: $INFO_COUNT"
    echo ""
    echo "Error Details:"
    grep -i "ERROR" "$LOG_FILE" || true
    echo ""
    echo "Warning Details:"
    grep -i "WARNING" "$LOG_FILE" || true
    echo "=================================="
} > "$REPORT_FILE"

echo "Log monitoring completed!"
echo "Errors: $ERROR_COUNT"
echo "Warnings: $WARNING_COUNT"
echo "Info: $INFO_COUNT"
echo "Report saved at: $REPORT_FILE"
