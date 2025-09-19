#!/bin/bash

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80
LOG_FILE="/var/log/system_health.log"

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)

MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}' | cut -d. -f1)

DISK_USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//')

echo "System Health Check - $(date)" >> $LOG_FILE

if [ $CPU_USAGE -gt $CPU_THRESHOLD ]; then
  echo "High CPU usage: $CPU_USAGE%" >> $LOG_FILE
fi

if [ $MEM_USAGE -gt $MEM_THRESHOLD ]; then
  echo "High Memory usage: $MEM_USAGE%" >> $LOG_FILE
fi

if [ $DISK_USAGE -gt $DISK_THRESHOLD ]; then
  echo "High Disk usage: $DISK_USAGE%" >> $LOG_FILE
fi

echo "Top 5 processes:" >> $LOG_FILE
ps aux --sort=-%mem | head -n 6 >> $LOG_FILE
echo "------------------------------------" >> $LOG_FILE

