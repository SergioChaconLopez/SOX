#!/bin/bash

# Descripció: Crea un usuari nou al sistema
# Autor: Sergio Chacon
# Data: 16/12/2026

if [ "$(id -u)" -ne 0 ]; then
    echo "Aquest script requereix privilegis de root."
    exit 1
fi

if [ $# -ne 2 ]; then
    echo "Ús: ./crea_usuari.sh <usuari> <contrasenya>"
    exit 2
fi

if id "$1" &>/dev/null; then
    echo "L'usuari $1 ja existeix al sistema."
    exit 3
fi

useradd -m -s /bin/bash "$1"
echo "$1:$2" | chpasswd

echo "Usuari $1 creat correctament."

exit 0