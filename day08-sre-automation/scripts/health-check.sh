
#!/bin/bash

# SRE Automation - Server Health Check

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG_FILE="$BASE_DIR/logs/health-check.log"

APP_URL="http://localhost:8088/health"

DISK_THRESHOLD=80
MEMORY_THRESHOLD=85

FAILURES=0

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "========== HEALTH CHECK STARTED =========="

# 1. Application Health Check

if curl -fsS --max-time 5 "$APP_URL" > /dev/null; then
    log "PASS: Application is healthy"
else
    log "FAIL: Application is DOWN"
    ((FAILURES++))
fi

# 2. Disk Usage Check

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

if [ "$DISK_USAGE" -lt "$DISK_THRESHOLD" ]; then
    log "PASS: Disk usage is ${DISK_USAGE}%"
else
    log "FAIL: Disk usage is HIGH (${DISK_USAGE}%)"
    ((FAILURES++))
fi

# 3. Memory Usage Check

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

if [ "$MEMORY_USAGE" -lt "$MEMORY_THRESHOLD" ]; then
    log "PASS: Memory usage is ${MEMORY_USAGE}%"
else
    log "FAIL: Memory usage is HIGH (${MEMORY_USAGE}%)"
    ((FAILURES++))
fi

# 4. Final Status

if [ "$FAILURES" -eq 0 ]; then
    log "RESULT: ALL CHECKS PASSED"
else
    log "RESULT: $FAILURES CHECK(S) FAILED"
fi

log "========== HEALTH CHECK COMPLETED =========="

exit "$FAILURES"

