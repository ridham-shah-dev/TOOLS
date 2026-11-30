# start-agent-zero.ps1
# Start Agent Zero and open the dashboard. Docker Desktop must be running.
$ErrorActionPreference = "Stop"
Write-Host "[*] Starting agent-zero..." -ForegroundColor Cyan
docker info | Out-Null
docker start agent-zero
Start-Sleep -Seconds 2
docker ps --filter "name=^agent-zero$"
Start-Process "http://localhost:5080"
Write-Host "[+] Running at http://localhost:5080" -ForegroundColor Green
