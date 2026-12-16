#!/bin/bash

# Descripció: Realitza còpies de seguretat comprimides
# Autor: Sergio Chacon
# Data: 16/12/2026

if [ $# -ne 2 ]; then
    echo "Ús: ./backup_servidor.sh <origen> <desti>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: El directori origen no existeix."
    exit 2
fi

if [ ! -d "$2" ]; then
    mkdir -p "$2"
fi

data=$(date +%Y%m%d_%H%M%S)
nom_backup="backup_${data}.tar.gz"

tar -czf "$2/$nom_backup" "$1"

echo "Backup creat correctament: $2/$nom_backup"

exit 0