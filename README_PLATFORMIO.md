# 🚀 Entorno PlatformIO para ESP32 - Guía de Uso

## ✅ Configuración Completada

El entorno PlatformIO para ESP32 ha sido configurado exitosamente. Ahora puedes compilar tu proyecto de forma sencilla.

## 📋 Comandos Rápidos

### Script Principal de Compilación
```bash
# Compilar proyecto
./compile.sh

# Compilar y subir al ESP32
./compile.sh upload

# Abrir monitor serie
./compile.sh monitor

# Limpiar archivos de compilación
./compile.sh clean

# Mostrar ayuda
./compile.sh help
```

### Alias Útiles (Opcional)
Para usar alias más cortos, ejecuta:
```bash
source ~/.platformio_aliases
```

Luego podrás usar:
```bash
pio-compile    # Compilar
pio-upload     # Compilar y subir
pio-monitor    # Monitor serie
pio-clean      # Limpiar
pio-size       # Ver tamaño del firmware
pio-device     # Listar dispositivos
```

## 🔧 Configuración del Proyecto

### Archivo `platformio.ini`
```ini
[env:esp32dev]
platform = espressif32@5.4.0
board = esp32dev
framework = arduino
monitor_speed = 115200
upload_speed = 115200

; Librerías necesarias
lib_deps = 
    bblanchon/ArduinoJson@^6.21.3
    knolleary/PubSubClient@^2.8

; Configuración de compilación
build_flags = 
    -DCORE_DEBUG_LEVEL=0
    -DARDUINO_USB_CDC_ON_BOOT=0
    -DCONFIG_ARDUINO_USB_CDC_ON_BOOT=0
    -DPLATFORMIO=1
    -Os
    -ffunction-sections
    -fdata-sections
    -Wl,--gc-sections
```

## 📊 Estado de la Compilación

**Última compilación exitosa:**
- ✅ **Estado**: SUCCESS
- ⏱️ **Tiempo**: ~5 segundos
- 📱 **Plataforma**: ESP32 Dev Module
- 🧠 **RAM**: 15.3% (50,180 bytes)
- 💾 **Flash**: 90.0% (1,180,077 bytes)

## 📁 Archivos Generados

- **Firmware**: `.pio/build/esp32dev/firmware.bin`
- **Ejecutable**: `.pio/build/esp32dev/firmware.elf`
- **Logs**: `.pio/build/esp32dev/`

## 🛠️ Comandos PlatformIO Completos

Si necesitas usar comandos PlatformIO directamente:

```bash
# Compilar
pio run

# Compilar y subir
pio run --target upload

# Monitor serie
pio device monitor

# Limpiar
pio run --target clean

# Ver tamaño
pio run --target size

# Listar dispositivos
pio device list

# Instalar librería
pio lib install <nombre_libreria>

# Buscar librerías
pio lib search <término>
```

## 🚨 Solución de Problemas

### Si PlatformIO no se encuentra:
```bash
export PATH="/Users/franciscosanchiscaurin/Library/Python/3.9/bin:$PATH"
```

### Si hay errores de compilación:
1. Verifica que todas las librerías estén instaladas
2. Ejecuta `./compile.sh clean` y vuelve a compilar
3. Revisa el archivo `platformio.ini`

### Si no se puede subir al ESP32:
1. Verifica que el ESP32 esté conectado
2. Ejecuta `pio device list` para ver dispositivos
3. Asegúrate de que no haya otros programas usando el puerto serie

## 📚 Librerías Instaladas

- **ArduinoJson** v6.21.5 - Manejo de JSON
- **PubSubClient** v2.8.0 - Cliente MQTT
- **Librerías nativas ESP32** - WiFi, WebServer, HTTPClient, etc.

## 🎯 Próximos Pasos

1. **Desarrollo**: Edita `src/main.ino` según necesites
2. **Compilación**: Usa `./compile.sh` para compilar
3. **Subida**: Usa `./compile.sh upload` para subir al ESP32
4. **Debug**: Usa `./compile.sh monitor` para ver logs

## 💡 Consejos

- El script `compile.sh` es la forma más sencilla de trabajar
- Los alias son opcionales pero muy útiles para desarrollo frecuente
- Siempre verifica el tamaño del firmware (actualmente 90% de flash)
- Usa `./compile.sh clean` si hay problemas de compilación

---

**¡Listo para desarrollar! 🚀**
