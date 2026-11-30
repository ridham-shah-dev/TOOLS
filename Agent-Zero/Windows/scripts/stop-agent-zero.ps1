# stop-agent-zero.ps1
# Stop Agent Zero. Data in the a0_usr volume is preserved.
$ErrorActionPreference = "Stop"
Write-Host "[*] Stopping agent-zero..." -ForegroundColor Cyan
docker stop agent-zero
Write-Host "[+] Stopped. Your data in volume a0_usr is kept." -ForegroundColor Green
