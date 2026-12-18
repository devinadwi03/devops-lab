#!/bin/bash

# Latihan Variable

HOSTNAME=$(hostname)
CURRENT_USER=$(whoami)
UPTIME=$(uptime -p)

echo "Hostname: $HOSTNAME"
echo "Current user: $CURRENT_USER"
echo "Uptime: $UPTIME"

