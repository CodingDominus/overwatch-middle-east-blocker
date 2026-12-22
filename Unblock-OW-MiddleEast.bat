@echo off
set "SELF=%~f0"
net session >nul 2>&1
if errorlevel 1 (
    powershell -NoProfile -Command "Start-Process -FilePath $env:SELF -Verb RunAs"
    exit /b
)
powershell -NoProfile -Command "$r = Get-NetFirewallRule -DisplayName 'Block OW Middle East' -ErrorAction SilentlyContinue; if (-not $r) { Write-Host 'No block rule found, nothing to remove.' } else { try { $r | Remove-NetFirewallRule -ErrorAction Stop; Write-Host 'Unblocked.' -ForegroundColor Green } catch { Write-Host ('Failed to remove the rule: ' + $_.Exception.Message) -ForegroundColor Red } }"
pause
