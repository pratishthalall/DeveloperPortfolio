#!/bin/bash

# Author: Pratishtha Lall
# System Information Report

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo "Name: Pratishtha Lall"
echo "Roll Number: 2601410012"
echo "Date: $(date)"

echo "================================"
echo " "
echo "----- CPU INFORMATION -----"

echo "CPU Model:"
lscpu | grep "Model name"

echo "CPU Cores:"
lscpu | grep "^Core(s) per socket"
echo " "
echo "----- RAM INFORMATION -----"

free -h | awk 'NR==2 {print "Total RAM: " $2}'
free -h | awk 'NR==2 {print "Used RAM: " $3}'
echo " "
echo "----- TOP 3 CPU PROCESSES -----"

ps aux --sort=-%cpu | head -4
echo " "
echo "================================"
echo "Report generated successfully."
echo "================================"