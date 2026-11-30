# update-agent-zero.ps1
# Upgrade Agent Zero to the latest image WITHOUT deleting your data volume.
# Pulling alone does not upgrade a running container, so this recreates it against the same a0_usr volume.
# Back up first with backup-agent-zero.ps1.
$ErrorActionPreference = "Stop"
Write-Host "[*] Current image:" -ForegroundColor Cyan
docker inspect agent-zero --format "{{.Config.Image}}"
Write-Host "[*] Pulling latest image..." -ForegroundColor Cyan
docker pull agent0ai/agent-zero:latest
Write-Host "[*] Replacing the container (volume a0_usr is kept)..." -ForegroundColor Cyan
docker stop agent-zero
docker rm agent-zero
docker run -d --name agent-zero --restart unless-stopped -p 127.0.0.1:5080:80 -v a0_usr:/a0/usr agent0ai/agent-zero:latest
Write-Host "[+] Updated. Open http://localhost:5080 and re-check your model preset / account connection." -ForegroundColor Green
