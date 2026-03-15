#!/bin/bash

# ======================================================
# Script de Limpieza y Mantenimiento de Sistema
# Creado por: Un futuro Ingeniero y Hacker Ético
# ======================================================

# 1. Verificar si somos ROOT (porque vamos a limpiar archivos de sistema)
if [ "$EUID" -ne 0 ]; then 
  echo "Hermano, por favor corre el script con sudo."
  exit
fi

echo "--- Iniciando limpieza profunda del sistema ---"

# 2. Limpiar la papelera de reciclaje de todos los usuarios
echo "[*] Vaciando papeleras de reciclaje..."
rm -rf /home/*/.local/share/Trash/*
rm -rf /root/.local/share/Trash/*

# 3. Limpiar archivos temporales (el segundo plano)
echo "[*] Limpiando archivos temporales en /tmp..."
# Borramos archivos de más de 2 días para no romper procesos actuales
find /tmp -type f -atime +2 -delete

# 4. Limpiar caché de paquetes (APT)
# Esto borra los instaladores (.deb) que ya no sirven
echo "[*] Limpiando caché de APT (paquetes antiguos)..."
apt-get autoremove -y
apt-get autoclean -y
apt-get clean

# 5. Limpiar los logs del sistema de más de 7 días
# Esto libera espacio que Lynis a veces marca como necesario
echo "[*] Rotando y limpiando logs antiguos de Journald..."
journalctl --vacuum-time=7d

# 6. Limpiar miniaturas de imágenes (thumbnails) que ocupan espacio
echo "[*] Limpiando caché de miniaturas..."
rm -rf /home/*/.cache/thumbnails/*

echo "--- Limpieza terminada. Sistema blindado y ligero. ---"
# Calcular espacio libre después de la limpieza
ESPACIO_LIBRE=$(df -h / | awk 'NR==2 {print $4}')

echo "---"
echo "¡Listo, hermano! Tu sistema está limpio."
echo "Ahora tienes $ESPACIO_LIBRE de espacio disponible en tu disco principal."
echo "---"
