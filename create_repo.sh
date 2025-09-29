#!/bin/bash

# Script para crear repositorio GitHub y subir código
# Uso: ./create_repo.sh [GITHUB_TOKEN] [USERNAME]

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Verificar argumentos
if [ $# -lt 2 ]; then
    echo -e "${RED}❌ Uso: $0 <GITHUB_TOKEN> <USERNAME>${NC}"
    echo -e "${YELLOW}Ejemplo: $0 ghp_xxxxxxxxxxxxxxx tu_usuario${NC}"
    exit 1
fi

GITHUB_TOKEN=$1
USERNAME=$2
REPO_NAME="Kinkony-A2SWATID"

echo -e "${BLUE}🚀 Creando repositorio GitHub: $REPO_NAME${NC}"

# Crear repositorio usando GitHub API
echo -e "${YELLOW}📡 Creando repositorio remoto...${NC}"
curl -H "Authorization: token $GITHUB_TOKEN" \
     -H "Accept: application/vnd.github.v3+json" \
     -d "{\"name\":\"$REPO_NAME\",\"description\":\"Sistema de control de acceso ESP32 - Kinkony A2 SWATID v2.5.2\",\"private\":false}" \
     https://api.github.com/user/repos

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Repositorio creado exitosamente${NC}"
else
    echo -e "${RED}❌ Error creando repositorio${NC}"
    exit 1
fi

# Configurar remote
echo -e "${YELLOW}🔗 Configurando repositorio remoto...${NC}"
git remote add origin https://github.com/$USERNAME/$REPO_NAME.git

# Subir rama v2.5.2
echo -e "${YELLOW}📤 Subiendo rama v2.5.2...${NC}"
git push -u origin v2.5.2

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Rama v2.5.2 subida exitosamente${NC}"
else
    echo -e "${RED}❌ Error subiendo rama v2.5.2${NC}"
fi

# Subir rama main
echo -e "${YELLOW}📤 Subiendo rama main...${NC}"
git checkout main
git push -u origin main

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Rama main subida exitosamente${NC}"
else
    echo -e "${RED}❌ Error subiendo rama main${NC}"
fi

echo -e "${GREEN}🎉 ¡Repositorio creado y código subido!${NC}"
echo -e "${BLUE}🔗 URL: https://github.com/$USERNAME/$REPO_NAME${NC}"
echo -e "${YELLOW}📋 Rama actual: v2.5.2${NC}"
