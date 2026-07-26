#!/bin/bash


data=$(date +%Y-%m-%d_%H-%M-%S)
logs="$HOME/logs"
origem="/var/www/html"
destino="$HOME/backups"

mkdir -p "$destino" "$logs"

tar -czf "$destino/backup_$data.tar.gz" "$origem"

echo "Backup realizado em $data para $destino"
echo "Logs enviados para $logs"
