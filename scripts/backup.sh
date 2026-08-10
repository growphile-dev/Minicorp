#!/bin/bash

BACKUP_DIR="/home/zeeshan-riaz/minicorp-rebuild/backups"
DB_NAME="minicorp"
DB_USER="appuser"
DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p "$BACKUP_DIR"

echo "Backing up database..."
pg_dump -U "$DB_USER" -h localhost "$DB_NAME" > "$BACKUP_DIR/db_${DB_NAME}_${DATE}.sql" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ Database backup successful: db_${DB_NAME}_${DATE}.sql"
else
    echo "❌ Database backup failed"
fi

echo ""
echo "Current backups:"
ls -lh "$BACKUP_DIR"
