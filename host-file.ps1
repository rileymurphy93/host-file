$hostsPath = "$env:SystemRoot\System32\drivers\etc\hosts"

$entries = @(
    "127.0.0.1    mylocal.test",
    "192.168.1.50 internal.api.local"
)

foreach ($entry in $entries) {
    $pattern = [regex]::Escape($entry)

    if (-not (Select-String -Path $hostsPath -Pattern $pattern -Quiet)) {
        Add-Content -Path $hostsPath -Value $entry
        Write-Host "Added: $entry"
    } else {
        Write-Host "Skipped already exists: $entry"
    }
}

ipconfig /flushdns
