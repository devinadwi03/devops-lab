#!/bin/bash

# =======================================
# System Check Script
# Purpose: Basic Linux server monitoring
# =======================================

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

# Hostname
echo "Hostname: $(hostname)"

# Current uptime
echo "Uptime: $(uptime -p)"

# CPU information
echo "CPU Core(s): $(nproc)"

echo ""
echo "=================================="
echo "       MEMORY USAGE CHECK"
echo "=================================="

MEM_USAGE=$(free -m | awk '/^Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: ${MEM_USAGE}%"

if [ "$MEM_USAGE" -ge 80 ]; then
    echo "WARNING: Memory usage is high!"
else
    echo "Memory usage is normal"
fi


echo ""
echo "=================================="
echo "        DISK INFORMATION"
echo "=================================="

df -h /

DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is high!"
else
    echo "Disk usage is normal"
fi

echo ""
echo "=================================="
echo "       NETWORK INFORMATION"
echo "=================================="

ip -br addr

echo "=================================="
echo "       SSH SERVICE STATUS"
echo "=================================="

if systemctl is-active --quiet ssh; then
    echo "SSH Status: ACTIVE"
else
    echo "SSH Status: INACTIVE"
fi

echo ""
echo "System check date: $(date)"
echo "User checked: $(whoami)"

echo ""
echo "System check completed."
