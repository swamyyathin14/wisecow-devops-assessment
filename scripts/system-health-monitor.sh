#!/bin/bash

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}')
MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
DISK=$(df -P / | awk 'END {gsub("%","",$5); print $5}')
PROCESSES=$(ps -e --no-headers | wc -l)

echo "===== SYSTEM HEALTH REPORT ====="
echo "CPU Usage: ${CPU}%"
echo "Memory Usage: ${MEM}%"
echo "Disk Usage: ${DISK}%"
echo "Running Processes: ${PROCESSES}"

[ "$MEM" -gt 80 ] && echo "ALERT: High Memory Usage"
[ "$DISK" -gt 80 ] && echo "ALERT: High Disk Usage"
