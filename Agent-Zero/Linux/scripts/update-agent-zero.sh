#!/usr/bin/env bash
# update-agent-zero.sh - pull the latest image and recreate the container.
# The a0_usr data volume is preserved. Back up first with backup-agent-zero.sh.
set -euo pipefail
cd "$(dirname "$0")/.."
echo "[*] Pulling latest image..."
docker compose pull
echo "[*] Recreating container (volume a0_usr is kept)..."
docker compose up -d
echo "[+] Updated. Open http://localhost:5080 and re-check your model preset / account connection."
