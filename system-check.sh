#!/bin/bash

echo "=== System Health Check ==="
echo "Date: $(date)"
echo ""

echo "Disk Usage:"
df -h | awk 'NR==1 || /^\/dev\/sd/'
echo ""

echo "Memory Usage:"
free -h
echo ""

echo "CPU Load Average:"
uptime | awk -F'load average:' '{print $2}'