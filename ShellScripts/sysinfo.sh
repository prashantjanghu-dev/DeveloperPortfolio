#!/bin/bash
# Author: Prashant Janghu (Roll No: 2601420024)
# Description: Prints a formatted system information report

echo "=================================================="
echo " Prashant Janghu | Roll No: 2601420024 | $(date)"
echo "=================================================="
echo
echo "--- CPU ---"
lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print "Model: " $2; exit}'
echo "Cores: $(nproc)"
echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "   Used: " $3}'
echo
echo "--- Top 3 Processes by CPU ---"
ps aux | sort -nrk 3,3 | head -3 | awk '{printf "%-10s CPU: %s%%  MEM: %s%%  CMD: %s\n", $1, $3, $4, $11}'
echo
echo "Report generated successfully."
