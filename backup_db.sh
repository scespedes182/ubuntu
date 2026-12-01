#!/bin/bash

BACKUP_DIR="$HOME/backups"
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
DB_NAME="proyecto_so"

if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
fi

mysqldump "$DB_NAME" > "$BACKUP_DIR/backup_${DATE}.sql"

gzip "$BACKUP_DIR/backup_${DATE}.sql"

echo "$(date) - Respaldo realizado correctamente" >> "$BACKUP_DIR/backup.log"
