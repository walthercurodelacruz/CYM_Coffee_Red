# Guía de Campo en Español — CYM_Coffee_Red (`NM-CYD-C5 + NM-RF-HAT`)

Guía práctica orientada a tu dispositivo (**NM-CYD-C5 Colorful + NM-RF-HAT**). Explica **dónde está cada opción en pantalla, para qué sirve, qué DIP/antena necesita y qué guarda en la microSD**.

---

## 1. Primeros pasos y controles físicos

### Puertos y antenas (NM-CYD-C5 + NM-RF-HAT)
* **USB-C:** alimenta, flashea y entrega consola serie (`115200 baud`).
* **Antena SMA lateral (junto al ESP32-C5):** antena Wi-Fi 6 (2.4 + 5 GHz) / BLE 5 / IEEE 802.15.4.
* **Antenas superiores del RF-HAT:** una para **CC1101 (Sub-GHz)** y otra para **nRF24L01+ (2.4 GHz)**.
* **Muelle inferior:** antena de **433 MHz** (módulo OOK/ASK dedicado).
* **Conector P5 (GPS UART):** para módulo GPS externo (`ATGM336H`, 9600 baud por defecto; configurable a 115200 / 5 Hz).
* **Botón `BOOT` (`GPIO28`):** despierta la pantalla desde el modo **Go Dark** (doble clic rápido o mantener pulsado 2 segundos).

### Interruptores DIP del NM-RF-HAT (parte inferior)
**Regla de oro:** activa **solo un DIP (1–5) a la vez**, porque los 5 módulos comparten las líneas `GPIO8` y `GPIO9`.

| DIP | Módulo | Antena / Elemento | Para qué sirve |
|---|---|---|---|
| **1** | **CC1101** | SMA Sub-GHz | Captura/replay Sub-GHz, Band Scope, TPMS, Weather, POCSAG, Z-Wave, Jammer |
| **2** | **nRF24L01+** | SMA 2.4 GHz | Escáner de canales 2.4 GHz, Sniffer, MouseJack, Futaba S-FHSS, Jammer / BLE Blaster RF |
| **3** | **PN532** | Bobina NFC integrada | Leer, dumpear, clonar y emular tarjetas HF (MIFARE Classic, NTAG213/215/216) |
| **4** | **Infrared** | Emisor + receptor IR | Capturar/reproducir mandos IR, TV-B-Gone, Universal Remote, LED RMT |
| **5** | **RF433 OOK** | Antena muelle inferior | Captura/replay OOK 433 MHz (controles/portones fijos), OOK Scan, Fox Hunt, Jammer |
| **6** | **Batería** | Interruptor de alimentación | Enciende o corta la alimentación desde batería al HAT |

### Primera configuración recomendada (3 pasos)
1. **Activar el RF-HAT:** entra a **`Settings` → `Hardware Options` → `NM-RF-HAT` → `Enable`**. Sin esto no aparecen los menús *Radio* ni *Infrared* (y *NFC/RFID* solo mostrará Chameleon).
2. **Preparar la microSD (FAT32):** entra a **`Settings` → `SD Card` → `Validate & Provision`**. Crea automáticamente todas las carpetas (`/sdcard/lab/...`) sin borrar tus archivos previos.
3. **Calibrar el táctil resistivo (XPT2046):** si los botones no responden exacto donde tocas, entra a **`Settings` → `Screen` → `Recalibrate Touch`** y usa la punta de una uña o stylus firme. El punto rojo muestra dónde detectó presión el panel.

---

## 2. Modos de menú: Modern vs Classic

En el primer arranque eliges entre **Modern** (agrupado por objetivo: *Attack*, *Defend*, *Recon & Scan*, *Tools & System*) o **Classic** (agrupado por radio: *WiFi*, *Bluetooth*, *Wardrive*, *Radio*, *Infrared*, *NFC/RFID*, *Settings*). Puedes cambiarlo en **`Settings` → `Screen` → `Home:`** y guardar.

> **Atajo útil:** al final de varios menús verás avisos legales o confirmaciones antes de transmitir. Tocar la barra superior te da acceso rápido a **‹ Back**, **Home** y estado de GPS/hora.

---

## 3. Wi-Fi (2.4 GHz y 5 GHz)

| Opción en pantalla | Qué hace realmente | Requiere / Notas |
|---|---|---|
| **Scan & Attack** | Escanea redes Wi-Fi cercanas y muestra su seguridad con colores MFP (verde = protegida 802.11w, amarillo = opcional, rojo = vulnerable a deauth). Al elegir una red puedes lanzar **Deauth**, **Evil Twin**, **Captive Portal**, **Handshake Capture** o **ARP Poisoning**. | Guarda capturas en `/sdcard/lab/handshakes/`. |
| **WiFi Attacks** | Ataques globales sin elegir un único AP previo: **Blackout** (Evil Twin/deauth masivo), **Handshaker** (caza automática de handshakes 4-way y PMKID en 2.4+5 GHz), **Portal** (portal cautivo genérico) y **Sniffer dog** (monitor rápido). | Credenciales del portal se ven en *Settings → Captured Data*. |
| **WiFi Observer** | Sniffer promiscuo que lista APs junto con sus clientes conectados y *Probe Requests* que buscan los móviles. Incluye botón **Karma** para levantar un Evil Twin con el SSID que pide un cliente. | Permite saltar directo a deauth dirigido sobre un cliente. |
| **Channel Analyzer** | Mapa gráfico ancho de ocupación de canales Wi-Fi (2.4 + 5 GHz) agrupando SSIDs por color. Arrastra con el dedo para pausar el desplazamiento. | Pasivo, solo lectura. |
| **WiFi Scope** | Cascada (*waterfall*) de nivel RSSI por canal en tiempo real (13 canales en 2.4 GHz o 25 en 5 GHz). Útil para localizar fuentes de señal o interferencias. | Pasivo, solo lectura. |
| **WiFi Capture** | Selecciona un AP y graba sus tramas Wi-Fi directamente a archivo `.pcap` en la microSD. | Requiere microSD. |
| **ESP-NOW Scout** | Descubre dispositivos ESP32 usando el protocolo **ESP-NOW** (canales 1–13), muestra su MAC, RSSI y contenido en texto/hex; permite descifrar unicast si cargas claves LMK en `/sdcard/lab/espnow/profiles.json`. | Exporta logs `.txt`/`.json` a SD. |
| **Passive Log** | Visor de dispositivos Wi-Fi/BLE registrados pasivamente en sesiones anteriores. | Lee desde SD/memoria. |
| **Drone Stuff (`Drone Detect` / `Drone Spoof`)** | **Detect:** escanea balizas Remote ID (ASTM F3411 / DJI) en Wi-Fi y BLE mostrando serial, operador, altitud y GPS. **Spoof:** emite una baliza sintética configurable para pruebas de laboratorio. | Dual-mode Wi-Fi + BLE. |
| **Deauth Client** | Descubre de forma pasiva qué clientes están conectados a qué AP cercano, sin inyectar paquetes. | Útil para reconocimiento previo. |

---

## 4. Bluetooth (BLE 5)

| Opción en pantalla | Qué hace realmente | Notas importantes |
|---|---|---|
| **BT Scan & Select** | Escaneo activo BLE. Muestra nombre, fabricante (vía `ouilist.bin`), RSSI y etiqueta `[M]` (Matter) o `[FP]` (Fast Pair). Al elegir un dispositivo abre acciones dirigidas: **BT Locator**, **GATT Walker**, **Add to BT Lookout**, **Device Spoof** y **BLE Disconnect**. | Permite guardar listas `btsc_*.json` con GPS. |
| **BT Observer** | Escaneo BLE seguido de **GATT Walker automático** en todos los dispositivos encontrados, decodificando Company IDs, URIs, servicios y características. | Guarda JSON detallado en SD. |
| **BT Attacks → `BLE Spam`** | **Inunda el aire cada 100 ms con popups falsos** rotando MAC aleatoria en cada paquete. Tiene **8 modos**: *Apple Prox. Pair*, *Samsung Fast Connect*, *Google Fast Pair*, *Windows Swift Pair*, *All Platforms*, *AirTag*, *SmartTag* y **`Sour Apple (iOS Popups)`**. Busca saturar la pantalla del teléfono objetivo hasta forzar apagar su Bluetooth. | En iOS 17.2+ / Android actuales el OS limita la frecuencia de popups. |
| **BT Attacks → `BLE Blaster`** | Inunda los **3 canales de publicidad BLE (37, 38 y 39)** con ráfagas de paquetes mínimos `ADV_NONCONN_IND` y MAC aleatoria cada 500 ms. Si tienes el **nRF24 activado (DIP 2)**, suma barrido RF físico simultáneo sobre esas 3 frecuencias. | Sin DIP 2 solo usa el radio BLE del C5. |
| **BT Attacks → `Device Spoof`** | Clona la MAC y el nombre de un dispositivo (desde `/sdcard/lab/bluetooth/spooflist.csv`, creado en UI o preseleccionado desde *BT Scan & Select*). | — |
| **BT Attacks → `BlueDuck`** | Emulador de **teclado Bluetooth HID** que ejecuta scripts DuckyScript (`.duck` en `/sdcard/lab/ble/blueduck/scripts/`) tras emparejarse con el móvil o PC. Soporta 9 identidades (*Wireless Keyboard*, *AirPods*, *Watch*, etc.) y modo *HUMAN_MODE*. | Incluye 13 scripts de ejemplo en `resources/`. |
| **BT Attacks → `WhisperPair`** | Explota **CVE-2025-36911** en auriculares/accesorios **Google Fast Pair** vulnerables para forzar emparejamiento sin autorización (*Detect / Probe / Exploit*). | Etiqueta objetivos como `[FP]`. |
| **BT Attacks → `BLE MITM` (`Notify Logger`)** | Se conecta a un dispositivo BLE objetivo y registra lecturas, escrituras y notificaciones GATT en vivo. | — |
| **AirTag Scan** | Escáner dedicado de rastreadores (**Apple AirTag**, **Samsung SmartTag**, **Tile**). En AirTags permite pulsar **Ring** para hacerlo sonar. | — |
| **BT Locator** | Rastreador por intensidad de señal (RSSI cada 10 s); si tienes vibrador en `GPIO26`, vibra más fuerte cuanto más cerca estás. | — |
| **BT Lookout** | Vigilancia continua por lista de MACs o grupos de fabricantes (**OUI Groups**). Dispara alerta en pantalla y vibración cuando detecta un objetivo. | — |
| **BLE PCAP / BLE Targeted** | Graban tramas de publicidad BLE en formato **PCAPNG (Kismet)** a la microSD (todo el aire o filtrado a un único dispositivo). | Requiere microSD. |
| **HoneyPair** | Señuelo pasivo (*honeypot*) BLE que rota 9 perfiles de dispositivos cada 5 minutos y registra qué teléfonos intentan emparejarse con él. | Logs JSONL en SD. |
| **List Wizard** | Compara hasta 4 escaneos guardados (`btsc_*.json`) para hallar dispositivos **únicos** de un lugar o **comunes** entre varias ubicaciones. | Muy útil para contra-vigilancia. |
| **Saved Clones** | Navegador de perfiles GATT completos capturados previamente por *GATT Walker*. | — |

---

## 5. Detect & Defend (Defensa pasiva)

Agrupa detectores pasivos para identificar ataques o dispositivos sospechosos a tu alrededor:
* **Deauth Mon.:** detecta ataques clásicos de desautenticación Wi-Fi en curso.
* **Wi-Fi Defense → `Pwn Detect` / `Deauth Harvest` / `Hidden Camera`:** detectan actividad estilo Pwnagotchi, recolección de handshakes por *deauth/association-sweep* y cámaras ocultas por OUI/SSID (con modo *fox-hunt*).
* **BT Defense → `BLE Spam Detect` / `Flipper Detect` / `Anti-Stalk` / `Skimmer Detect` / `Meshtastic`:** detectan ráfagas de BLE Spam (como *Sour Apple*), presencia de Flipper Zero, rastreadores (*Find My/SmartTag/DULT*), módulos seriales/skimmers y radios LoRa Meshtastic.
* *(Nota: los tiles atenuados en gris son funciones marcadas como "Coming Soon" aún no implementadas).*

---

## 6. Wardriving e IoT/OT

* **Wardrive (`Start Wardrive` / `Options` / `Manage Data`):** registra redes **Wi-Fi (2.4 y 5 GHz)** y/o **BLE** con coordenadas **GPS** en formato **WiGLE CSV 1.6** (+ `.pcap` opcional). Soporta perfiles adaptativos según velocidad (quieto/caminando/en coche), rotación de archivos segura contra cortes de energía (`fsync`), botones de **Mark** para waypoints GPX y subida directa a WiGLE/WDG Wars.
* **IOT/OT → `Zigbee Scout` / `OT Air Survey`:** usa el radio nativo **IEEE 802.15.4** del ESP32-C5 para descubrir redes **Zigbee / Thread / WirelessHART**, inspeccionar PAN IDs, localizar señales por RSSI y guardar capturas `PCAPNG` en `/sdcard/lab/zigbee/`.

---

## 7. Radio (`NM-RF-HAT`), Infrared y NFC/RFID

> Recuerda activar el **DIP switch correspondiente** antes de entrar y usar un solo DIP a la vez.

### `Radio` → `CC1101 Sub-GHz` (**DIP 1**)
* **HW Test:** verifica comunicación SPI y muestra `PARTNUM/VERSION` y calibración de frecuencia (PPM).
* **Band Scope:** analizador espectral visual con marcador de frecuencia alrededor de 315 / 433.92 MHz.
* **Capture RAW / Replay RAW / Saved Files:** graba señales Sub-GHz y las guarda/reproduce en formato `.sub` compatible con Flipper Zero.
* **Decode Proto:** decodificador de protocolos comunes OOK/ASK.
* **TPMS Tires / Weather Stn / POCSAG Pager / Alarm Sensor / Z-Wave Scout:** receptores especializados para sensores de presión de neumáticos, estaciones meteorológicas, buscapersonas POCSAG, sensores de alarma y tramas Z-Wave.
* **RF Wardrive / Fox Hunt / Brute Force / Jammer:** *wardriving* Sub-GHz con GPS, rastreo de señal, fuerza bruta de códigos fijos y generador de interferencia *(usar solo en entorno aislado/jaula RF)*.

### `Radio` → `nRF24 2.4GHz` (**DIP 2**)
* **HW Test / Ch Scan:** prueba el módulo y grafica actividad en los 126 canales de 2.4 GHz.
* **Sniffer / Saved Files:** captura tramas en formato `.nrf24` compatible con Flipper.
* **MouseJack / Kb Inject / GamePad / Futaba S-FHSS / Drone Scan / Fox Hunt / Jammer:** pruebas con periféricos 2.4 GHz propietarios, escaneo/jamming de canales S-FHSS/BLE/BT/Wi-Fi.

### `Radio` → `RF433 OOK/ASK` (**DIP 5**)
* **Capture / Replay / OOK Scan / Fox Hunt / LBK Test / Jammer:** captura y reproducción directa por el módulo dedicado de 433 MHz (usa la antena de muelle inferior).

### `Infrared` (**DIP 4**)
* **Capture / Replay / Edit Files:** graba y reproduce controles remotos IR (`.ir` estilo Flipper en `/sdcard/lab/infrared/`).
* **TV-B-Gone:** secuencia automática de códigos de apagado de televisores.
* **Universal / LED RMT:** mandos universales y control de tiras LED RGB por IR.
* **Jammer:** emisión continua IR para bloquear receptores cercanos.

### `NFC / RFID Hub`
* **PN532 NFC (**DIP 3**):** lectura de UID/SAK/ATQA, dump completo de **MIFARE Classic** (usando diccionario `/sdcard/lab/rfid/keys/mf_keys.dic`) y **NTAG213/215/216**, clonado/escritura y guardado en formato Flipper `.nfc`.
* **Chameleon Ultra (vía BLE, no necesita DIP):** se conecta inalámbricamente a un **Chameleon Ultra** cercano para gestionar sus 8 slots HF/LF, leer tarjetas, clonar **T5577 / HID Prox** y guardar backups en la microSD.

---

## 8. Clock Off-Grid y Settings

### `Clock` (Reloj Off-Grid para Radioafición)
* **Display Only:** reloj offline sin encender Wi-Fi.
* **AP NTP:** crea una red Wi-Fi propia y sirve hora UTC como **servidor NTP Stratum 1 (vía GPS UART NMEA)** para ordenadores portátiles en campo (ej. FT4/FT8), mostrando tu **Maidenhead Grid Square de 6 caracteres**.
* **Client NTP:** sincroniza por Internet cuando hay Wi-Fi disponible (el GPS válido siempre tiene prioridad).

### `Settings`
* **Captured Data:** consulta contraseñas de *Evil Twin*, datos de *Portal* y *Handshakes* guardados.
* **Timing:** ajusta tiempos de escaneo Wi-Fi por canal (min/max ms), duración de escaneo BT y timeout de conexión GATT.
* **Screen:** brillo, tiempo de apagado de pantalla, **orientación (Portrait / Landscape)**, layout **Modern / Classic** y **Recalibrate Touch**.
* **SD Card:** *Validate & Provision*, espacio libre, explorador de archivos, crear/borrar carpetas, remontar y formatear.
* **GPS Info:** estado del fix, satélites, baudrate (`9600` / `115200 5 Hz`) y editor manual de posición de respaldo.
* **Hardware Options:** activar/desactivar **NM-RF-HAT**.
* **Data Transfer:** servidor web HTTP en modo AP o Cliente Wi-Fi para descargar archivos de la microSD desde el navegador, más subida de *wardrives* a WiGLE/WDG Wars.
* **Download Mode / Vibrator Test:** reinicio a modo bootloader y prueba de motor háptico (`GPIO26`, si está instalado).
