#!/usr/bin/env bash
# backup-agent-zero.sh - archive the persistent a0_usr volume.
# The backup may contain chats, settings and auth material - store it access-controlled.
set -euo pipefail
cd "$(dirname "$0")/.."
BACKUP_DIR="${1:-$HOME/AgentZeroBackups}"
mkdir -p "$BACKUP_DIR"
echo "[*] Stopping agent-zero for a consistent archive..."
docker stop agent-zero
echo "[*] Writing archive to $BACKUP_DIR ..."
docker run --rm -v a0_usr:/data:ro -v "$BACKUP_DIR:/backup" alpine \
  sh -c "tar czf /backup/agent-zero-backup.tar.gz -C /data ."
docker start agent-zero
echo "[+] Backup: $BACKUP_DIR/agent-zero-backup.tar.gz  (container restarted)"
