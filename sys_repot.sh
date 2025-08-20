#!/usr/bin/env bash

echo "===== System Report ====="
echo "Computer : $(scutil --get ComputerName).local"
echo "Login USER: $USER"
echo "Uptime    : $(uptime)"
echo "Memory    : $(vm_stat | awk '/Pages free/ {print $3}') pages free"
echo "Disk Usage: $(df -h / | awk 'NR==2 {print $5 " used (" $3 "/" $2 ")"}')"
IP=$(ipconfig getifaddr en0 2>/dev/null || echo "Not connected")
echo "IPv4 Addr : $IP"
echo
echo "Top 5 CPU-consuming processes:"
ps -Ao pid,comm,%cpu --sort=-%cpu | head -n 6
