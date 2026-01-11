
### macOS scan
`
#!/bin/bash

echo "[+] Scanning for Bluetooth devices (macOS)..."

if command -v blueutil >/dev/null 2>&1; then
    echo "[+] Using blueutil"
    blueutil --inquiry
else
    echo "[+] Using system_profiler"
    system_profiler SPBluetoothDataType | grep -A5 "Devices" | sed 's/^ *//'
fi
