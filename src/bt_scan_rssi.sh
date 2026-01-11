
### RSSI mode

#!/bin/bash

echo "[+] Starting Bluetooth RSSI scan..."
bluetoothctl --timeout 10 scan on > scan_output.txt

cat scan_output.txt | grep "Device" | awk '{print $2}' | sort -u | while read mac; do
    name=$(bluetoothctl info "$mac" | grep "Name" | cut -d ' ' -f2-)
    rssi=$(bluetoothctl info "$mac" | grep "RSSI" | awk '{print $2}')
    echo "Device: $name ($mac) | RSSI: ${rssi:-Unknown}"
done

rm scan_output.txt
