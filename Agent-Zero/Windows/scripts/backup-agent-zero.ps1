# backup-agent-zero.ps1
# Back up the persistent a0_usr volume to C:\AgentZeroBackups (Windows Master Guide, Chapter 10).
# The backup may contain chats, settings and auth material - store it somewhere access-controlled.
$ErrorActionPreference = "Stop"
$backupDir = "C:\AgentZeroBackups"
Write-Host "[*] Stopping agent-zero for a consistent archive..." -ForegroundColor Cyan
docker stop agent-zero
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
Write-Host "[*] Writing archive..." -ForegroundColor Cyan
docker run --rm -v a0_usr:/data:ro -v "${backupDir}:/backup" alpine sh -c "tar czf /backup/agent-zero-backup.tar.gz -C /data ."
Get-Item "$backupDir\agent-zero-backup.tar.gz"
docker start agent-zero
Write-Host "[+] Backup written to $backupDir\agent-zero-backup.tar.gz and container restarted." -ForegroundColor Green
