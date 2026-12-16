#!/bin/bash

# Descripció: Manteniment automàtic del sistema
# Autor: Sergio Chacon
# Data: 16/12/2026

log_file="/var/log/manteniment_sox.log"

escriure_log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$log_file"
}

escriure_log "Inici del manteniment"

find /tmp -type f -mtime +7 -delete

escriure_log "Fitxers temporals eliminats"

us_disc=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$us_disc" -gt 80 ]; then
    escriure_log "[ALERTA] Espai en disc ocupat per sobre del 80% (Ús actual: ${us_disc}%)"
fi

escriure_log "Fi del manteniment"

# 0 2 * * 0 /ruta/completa/manteniment_sistema.sh