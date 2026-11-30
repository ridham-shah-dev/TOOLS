# deploy-agent-zero.ps1
# One-time deploy of Agent Zero on Windows 11 (Docker Desktop + WSL2).
# Creates the persistent container exactly as described in the Windows Master Guide (Chapter 05).
# Run from PowerShell. Docker Desktop must be installed and its engine running.

$ErrorActionPreference = "Stop"

Write-Host "[*] Checking Docker..." -ForegroundColor Cyan
docker version | Out-Null
docker info  | Out-Null   # fails if the engine is not running yet

$existing = docker ps -a --filter "name=^agent-zero$" --format "{{.Names}}"
if ($existing -eq "agent-zero") {
    Write-Host "[!] A container named 'agent-zero' already exists. Use start-agent-zero.ps1, or remove it first." -ForegroundColor Yellow
    exit 1
}

Write-Host "[*] Creating the agent-zero container (dashboard bound to 127.0.0.1:5080)..." -ForegroundColor Cyan
docker run -d `
    --name agent-zero `
    --restart unless-stopped `
    -p 127.0.0.1:5080:80 `
    -v a0_usr:/a0/usr `
    agent0ai/agent-zero:latest

Write-Host "[+] Deployed. Open http://localhost:5080" -ForegroundColor Green
Write-Host "    Data is kept in the Docker volume 'a0_usr'. Configure a model provider in the dashboard."
