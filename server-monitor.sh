#!/usr/bin/env

echo "===== SERVER MONITORING ====="

echo "Hostname: $(hostname)"

echo "Server Uptime:"
uptime -p

echo "-----------------------------"

echo "Disk Usage:"
df -h /

echo "-----------------------------"

echo "Memory Usage:"
free -h

echo "-----------------------------"

echo "CPU Load:"
uptime

echo "-----------------------------"

echo "Monitoring completed!"
