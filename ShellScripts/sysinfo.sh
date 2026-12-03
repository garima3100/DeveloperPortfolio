#!/bin/bash
# Prints a quick system report.
echo "===== System Report ====="
echo "User     : $(whoami)"
echo "Host     : $(hostname)"
echo "Date     : $(date)"
echo "Kernel   : $(uname -r)"
echo "Uptime   : $(uptime -p 2>/dev/null || uptime)"
echo "Disk used: $(df -h / | awk 'NR==2{print $3" of "$2" ("$5")"}')"
echo "Memory   : $(free -h 2>/dev/null | awk '/Mem:/{print $3" of "$2}')"
