<# :
@echo off
set "SELF=%~f0"
net session >nul 2>&1
if errorlevel 1 (
    powershell -NoProfile -Command "Start-Process -FilePath $env:SELF -Verb RunAs"
    exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression (Get-Content -Raw -LiteralPath $env:SELF)"
exit /b
#>
# Blocks Overwatch outbound UDP traffic to the Middle East server IP ranges.

$ruleName = "Block OW Middle East"

# Ask for the install location until Overwatch.exe is found
$exePath = $null
while (-not $exePath) {
    Write-Host ""
    Write-Host "Enter your Overwatch install location (the folder, or the full path to Overwatch.exe)."
    Write-Host "Example: C:\Program Files (x86)\Overwatch"
    $userInput = "$(Read-Host 'Location')".Trim().Trim('"', "'")

    if (-not $userInput) { continue }

    $candidates = @(
        $userInput,
        "$userInput\Overwatch.exe",
        "$userInput\_retail_\Overwatch.exe"
    )

    $exePath = $candidates |
        Where-Object { $_ -like "*\Overwatch.exe" -and (Test-Path -LiteralPath $_ -PathType Leaf) } |
        Select-Object -First 1

    if (-not $exePath) {
        Write-Host "Couldn't find Overwatch.exe there, try again." -ForegroundColor Yellow
    }
}

$exePath = (Get-Item -LiteralPath $exePath).FullName

$remoteAddresses = @(
    "8.228.192.0/19",
    "8.230.64.0/19",
    "34.1.32.0/20",
    "34.1.48.0/20",
    "34.18.0.0/16",
    "34.152.84.0/23",
    "34.152.102.0/24",
    "34.157.122.128/25",
    "34.157.126.0/23",
    "34.157.218.128/25",
    "34.157.252.0/23",
    "34.166.0.0/16",
    "34.177.48.0/23",
    "34.177.70.0/24",
    "34.183.67.0/24",
    "34.183.69.0/24",
    "34.183.122.0/24",
    "34.183.177.0/24",
    "34.184.66.0/24",
    "34.184.68.0/24",
    "34.184.119.0/24",
    "34.184.176.0/24",
    "35.252.32.0/19"
)

try {
    # Remove any previous copy so re-running doesn't create duplicates
    Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue |
        Remove-NetFirewallRule -ErrorAction Stop

    New-NetFirewallRule -DisplayName $ruleName -Direction Outbound -Program $exePath `
        -Protocol UDP -Action Block -RemoteAddress $remoteAddresses -ErrorAction Stop | Out-Null

    Write-Host ""
    Write-Host "Done. Rule '$ruleName' created for: $exePath" -ForegroundColor Green
    Write-Host "To undo it, run as admin: Remove-NetFirewallRule -DisplayName '$ruleName'"
}
catch {
    Write-Host "Failed to create the rule: $($_.Exception.Message)" -ForegroundColor Red
}

Read-Host "Press Enter to close"
