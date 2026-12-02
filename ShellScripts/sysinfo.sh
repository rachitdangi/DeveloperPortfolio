#!/bin/bash

# Author: Rachit Dangi
# Purpose: System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Rachit Dangi"
echo "Roll Number: 2601730180"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION:"
echo "CPU Model: $(lscpu | grep 'Model name' | head -1 | cut -d ':' -f 2)"
echo "CPU Cores: $(lscpu | awk -F: '/Core\(s\) per socket/ {gsub(/ /,"",$2); print $2}')"

echo "------------------------------------------"
echo "MEMORY INFORMATION:"
free -h | awk '/Mem:/ {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo "------------------------------------------"
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps aux --sort=-%cpu | head -4

echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
