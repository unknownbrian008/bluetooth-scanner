#!/bin/bash

mkdir -p logs
LOGFILE="logs/scan_$(date +%Y-%m-%d_%H-%M-%S).log"

echo "[+] Starting 10-second Bluetooth scan..."
echo "[+] Logging to $LOGFILE"
echo "" | tee -a "$LOGFILE"

bluetoothctl --timeout 10 scan on | grep "Device" | sort -u | tee -a "$LOGFILE"

echo "" | tee -a "$LOGFILE"
echo "[+] Done." | tee -a "$LOGFILE"

