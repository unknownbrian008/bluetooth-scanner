
### Windows scan

Write-Host "Scanning for Bluetooth devices..."

$devices = Get-PnpDevice | Where-Object {
    $_.FriendlyName -like "*Bluetooth*" -or $_.Class -eq "Bluetooth"
}

foreach ($d in $devices) {
    Write-Host "Device: $($d.FriendlyName) | Status: $($d.Status)"
}
