
### Continuous scanning

#!/bin/bash
echo "[+] Continuous Bluetooth scan (Ctrl+C to stop)"
echo

while true; do
    timestamp=$(date +"%H:%M:%S")
    echo "--- Scan @ $timestamp ---"
    bluetoothctl --timeout 5 scan on | grep "Device" | sort -u
    echo
done
