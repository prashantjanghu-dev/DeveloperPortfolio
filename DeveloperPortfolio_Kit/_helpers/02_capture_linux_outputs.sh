#!/bin/bash
# Run from inside ~/DeveloperPortfolio. Creates Linux/commands_output.txt from YOUR machine.
OUT=Linux/commands_output.txt
: > "$OUT"
echo "=== ls -la ~ ==="          >> "$OUT"; ls -la ~          >> "$OUT"
echo -e "\n=== ps aux | head -10 ===" >> "$OUT"; ps aux | head -10 >> "$OUT"
echo -e "\n=== df -h ==="         >> "$OUT"; df -h             >> "$OUT"
echo -e "\n=== free -h ==="       >> "$OUT"; free -h           >> "$OUT"
echo "Saved to $OUT"
echo
echo "--- Values for system_profile.md ---"
lscpu | grep -E "Model name|^CPU\(s\)"
free -h
lsblk
uname -a
head -3 /etc/os-release
