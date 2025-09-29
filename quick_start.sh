#!/bin/bash
# Script de inicio rápido para desarrollo ESP32

# Cargar alias
if [ -f "$HOME/.platformio_aliases" ]; then
    source "$HOME/.platformio_aliases"
    echo "✅ Alias de PlatformIO cargados"
fi

# Mostrar comandos útiles
echo "=== Comandos útiles para ESP32 ==="
echo "pio-compile    - Compilar proyecto"
echo "pio-upload     - Compilar y subir"
echo "pio-monitor    - Monitor serie"
echo "pio-clean      - Limpiar compilación"
echo "pio-size       - Ver tamaño del firmware"
echo "pio-device     - Listar dispositivos"
echo ""
echo "=== Scripts personalizados ==="
echo "./compile.sh        - Script de compilación con opciones"
echo "./compile.sh clean  - Limpiar proyecto"
echo "./compile.sh upload - Compilar y subir"
echo "./compile.sh monitor- Monitor serie"
