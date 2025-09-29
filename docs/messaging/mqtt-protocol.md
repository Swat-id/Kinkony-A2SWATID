# Protocolo MQTT - KC868A2

## Descripción
El sistema KC868A2 implementa un protocolo MQTT completo para comunicación bidireccional con servidores remotos, permitiendo control remoto, monitoreo y gestión del sistema de control de acceso dual Wiegand.

## Configuración MQTT

### 📡 Parámetros de Conexión
- **Broker**: 188.245.213.181
- **Puerto**: 1883
- **Protocolo**: TCP/IP
- **Usuario**: swatidhome
- **Contraseña**: Swatid2025!
- **QoS**: 0 (At Most Once)
- **Keepalive**: 60 segundos
- **Buffer**: 2048 bytes

### 🔐 Autenticación
- **Método**: Username/Password
- **Credenciales**: Fijas en el firmware
- **Seguridad**: Conexión TCP estándar
- **Reconexión**: Automática cada 5 segundos

### 🆔 Identificación del Dispositivo
- **Client ID**: `ESP32Client-[HEX_RANDOM]`
- **Serial Fijo**: `SWATID_[MAC_BASED]`
- **Nombre Dispositivo**: Configurable por usuario
- **Hostname**: Basado en nombre del dispositivo

## Estructura de Tópicos

### 📤 Tópicos de Comando (Envío al Dispositivo)

#### Activación de Relé
```
swatidhome/command/[SERIAL]/relay
```

#### Solicitud de Información
```
swatidhome/command/[SERIAL]/info
```

#### Comandos de Sistema
```
swatidhome/command/[SERIAL]/system
```

#### Comandos de Seguridad
```
swatidhome/command/[SERIAL]/security
```

#### Validación de Acceso
```
swatidhome/command/[SERIAL]/access
```

#### Respuesta de Validación
```
swatidhome/command/[SERIAL]/granted
```

### 📥 Tópicos de Respuesta (Recepción del Dispositivo)

#### Información del Dispositivo
```
swatidhome/[SERIAL]/info
```

#### Errores del Sistema
```
swatidhome/errors/[SERIAL]/rx
```

#### Respuestas a Comandos
```
swatidhome/response/[SERIAL]/rx
```

#### Estado de Relés
```
swatidhome/[SERIAL]/relay_enable
```

#### Eventos de Acceso
```
swatidhome/events/[SERIAL]/access
```

#### Intentos de Acceso Fallidos
```
swatidhome/events/[SERIAL]/failed_access
```

#### Keepalive
```
swatidhome/keepalive/[SERIAL]
```

## Formato de Mensajes

### 📋 Estructura Base
Todos los mensajes MQTT utilizan formato JSON con la siguiente estructura base:

```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "message_id": 123,
  "device": "DeviceName",
  "serial": "SWATID_XXXXXXXX"
}
```

### 🔧 Mensajes de Comando

#### Activación de Relé
```json
{
  "message_id": 123,
  "device": "SWATID_XXXXXXXX",
  "message_type": 0,
  "message_info": {
    "relay_number": 1,
    "duration": 3.0
  }
}
```

**Parámetros**:
- `relay_number`: 1 o 2
- `duration`: 0.5-60.0 segundos

#### Solicitud de Información
```json
{
  "message_id": 124,
  "device": "SWATID_XXXXXXXX",
  "message_type": 1
}
```

#### Comandos de Sistema
```json
{
  "message_id": 125,
  "device": "SWATID_XXXXXXXX",
  "message_type": 2,
  "message_info": "reboot"
}
```

**Comandos disponibles**:
- `reboot`: Reinicio del sistema
- `reset`: Reset a valores por defecto
- `update`: Actualización de configuración

#### Comandos de Seguridad
```json
{
  "message_id": 126,
  "device": "SWATID_XXXXXXXX",
  "message_type": 3,
  "message_info": {
    "security_command": "block_local_access"
  }
}
```

**Comandos de seguridad**:
- `block_local_access`: Bloquear acceso local
- `unblock_local_access`: Desbloquear acceso local
- `set_block_duration`: Configurar duración de bloqueo
- `set_max_failed_attempts`: Configurar máximo de intentos

#### Validación de Acceso (Automático)
```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "message_id": 127,
  "device": "SWATID_XXXXXXXX",
  "device_name": "DeviceName",
  "message_type": 0,
  "message_info": {
    "source": "AUTO",
    "code_type": "PIN",
    "code_value": "1234",
    "keyboard_id": 1,
    "keyboard_name": "WIEGAND1",
    "keyboard_pins": "33/14",
    "request_relay": 1,
    "max_duration": 2.0
  }
}
```

#### Respuesta de Validación
```json
{
  "access_granted": true,
  "code_type": "PIN",
  "code_value": "1234",
  "duration": 2000,
  "relay_number": 1,
  "reason": "Valid code"
}
```

### 📤 Mensajes de Respuesta

#### Información del Dispositivo
```json
{
  "device": "DeviceName",
  "serial": "SWATID_XXXXXXXX",
  "ip": "192.168.1.100",
  "mac": "AA:BB:CC:DD:EE:FF",
  "wifi_signal": -1,
  "firmware_version": "1.7.0-COMPLETE-SECURITY",
  "use_dhcp": true,
  "relay_duration": 2.0,
  "security": {
    "local_access_blocked": false,
    "failed_attempts": 0,
    "max_failed_attempts": 3,
    "block_duration_seconds": 60,
    "remaining_block_time": 0
  },
  "keyboards": {
    "wiegand1_pins": "33/14",
    "wiegand2_pins": "4/16",
    "dual_support": true,
    "total_keyboards": 2
  },
  "stored_codes": [
    {
      "type": "PIN",
      "value": "1234",
      "relay": 1
    }
  ]
}
```

#### Estado de Relé
```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "resultado": "OK",
  "rele": 1,
  "estado": "ON",
  "origen": "SYSTEM",
  "message_id": 128,
  "request_id": 129
}
```

**Estados**:
- `ON`: Relé activado
- `OFF`: Relé desactivado

**Orígenes**:
- `SYSTEM`: Activación del sistema
- `TIMEOUT`: Desactivación por tiempo
- `WEB`: Activación desde web
- `MQTT`: Activación remota

#### Evento de Acceso
```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "message_id": 129,
  "device": "DeviceName",
  "serial": "SWATID_XXXXXXXX",
  "event_type": "ACCESS_EVENT",
  "success": true,
  "source": "LOCAL",
  "code_type": "PIN",
  "code_value": "1234",
  "keyboard_id": 1,
  "keyboard_name": "WIEGAND1"
}
```

**Fuentes**:
- `LOCAL`: Validación local
- `REMOTE`: Validación remota
- `WEB`: Activación desde web
- `MQTT_RELAY`: Activación remota de relé

#### Intento de Acceso Fallido
```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "message_id": 130,
  "device": "DeviceName",
  "serial": "SWATID_XXXXXXXX",
  "event_type": "FAILED_ACCESS",
  "code_type": "PIN",
  "code_value": "9999",
  "reason": "INVALID_CODE",
  "failed_attempts": 2,
  "max_attempts": 3,
  "keyboard_id": 1,
  "keyboard_name": "WIEGAND1"
}
```

**Razones**:
- `INVALID_CODE`: Código no válido
- `BLOCKED`: Acceso bloqueado
- `REMOTE_DENIED`: Denegado remotamente
- `MQTT_PUBLISH_FAILED`: Error de comunicación

#### Error del Sistema
```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "message_id": 131,
  "device": "DeviceName",
  "serial": "SWATID_XXXXXXXX",
  "error_code": 6,
  "description": "Acceso bloqueado tras 3 intentos fallidos"
}
```

#### Respuesta a Comando
```json
{
  "timestamp": "2025-06-15T10:30:00+01:00",
  "response_id": 132,
  "message_id": 123,
  "device": "DeviceName",
  "serial": "SWATID_XXXXXXXX",
  "response_type": 0,
  "response_info": "relay 1 activated",
  "relay": 1
}
```

#### Keepalive
```json
{
  "status": "online",
  "uptime": 3600000
}
```

## Gestión de Conexión

### 🔄 Reconexión Automática
- **Intervalo**: 5 segundos
- **Condiciones**: Desconexión detectada
- **Reintentos**: Infinitos
- **Logging**: Estado de conexión

### 📊 Monitoreo de Estado
- **Verificación**: Cada minuto
- **Keepalive**: Envío automático
- **Timeout**: 5 minutos sin respuesta
- **Acción**: Reinicio del sistema

### 🚨 Manejo de Errores
- **Códigos MQTT**: Interpretación completa
- **Logging**: Errores detallados
- **Recuperación**: Automática
- **Notificación**: Eventos críticos

## Suscripciones

### 📡 Tópicos Suscritos
El dispositivo se suscribe automáticamente a:
```
swatidhome/command/[SERIAL]/#
```

**Incluye**:
- `/relay`: Activación de relés
- `/info`: Solicitudes de información
- `/system`: Comandos de sistema
- `/security`: Comandos de seguridad
- `/access`: Validaciones de acceso
- `/granted`: Respuestas de validación

### 🔔 Procesamiento de Mensajes
- **Callback**: Función dedicada
- **Parsing**: JSON automático
- **Validación**: Estructura y contenido
- **Routing**: Por tipo de mensaje

## Optimizaciones

### ⚡ Rendimiento
- **Buffer**: 2048 bytes
- **QoS**: 0 para máxima velocidad
- **Compresión**: JSON compacto
- **Batching**: Múltiples mensajes

### 💾 Persistencia
- **Retain**: No utilizado
- **Durabilidad**: No requerida
- **Recovery**: Reconexión automática
- **State**: Mantenido en memoria

### 🔒 Seguridad
- **Autenticación**: Username/Password
- **Autorización**: Por tópico
- **Validación**: Estructura de mensajes
- **Sanitización**: Datos de entrada

## Integración

### 🐍 Python
```python
import paho.mqtt.client as mqtt
import json

def on_connect(client, userdata, flags, rc):
    client.subscribe("swatidhome/command/+/#")

def on_message(client, userdata, msg):
    data = json.loads(msg.payload.decode())
    # Procesar mensaje

client = mqtt.Client()
client.username_pw_set("swatidhome", "Swatid2025!")
client.on_connect = on_connect
client.on_message = on_message
client.connect("188.245.213.181", 1883, 60)
client.loop_forever()
```

### 🟨 Node.js
```javascript
const mqtt = require('mqtt');
const client = mqtt.connect('mqtt://188.245.213.181:1883', {
  username: 'swatidhome',
  password: 'Swatid2025!'
});

client.on('connect', () => {
  client.subscribe('swatidhome/command/+/#');
});

client.on('message', (topic, message) => {
  const data = JSON.parse(message.toString());
  // Procesar mensaje
});
```

### 🔧 C++
```cpp
#include <PubSubClient.h>

WiFiClient espClient;
PubSubClient client(espClient);

void callback(char* topic, byte* payload, unsigned int length) {
  // Procesar mensaje
}

void setup() {
  client.setServer("188.245.213.181", 1883);
  client.setCallback(callback);
  client.connect("ESP32Client", "swatidhome", "Swatid2025!");
  client.subscribe("swatidhome/command/+/#");
}
```

---

**Última actualización**: Junio 2025  
**Versión**: 1.0  
**Compatibilidad**: Firmware 1.7.0+
