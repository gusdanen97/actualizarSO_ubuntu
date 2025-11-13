#!/bin/bash

echo "¿Querés actualizar el sistema ahora? (s/n)"
read -r respuesta

# Convertimos la respuesta a minúsculas por seguridad
respuesta=$(echo "$respuesta" | tr '[:upper:]' '[:lower:]')

if [[ "$respuesta" == "s" || "$respuesta" == "si" ]]; then
    echo "Iniciando actualización del sistema..."

    echo "Actualizando lista de paquetes..."
    sudo apt update

    echo "Actualizando paquetes..."
    sudo apt upgrade -y

    echo "Actualizando distribución..."
    sudo apt full-upgrade -y

    echo "Limpiando paquetes innecesarios..."
    sudo apt autoremove -y
    sudo apt autoclean

    echo "Listando kernels instalados..."
    dpkg -l | grep linux-image

    echo "Actualización completa. Se recomienda reiniciar la computadora."
else
    echo "Actualización cancelada por el usuario."
fi


