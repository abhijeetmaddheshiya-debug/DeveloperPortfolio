#!/bin/bash
# Author: Abhijeet Maddheshiya
# Roll No: 2601201038
# Description: Prints a formatted system information report (CPU, memory, top CPU processes).

set -u

NAME="Abhijeet Maddheshiya"
ROLL_NO="2601201038"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"

echo "=================================================================="
echo "System Report | Name: $NAME | Roll No: $ROLL_NO | Date: $CURRENT_DATE"
echo "=================================================================="

# CPU model and core count from lscpu (with /proc/cpuinfo fallback)
if command -v lscpu >/dev/null 2>&1; then
    CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
    CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
elif [ -r /proc/cpuinfo ]; then
    CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
    CPU_CORES="$(grep -c '^processor' /proc/cpuinfo)"
else
    echo "Error: Neither lscpu nor /proc/cpuinfo is available on this system." >&2
    exit 1
fi

echo ""
echo "--- CPU Information ---"
echo "CPU Model : ${CPU_MODEL:-Unknown}"
echo "CPU Cores : ${CPU_CORES:-Unknown}"

# Total and used memory using free -h and awk
if ! command -v free >/dev/null 2>&1; then
    echo "Error: 'free' command not found. Run this script in a Linux environment." >&2
    exit 1
fi

MEM_INFO="$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s | Available: %s", $2, $3, $7}')"
echo ""
echo "--- Memory Usage ---"
echo "$MEM_INFO"

# Top 3 processes by CPU usage using ps, sort, and head
echo ""
echo "--- Top 3 Processes by CPU Usage ---"
printf "%-8s %-12s %-6s %-6s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
ps aux | tail -n +2 | sort -k3 -rn | head -n 3 | awk '{printf "%-8s %-12s %-6s %-6s %s\n", $2, $1, $3, $4, $11}'

echo ""
echo "=================================================================="
echo "Report generated successfully."
echo "=================================================================="
