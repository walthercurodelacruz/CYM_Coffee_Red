<p align="center">
  <img src="docs/assets/coffee_red_logo.png" alt="CYM_Coffee_Red Logo" width="380"/>
</p>

<h1 align="center">CYM_Coffee_Red — Cheap Yellow Monster (Edición C5 + RF-HAT)</h1>

<p align="center">
  <b>v3.0.37</b> · Toolkit portátil de seguridad Wi-Fi 6, BLE 5, Wardriving GPS, IEEE 802.15.4 y Sub-GHz / NFC / IR
</p>

<p align="center">
  🌐 <b>Idioma:</b> <b>Español (por defecto)</b> · <a href="README.en.md">English</a> · 📖 <a href="docs/GUIA_USUARIO_ES.md"><b>Guía completa de usuario en Español</b></a>
</p>

---

## ¿Qué es CYM_Coffee_Red?

**CYM_Coffee_Red** es el fork personalizado en [`walthercurodelacruz/CYM_Coffee_Red`](https://github.com/walthercurodelacruz/CYM_Coffee_Red) de **Cheap Yellow Monster (`JimGat/CYM`)**, optimizado para la placa **NM-CYD-C5 (*Colorful* + `NM-RF-HAT`)**.

* **Linaje del proyecto:** CYM nació originalmente inspirado en **Pancake** ([`C5Lab/pancake`](https://github.com/C5Lab/pancake), creado por **Janek**, **D3h420** y **OyczE**), pero divergió por completo en arquitectura sobre **ESP-IDF 6.0** y **LVGL 8.4**, ampliándose a múltiples placas ESP32-C5, ESP32 clásico y ESP32-S3 desde un único árbol de código fuente.
* **Enfoque de este fork:** simplificar la experiencia de campo en **NM-CYD-C5 + NM-RF-HAT**, limpiar código muerto, mejorar la documentación en español y mantener Web Flasher y CI dedicados. Ver progreso en [`COFFEE_RED_ROADMAP.md`](COFFEE_RED_ROADMAP.md).

---

## Capacidades Principales

| Área | Qué incluye |
|---|---|
| **Wi-Fi 6 (2.4 + 5 GHz)** | Scan & Attack (con detección MFP 802.11w), Deauth, Evil Twin, Portal Cautivo, Handshaker (PCAP/HCCAPX/PMKID + WPA-SEC), WiFi Observer & Karma, Channel Analyzer, WiFi Scope, ESP-NOW Scout, Deauth Monitor, Deauth Harvest, Pwn Detect, Hidden Camera, Drone Detect/Spoof. |
| **Bluetooth (BLE 5)** | BT Scan & Select, BT Observer, **BLE Spam** (8 modos incl. *Sour Apple*), **BLE Blaster** (+ refuerzo nRF24), Device Spoof, **BlueDuck** (teclado HID DuckyScript), **WhisperPair** (CVE-2025-36911 Fast Pair), HoneyPair, BLE MITM, GATT Walker + Saved Clones, AirTag/SmartTag/Tile (con *Ring*), BT Locator, BT Lookout, BLE PCAP, List Wizard. |
| **Wardriving & GPS** | Registro WiGLE CSV 1.6 (Wi-Fi 2.4/5 GHz + BLE), perfiles adaptativos por velocidad, *D-UCB channel bandit*, `fsync` seguro contra cortes de luz, waypoints GPX, soporte 115200/5 Hz y última posición persistida en NVS. |
| **NM-RF-HAT (DIP 1–6)** | **DIP 1 — CC1101:** captura/replay `.sub`, Band Scope, TPMS, Weather, POCSAG, Alarm, Z-Wave, Fox Hunt, Brute Force, Jammer.<br>**DIP 2 — nRF24L01+:** Ch Scan, Sniffer `.nrf24`, MouseJack, Futaba S-FHSS, Drone Scan, Fox Hunt, Jammer.<br>**DIP 3 — PN532:** lectura/dump MIFARE Classic y NTAG213/215/216 (`.nfc`).<br>**DIP 4 — IR:** captura/replay, TV-B-Gone, Universal, LED RMT, Jammer.<br>**DIP 5 — RF433 OOK:** captura/replay, OOK Scan, Fox Hunt, Jammer.<br>*(Activa solo un DIP 1–5 a la vez; DIP 6 corta alimentación de batería al HAT).* |
| **NFC/RFID BLE** | Gestor completo de **Chameleon Ultra** vía BLE (8 slots HF/LF, lectura, backups SD y clonado físico (*physical*) **Clone T5577** / **HID Prox** con verificación *read-back* tras retirar la tarjeta fuente — *remove the source*). |
| **IEEE 802.15.4** | **Zigbee Scout** y **OT Air Survey** nativos en ESP32-C5 (PAN IDs, RSSI locator, PCAPNG). |
| **Reloj Off-Grid (Radioafición)** | **Universal Clock** (*v3.0.0* — Off-grid amateur radio): **AP NTP** (`NTP server`), **Client NTP** (`NTP client`) y **Display Only**, con **Maidenhead** grid square de 6 caracteres para operación **off-grid** (**FT4** / **FT8**). Stratum 1 por **UART RMC** GPS (sin **PPS**; *not a guaranteed sub-50-ms* accuracy) o RTC **PCF85063A** (deriva máx. ~`4.32 seconds/day`). |

> 📖 **¿No sabes qué botón pulsar o para qué sirve cada opción?** Revisa la [**Guía completa de usuario en Español (`docs/GUIA_USUARIO_ES.md`)**](docs/GUIA_USUARIO_ES.md).

---

## Hardware Soportado

**`CYM_Coffee_Red`** mantiene soporte únicamente para las siguientes **4 placas**:

| Placa | Target | Notas y estado |
|---|---|---|
| **NM-CYD-C5 (+ NM-RF-HAT)** | `nm-cyd-c5` | **Plataforma principal recomendada.** Wi-Fi 6 dual-band, BLE 5, 802.15.4, ST7789 + XPT2046, SD, GPS (`P5`), soporte completo de NM-RF-HAT. |
| **Waveshare ESP32-C5-Touch-LCD-2.8** | `ws-c5-28` | Wi-Fi 6, BLE 5, 802.15.4, táctil capacitivo CST3530, RTC PCF85063A, IMU, audio y batería vía CH32V003. |
| **Waveshare ESP32-C5-Touch-LCD-3.5** | `ws-c5-35` | Pantalla ST7796 3.5", táctil FT6336, CH32V006, AXP2101, RTC, **GPS RX** en `GPIO28`, Audio RTA y QR Decoder. |
| **Classic CYD** (`ESP32-2432S028R`) | `cyd-2432s028` | Dual-core ESP32 (2.4 GHz + BLE 4.2, sin 5 GHz ni 802.15.4). Soporta **external GPS** en JST P3 (`GPIO1` RX) y **Classic USB Debug**. |

> **¿Usas otra placa (`CYD-2432S028-L`, `HackerBox CYD`, `Hosyond ES3C35P`, `Pancake-C5`, `WS-S3-5B`, etc.)?**  
> Para todas las demás placas soportadas originalmente, dirígete al **proyecto base (`JimGat/CYM`)** del cual deriva este fork:  
> 🔗 **Repositorio base:** [`github.com/JimGat/CYM`](https://github.com/JimGat/CYM) · **Web Flasher upstream:** [`jimgat.github.io/CYM`](https://jimgat.github.io/CYM/)

---

## Instalación y Compilación Rápida

### 1. Flasheo por navegador (Web Flasher)
* **Web Flasher de este fork:** [`walthercurodelacruz.github.io/CYM_Coffee_Red`](https://walthercurodelacruz.github.io/CYM_Coffee_Red/) *(publicado desde la rama `gh-pages`; compatible con Chrome/Edge sobre HTTPS)*.
* **Otras placas (proyecto base):** [`jimgat.github.io/CYM`](https://jimgat.github.io/CYM/).

### 2. Compilar desde código fuente (ESP-IDF 6.0)
```bash
# Cargar entorno ESP-IDF 6.0 (o usar contenedor docker.io/espressif/idf:release-v6.0)
. /ruta/a/esp-idf/export.sh

# Compilar solo para NM-CYD-C5 (tu placa)
make nm-cyd-c5

# Verificar compilación de las 4 placas soportadas
make all-boards
```
Los binarios generados (`CYM-NM28C5.bin` y `CYM-NM28C5-full.bin` para flashear en `0x0000`) se exportan en `ESP32C5/binaries-esp32c5/`.

### 3. Preparar la microSD
Inserta una tarjeta microSD en FAT32 y en el dispositivo ejecuta:
**`Settings` → `SD Card` → `Validate & Provision`** (crea `/sdcard/lab/` sin borrar archivos existentes).

---

## Créditos y Uso Responsable

* **Autor de CYM:** **JimGat** · **Co-desarrollador:** **@birolt29** (orientación Landscape, optimizaciones DMA/PSRAM, FSD, carcasas oficiales).
* **Inspiración original (Pancake):** **Janek**, **D3h420**, **OyczE** ([`C5Lab/pancake`](https://github.com/C5Lab/pancake)).
* **Aviso legal:** Herramienta destinada exclusivamente a investigación inalámbrica, educación y auditorías autorizadas en redes y dispositivos propios. No operes funciones de *jamming* fuera de entornos RF aislados.
