#!/bin/bash
# Author: Sakshi Saraswat

echo "================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: Sakshi Saraswat"
echo "Roll Number: YOUR_ROLL_NUMBER"
echo "Date: $(date)"
echo "================================"

echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo "CPU Cores:"
lscpu | grep "^Core(s) per socket"

echo "Memory Information:"
free -h | awk 'NR==2 {print "Total Memory: "$2 "\nUsed Memory: "$3}'

echo "Top 3 CPU Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo "================================"
echo "Report generated successfully."
