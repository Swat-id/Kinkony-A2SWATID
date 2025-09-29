#!/bin/bash

# Script de configuración del entorno PlatformIO para ESP32
# Uso: ./setup_env.sh

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Configuración del Entorno PlatformIO para ESP32 ===${NC}"
echo ""

# Verificar si PlatformIO está instalado
if ! command -v pio &> /dev/null; then
    echo -e "${YELLOW}⚠️  PlatformIO no encontrado en PATH${NC}"
    echo -e "${BLUE}🔧 Instalando PlatformIO...${NC}"
    python3 -m pip install platformio
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ PlatformIO instalado correctamente${NC}"
    else
        echo -e "${RED}❌ Error instalando PlatformIO${NC}"
        exit 1
    fi
else
    echo -e "${GREEN}✅ PlatformIO ya está instalado${NC}"
fi

# Verificar versión de PlatformIO
echo -e "${BLUE}📋 Versión de PlatformIO:${NC}"
pio --version

# Verificar configuración del proyecto
echo ""
echo -e "${BLUE}📋 Verificando configuración del proyecto...${NC}"
if [ -f "platformio.ini" ]; then
    echo -e "${GREEN}✅ platformio.ini encontrado${NC}"
    echo -e "${YELLOW}📄 Configuración actual:${NC}"
    cat platformio.ini
else
    echo -e "${RED}❌ platformio.ini no encontrado${NC}"
    exit 1
fi

# Verificar librerías
echo ""
echo -e "${BLUE}📚 Verificando librerías...${NC}"
pio lib list

# Crear alias útiles
echo ""
echo -e "${BLUE}🔧 Configurando alias útiles...${NC}"

# Crear archivo de alias si no existe
ALIAS_FILE="$HOME/.platformio_aliases"
cat > "$ALIAS_FILE" << 'EOF'
# Alias útiles para PlatformIO ESP32
alias pio-compile='pio run'
alias pio-clean='pio run --target clean'
alias pio-upload='pio run --target upload'
alias pio-monitor='pio device monitor'
alias pio-boards='pio boards espressif32'
alias pio-libs='pio lib list'
alias pio-search='pio lib search'
alias pio-install='pio lib install'
alias pio-update='pio lib update'
alias pio-uninstall='pio lib uninstall'
alias pio-check='pio check'
alias pio-test='pio test'
alias pio-size='pio run --target size'
alias pio-uploadfs='pio run --target uploadfs'
alias pio-device='pio device list'
alias pio-init='pio project init'
EOF

echo -e "${GREEN}✅ Alias creados en: $ALIAS_FILE${NC}"
echo -e "${YELLOW}💡 Para usar los alias, ejecuta: source $ALIAS_FILE${NC}"

# Crear script de inicio rápido
cat > "quick_start.sh" << 'EOF'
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
EOF

chmod +x quick_start.sh

echo ""
echo -e "${GREEN}🎉 Configuración completada!${NC}"
echo ""
echo -e "${YELLOW}📋 Próximos pasos:${NC}"
echo "1. Ejecuta: source $ALIAS_FILE"
echo "2. O ejecuta: ./quick_start.sh"
echo "3. Usa: ./compile.sh para compilar fácilmente"
echo ""
echo -e "${BLUE}💡 Comandos rápidos:${NC}"
echo "• Compilar: ./compile.sh"
echo "• Subir: ./compile.sh upload"
echo "• Monitor: ./compile.sh monitor"
echo "• Limpiar: ./compile.sh clean"
