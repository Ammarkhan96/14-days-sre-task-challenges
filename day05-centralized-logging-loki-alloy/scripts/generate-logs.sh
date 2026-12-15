#!/bin/bash

LOG_FILE="./logs/app.log"

mkdir -p logs
touch "$LOG_FILE"

echo "Starting SRE Day 05 log generator..."

while true
do
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    RANDOM_NUMBER=$((RANDOM % 4))

    case "$RANDOM_NUMBER" in
        0)
            echo "$TIMESTAMP INFO Application started successfully" >> "$LOG_FILE"
            ;;
        1)
            echo "$TIMESTAMP INFO Health check passed" >> "$LOG_FILE"
            ;;
        2)
            echo "$TIMESTAMP WARNING High response time detected" >> "$LOG_FILE"
            ;;
        3)
            echo "$TIMESTAMP ERROR Database connection failed" >> "$LOG_FILE"
            ;;
    esac

    sleep 3
done
