#!/usr/bin/env bash
# stop-agent-zero.sh - stop the containers. Data in the a0_usr volume is preserved.
set -euo pipefail
cd "$(dirname "$0")/.."
docker compose stop
echo "[+] Stopped. Data in volume a0_usr is kept."
