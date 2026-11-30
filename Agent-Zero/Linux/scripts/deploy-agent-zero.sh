#!/usr/bin/env bash
# deploy-agent-zero.sh
# One-time deploy of Agent Zero on Ubuntu/Linux, matching the Linux Master Guide.
# Uses docker compose (recommended). Run from the Linux/ folder's parent of this script
# or pass nothing - it cd's to the compose file automatically.
set -euo pipefail
cd "$(dirname "$0")/.."   # -> Agent-Zero/Linux (where docker-compose.yml lives)

echo "[*] Checking Docker..."
if ! command -v docker >/dev/null 2>&1; then
  echo "[x] Docker is not installed. Install it first:"
  echo "    sudo apt update && sudo apt install -y docker.io && sudo systemctl enable --now docker"
  exit 1
fi

echo "[*] Starting Agent Zero (dashboard on 127.0.0.1:5080)..."
docker compose up -d

echo "[+] Deployed. Open http://localhost:5080"
echo "    Local model (optional): docker compose --profile local-ai up -d"
echo "    then: docker exec ollama ollama pull qwen2.5-coder:3b"
