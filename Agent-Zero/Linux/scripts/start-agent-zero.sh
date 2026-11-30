#!/usr/bin/env bash
# start-agent-zero.sh - start Agent Zero (and any defined services).
set -euo pipefail
cd "$(dirname "$0")/.."
docker compose start
docker compose ps
echo "[+] Running at http://localhost:5080"
