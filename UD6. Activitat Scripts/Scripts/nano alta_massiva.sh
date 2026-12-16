#!/bin/bash

# Descripció: Creació massiva d'usuaris des d'un fitxer
# Autor: Sergio Chacon
# Data: 16/12/2026

if [ "$(id -u)" -ne 0 ]; then
    echo "Aquest script requereix privilegis de root."
    exit 1
fi

if [ $# -ne 1 ]; then
    echo "Ús: ./alta_massiva.sh <fitxer>"
    exit 2
fi

if [ ! -f "$1" ]; then
    echo "El fitxer no existeix."
    exit 3
fi

total=0

processar_usuari() {
    local usuari="$1"
    local contrasenya="$2"

    if id "$usuari" &>/dev/null; then
        echo "L'usuari $usuari ja existeix."
    else
        useradd -m -s /bin/bash "$usuari"
        echo "$usuari:$contrasenya" | chpasswd
        echo "Usuari $usuari creat."
    fi
}

while IFS=: read -r usuari contrasenya
do
    processar_usuari "$usuari" "$contrasenya"
    ((total++))
done < "$1"

echo "Total de línies processades: $total"