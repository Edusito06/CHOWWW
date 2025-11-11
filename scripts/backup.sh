#!/bin/bash
# scripts/backup.sh

DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/home/ubuntu/telitorrhh/backups"

echo "💾 Iniciando backup..."

# 1. Backup de base de datos
docker exec telitorrhh_db_container mysqldump -u root -p$DB_ROOT_PASSWORD telitorrhh > \
    $BACKUP_DIR/db_backup_$DATE.sql

# 2. Backup de configuración NPM
docker run --rm -v telitorrhh_npm_data:/source -v $BACKUP_DIR:/backup alpine \
    tar -czf /backup/npm_config_$DATE.tar.gz -C /source ./

# 3. Backup de archivos de aplicación
tar -czf $BACKUP_DIR/app_files_$DATE.tar.gz app/ db/ scripts/ .env docker-compose.yml

# 4. Subir a S3 (opcional)
aws s3 cp $BACKUP_DIR/db_backup_$DATE.sql s3://telitorrhh-backups/
aws s3 cp $BACKUP_DIR/npm_config_$DATE.tar.gz s3://telitorrhh-backups/

# 5. Limpiar backups antiguos (mantener últimos 7 días)
find $BACKUP_DIR -name "*.sql" -mtime +7 -delete
find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete

echo "✅ Backup completado: $BACKUP_DIR/*_$DATE.*"