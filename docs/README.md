# KC868A2 - Sistema de Control de Acceso Dual Wiegand

## Información General del Proyecto

### Descripción
El **KC868A2** es un sistema de control de acceso avanzado basado en la placa KinCony KC868-A2 con ESP32, que implementa un controlador de seguridad dual con soporte para dos teclados Wiegand simultáneos, sistema de mensajería MQTT, interfaz web completa y funcionalidades de seguridad avanzadas.

### Versión del Firmware
- **Versión**: 1.7.0-COMPLETE-SECURITY
- **Fecha**: Junio 2025
- **Estado**: Producción

### Características Principales

#### 🔐 Sistema Dual Wiegand
- **Teclado 1**: GPIO 33/14 (Principal)
- **Teclado 2**: GPIO 4/16 (Secundario)
- Soporte simultáneo para ambos teclados
- Procesamiento independiente de códigos PIN y TAG RFID/NFC

#### 🌐 Conectividad
- **Ethernet**: PHY LAN8720 con soporte DHCP/IP estática
- **MQTT**: Broker remoto con autenticación
- **Web**: Interfaz administrativa completa
- **RS485**: Compatibilidad con sistemas legacy

#### ⚡ Control de Relés
- **Relé 1**: GPIO 15
- **Relé 2**: GPIO 2
- Temporización individual configurable
- Control remoto vía MQTT y web

#### 🔒 Seguridad Avanzada
- Bloqueo automático tras intentos fallidos
- Configuración remota de parámetros de seguridad
- Almacenamiento local de hasta 500 códigos
- Validación dual (local/remoto)

## Estructura de Documentación

### 📁 Directorios de Documentación

```
docs/
├── README.md                    # Este archivo - Información general
├── web-environment/             # Entorno web y funcionalidades
│   ├── interface-overview.md
│   ├── configuration-pages.md
│   └── security-management.md
├── messaging/                   # Sistema de mensajería MQTT
│   ├── mqtt-protocol.md
│   ├── message-types.md
│   └── integration-examples.md
├── processes/                   # Procesos y operativa
│   ├── system-operations.md
│   ├── security-processes.md
│   └── maintenance-procedures.md
├── api/                        # API completa
│   ├── mqtt-api-reference.md
│   ├── web-api-reference.md
│   └── integration-guides.md
├── hardware/                   # Hardware y conexiones
│   ├── pinout-diagram.md
│   ├── connection-guide.md
│   └── troubleshooting.md
└── security/                   # Seguridad y autenticación
    ├── access-control.md
    ├── encryption.md
    └── audit-logging.md
```

## Información Técnica

### Hardware Requerido
- **Placa**: KinCony KC868-A2
- **Microcontrolador**: ESP32
- **Ethernet**: PHY LAN8720
- **Almacenamiento**: EEPROM 4KB
- **Conectores**: 2x Wiegand, 2x Relé, 1x RS485

### Software Requerido
- **IDE**: Arduino IDE 1.8.19+
- **Plataforma**: ESP32 Core
- **Librerías**:
  - PubSubClient 2.8.0+
  - ArduinoJson 6.21.0+
  - ETH, WiFi, WebServer (incluidas en ESP32)

### Configuración de Red
- **Broker MQTT**: 188.245.213.181:1883
- **Usuario MQTT**: swatidhome
- **Protocolo**: TCP/IP con autenticación
- **Puerto Web**: 80

## Funcionalidades Implementadas

### ✅ Completadas
- [x] Sistema dual Wiegand operativo
- [x] Interfaz web completa
- [x] Sistema MQTT con autenticación
- [x] Control de relés con temporización
- [x] Sistema de seguridad avanzado
- [x] Almacenamiento de códigos (500 máximo)
- [x] Validación local y remota
- [x] Modo AP de emergencia
- [x] Monitoreo de sistema
- [x] Logging y auditoría

### 🔄 En Desarrollo
- [ ] Integración con sistemas de videovigilancia
- [ ] Soporte para más formatos de tarjetas RFID
- [ ] API REST adicional
- [ ] Sistema de backup automático

## Estado del Sistema

### Conectividad
- **Ethernet**: ✅ Operativo
- **MQTT**: ✅ Conectado
- **Web**: ✅ Accesible
- **Teclados**: ✅ Ambos operativos

### Seguridad
- **Acceso Local**: 🔓 Permitido
- **Intentos Fallidos**: 0/3
- **Códigos Almacenados**: Variable
- **Modo Validación**: Configurable

## Acceso Rápido

### Interfaz Web
- **URL**: http://[IP_DISPOSITIVO]
- **Usuario**: admin
- **Contraseña**: admin (cambiar en primera configuración)

### MQTT
- **Broker**: 188.245.213.181:1883
- **Usuario**: swatidhome
- **Contraseña**: Swatid2025!

### Serial Monitor
- **Baudrate**: 115200
- **Debug**: Completo con emojis
- **Logs**: Tiempo real

## Soporte y Mantenimiento

### Monitoreo
- Estado del sistema cada 30 segundos
- Keepalive MQTT cada minuto
- Verificación de memoria automática
- Logs detallados de eventos

### Mantenimiento
- Reinicio remoto vía MQTT/web
- Reset a configuración por defecto
- Actualización de configuración en caliente
- Backup automático de códigos

## Contacto y Soporte

Para soporte técnico o consultas sobre el sistema:
- Revisar documentación completa en subdirectorios
- Consultar logs del Serial Monitor
- Verificar conexiones hardware
- Revisar configuración de red

---

**Última actualización**: Junio 2025  
**Versión del documento**: 1.0  
**Estado**: Documentación completa
