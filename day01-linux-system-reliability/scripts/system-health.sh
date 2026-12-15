#!/bin/bash

# Day 01 - Linux System Reliability
# SRE System Health Monitor

echo "============================"
echo "    LINUX HEALTH REPORT     "
echo "============================"

echo ""
echo "1. SERVER UPTIME"
uptime -p

echo ""
echo "2. CPU UTILIZATION"

read cpu user nice system idle iowait irq softirq steal rest < /proc/stat
idle1=$((idle + iowait))
total1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

if [ "$total_diff" -gt 0 ]; then
    cpu_usage=$(( (100 * (total_diff - idle_diff)) / total_diff ))
else
    cpu_usage=0
fi

echo "CPU Usage: ${cpu_usage}%"

if [ "$cpu_usage" -ge 80 ]; then
    echo "WARNING: High CPU usage!"
else
    echo "OK: CPU usage is normal."
fi

echo ""
echo "3. MEMORY UTILIZATION"

read total used available < <(
    free -b | awk '/^Mem:/ {print $2, $3, $7}'
)

if [ "$total" -gt 0 ]; then
    memory_usage=$(( (100 * (total - available)) / total ))
else
    memory_usage=0
fi

echo "Total RAM: $((total / 1024 / 1024)) MB"
echo "Used RAM: $((used / 1024 / 1024)) MB"
echo "Available RAM: $((available / 1024 / 1024)) MB"
echo "Memory Usage: ${memory_usage}%"

if [ "$memory_usage" -ge 85 ]; then
    echo "WARNING: High memory usage!"
else
    echo "OK: Memory usage is normal."
fi

echo ""
echo "4. DISK UTILIZATION"

disk_usage=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Root Disk Usage: ${disk_usage}%"

if [ "$disk_usage" -ge 80 ]; then
    echo "WARNING: Disk usage is high!"
else
    echo "OK: Disk usage is normal."
fi

echo ""
echo "5. TOP 5 CPU CONSUMING PROCESSES"

ps aux --sort=-%cpu | head -6

echo ""
echo "6. SYSTEM LOAD AVERAGE"

awk '{print "1 min, 5 min, 15 min: " $1, $2, $3}' /proc/loadavg

echo ""
echo "======================================"
echo "       HEALTH CHECK COMPLETED"
echo "======================================"
