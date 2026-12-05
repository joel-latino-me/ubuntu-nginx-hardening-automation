#!/bin/bash
# Script de Backup Automatizado de Logs do NGINX com Retenção de 7 Dias

DATA=$(date +%Y-%m-%d_%H-%M)
ORIGEM="/var/log/nginx"
DESTINO="/var/backups/nginx_logs"
FICHEIRO="nginx_logs_$DATA.tar.gz"

tar -czf $DESTINO/$FICHEIRO $ORIGEM
find $DESTINO -type f -name "*.tar.gz" -mtime +7 -delete

echo "Backup successful on $DATA" >> /var/log/backup_script.log
