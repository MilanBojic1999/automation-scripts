#!/bin/bash

BOLD='\033[1m'
ITALIC='\033[3m'

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # Vracamo pocetnu vrednost

BACKUP_DIR="/backups"
SOURCE_DIR="/home/user/documents"
LOG_FILE="/var/log/backup.log"
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="backup_${DATE}.tar.gz"
DUMMY=2

# Logging funkcija
log_message() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# krejiramo direktorijum
mkdir -p "$BACKUP_DIR"

# krejiramo backup
log_message "Pocinje Bekap $SOURCE_DIR"
tar -czf "${BACKUP_DIR}/${BACKUP_FILE}" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "${BACKUP_DIR}/${BACKUP_FILE}" | cut -f1)
    log_message "Bekap uspesan: ${BACKUP_FILE} (${SIZE})"
else
    log_message "GRESKA: Bekap ne uspesan!"
    exit 1
fi