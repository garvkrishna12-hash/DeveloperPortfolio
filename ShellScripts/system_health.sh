#!/bin/bash
# Script 1: Automated System Health Report
# Author: Developer Portfolio (Q2 - CO2)

echo "=========================================="
echo "       SYSTEM HEALTH CHECK REPORT         "
echo "=========================================="
echo "Date & Time : $(date)"
echo "Active User : $(whoami)"
echo "Hostname    : $(hostname)"
echo "------------------------------------------"
echo "System Uptime & Load:"
uptime
echo "------------------------------------------"
echo "Disk Storage Summary (Root):"
df -h / | awk 'NR==2 {print "Total: " $2 " | Used: " $3 " | Available: " $4 " (" $5 " full)"}'
echo "=========================================="
echo "Health check completed successfully!"
