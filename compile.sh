#!/bin/bash

# Script de compilación para ESP32 con PlatformIO
# Uso: ./compile.sh [clean|upload|monitor]

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para mostrar ayuda
show_help() {
    echo -e "${BLUE}=== Script de Compilación ESP32 con PlatformIO ===${NC}"
    echo ""
    echo "Uso: $0 [opción]"
    echo ""
    echo "Opciones:"
    echo "  (sin opción)  - Compilar el proyecto"
    echo "  clean         - Limpiar archivos de compilación"
    echo "  upload        - Compilar y subir al ESP32"
    echo "  monitor       - Abrir monitor serie"
    echo "  help          - Mostrar esta ayuda"
    echo ""
}

# Función para compilar
compile_project() {
    echo -e "${BLUE}🔨 Compilando proyecto ESP32...${NC}"
    pio run
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Compilación exitosa!${NC}"
        echo -e "${YELLOW}📁 Archivo binario: .pio/build/esp32dev/firmware.bin${NC}"
    else
        echo -e "${RED}❌ Error en la compilación${NC}"
        exit 1
    fi
}

# Función para limpiar
clean_project() {
    echo -e "${YELLOW}🧹 Limpiando archivos de compilación...${NC}"
    pio run --target clean
    echo -e "${GREEN}✅ Limpieza completada${NC}"
}

# Función para subir
upload_project() {
    echo -e "${BLUE}📤 Compilando y subiendo al ESP32...${NC}"
    pio run --target upload
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ Subida exitosa!${NC}"
    else
        echo -e "${RED}❌ Error en la subida${NC}"
        exit 1
    fi
}

# Función para monitor
monitor_project() {
    echo -e "${BLUE}📺 Abriendo monitor serie...${NC}"
    echo -e "${YELLOW}Presiona Ctrl+C para salir${NC}"
    pio device monitor
}

# Verificar que estamos en el directorio correcto
if [ ! -f "platformio.ini" ]; then
    echo -e "${RED}❌ Error: No se encontró platformio.ini${NC}"
    echo -e "${YELLOW}Asegúrate de ejecutar este script desde el directorio del proyecto${NC}"
    exit 1
fi

# Procesar argumentos
case "${1:-compile}" in
    "clean")
        clean_project
        ;;
    "upload")
        upload_project
        ;;
    "monitor")
        monitor_project
        ;;
    "help"|"-h"|"--help")
        show_help
        ;;
    "compile"|"")
        compile_project
        ;;
    *)
        echo -e "${RED}❌ Opción desconocida: $1${NC}"
        show_help
        exit 1
        ;;
esac
