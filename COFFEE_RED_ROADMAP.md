# CYM_Coffee_Red — Roadmap de Mejoras (`C5-rf-hat-colorful`)

Fork de **CYM (`JimGat/CYM`)** enfocado en **NM-CYD-C5 (Colorful) + NM-RF-HAT** (`walthercurodelacruz/CYM_Coffee_Red`).  
Este documento resume las 3 líneas fundamentales de mejora y el estado real de avance.

---

## 3 Mejoras Fundamentales

### 1. Documentación y Manual de Usuario en Español
- [x] Crear guía práctica de campo ([`docs/GUIA_USUARIO_ES.md`](docs/GUIA_USUARIO_ES.md)) organizada por los menús reales de la placa (`WiFi`, `Bluetooth`, `Detect & Defend`, `Wardrive`, `Radio / NM-RF-HAT`, `Infrared`, `NFC/RFID`, `Clock`, `Settings`).
- [x] Documentar por cada función: propósito, requisitos (antena, DIP switch 1–6, GPS, microSD) y archivos generados.
- [x] Resumir [`README.md`](README.md) en español por defecto y crear versión en inglés ([`README.en.md`](README.en.md)).

### 2. Web Flasher y Empaquetado para `CYM_Coffee_Red`
- [x] Actualizar [`ESP32C5/docs/index.html`](ESP32C5/docs/index.html) para usar dinámicamente el repositorio actual (`walthercurodelacruz/CYM_Coffee_Red`) y mostrar el logo oficial Coffee Red.
- [x] Publicar el Web Flasher estático en la rama `gh-pages` para GitHub Pages **sin** workflows de CI en `.github/workflows/` (evitando ejecuciones y fallos de compilación en GitHub Actions).
- [x] Centrar el soporte exclusivo del fork en la tarjeta principal **`nm-cyd-c5` (`NM-CYD-C5 + NM-RF-HAT`)**, retirando por completo el resto de placas (`ESP32/`, `ESP32S3/`, `ws-c5-28`, `ws-c5-35`, `pancake-c5`, etc.) y redirigiendo cualquier otra placa al proyecto base (`JimGat/CYM`) o `Bruce`.
- [ ] Empaquetar un `sd-card-pack.zip` unificado para inicializar la microSD sin confusión.

### 3. Firmware, `NM-RF-HAT` y Limpieza Arquitectónica
- [x] Enlazar repositorio local a `walthercurodelacruz/CYM_Coffee_Red` (`origin`) manteniendo `JimGat/CYM` como `upstream` (solo lectura).
- [x] **Limpieza inicial de código muerto / zombie:** eliminación de archivos huérfanos (`.DS_Store`, `main_placeholder.c`, stubs obsoletos de `ESP32S3/main/` y `ESP32/binaries-cyd2usb/`) y funciones/popups sin uso en `ESP32C5/main/main.c`.
- [ ] **RF-HAT Live Probe:** auto-detección en vivo de qué DIP switch (1–5) está activo (`CC1101`, `nRF24`, `PN532`) y aviso de colisiones en `GPIO8/GPIO9`.
- [ ] **CC1101 High-Band:** cablear `g_cc1101_highband` a NVS (`cc1101_hb`) y Settings UI.
- [ ] **Optimización hardware NM-CYD-C5:** PWM hardware en backlight (`GPIO25`), desacople PSRAM→SD / `spi_device_acquire_bus()` en `SPI2_HOST`, y migración de `RF433` TX/RX a RMT (48 símbolos).
- [x] **Limpieza de UX/Menús (`v3.0.40`):** menú de inicio único por dominios/radios, eliminación de rutas duplicadas (`Observer`, `Passive Log`, `Deauth Mon.`, `Clock`, `Handshake`, `WPA-SEC`, `Wardrive Upload`, `BT Locator`, `Drone Stuff`), nombres claros (`Auto Deauth`, `Custom Spoof` vs `Clone Target`, `All BLE PCAP` vs `Target PCAP`) y retiro de los 13 botones *Coming Soon* vacíos.
- [ ] **Temas / Splash desde SD:** cargar gráficos de arranque desde `/sdcard/lab/theme/` sin recompilar el binario.

---

## 4. Funciones Futuras Retiradas del Menú (Backlog de Implementación)

Las siguientes **13 funciones** estaban visibles como *stubs* (*"Coming Soon / Coming in next version"*) y fueron retiradas de la interfaz en `v3.0.40` para no confundir al usuario; quedan registradas aquí como mejoras futuras para `NM-CYD-C5 + NM-RF-HAT`:

### Wi-Fi Defense (`Detect & Defend → Wi-Fi Defense`)
- [ ] **Evil Twin Detect:** detección pasiva de puntos de acceso gemelos (mismo SSID con distinto BSSID/canal/seguridad o caída súbita de cifrado).
- [ ] **Beacon Flood Detect:** detección de ráfagas anómalas de tramas *Beacon* sintéticas (SSID spam).
- [ ] **Pineapple Detect:** heurística pasiva de patrones de respuesta *Karma/PineAP* ante *Probe Requests*.
- [ ] **Rogue ESP Detect:** identificación pasiva de dispositivos Espressif actuando como AP/inyector anómalo por OUI y patrones de tramas.
- [ ] **RF Jamming Detect (2.4 / 5 GHz):** detección de caída abrupta de piso de ruido / pérdida simultánea de balizas en banda Wi-Fi.

### Bluetooth Defense (`Detect & Defend → BT Defense`)
- [ ] **Smart Glasses Detect:** detección pasiva de anuncios/OUI BLE de gafas inteligentes con cámara (ej. Meta Ray-Ban / Luxottica).
- [ ] **Camera BLE Detect:** detección pasiva de cámaras de acción/ocultas por UUIDs y anuncios BLE de emparejamiento/control.

### RF-HAT Defense (`Detect & Defend → RF-HAT Defense`)
- [ ] **RF-Bug Sweep:** barrido combinado de potencia recibida (RSSI/RPD) en Sub-GHz (`CC1101`) y 2.4 GHz (`nRF24`) para localizar transmisores ocultos cercanos.
- [ ] **Sub-GHz Jam Detect:** alerta pasiva ante portadora continua prolongada en 315 / 433.92 / 868 / 915 MHz que bloquee mandos o sensores de alarma (`CC1101`).

### Radio 2.4 GHz (`Radio → nRF24 2.4GHz`)
- [ ] **MouseJack:** detección e inyección de paquetes HID sobre dongles inalámbricos 2.4 GHz propietarios vulnerables (no Bluetooth).
- [ ] **Kb Inject:** inyección de pulsaciones sobre teclados inalámbricos 2.4 GHz sin cifrado vía `nRF24L01+`.
- [ ] **Drone Scan (2.4 GHz RC):** detección y decodificación de protocolos de radiocontrol 2.4 GHz (`FlySky`, `DSMX`, etc.) mediante `nRF24L01+`.
- [ ] **GamePad:** sniffer/decodificador de mandos inalámbricos propietarios de 2.4 GHz.

---

## Registro Resumido de Cambios

| Fecha | Qué se hizo | Estado |
|---|---|---|
| 2026-12-04 | Enlace Git: `origin` → `CYM_Ares`, `upstream` → `JimGat/CYM` (`push` deshabilitado). | Hecho |
| 2026-12-04 | Limpieza de archivos zombie (`.DS_Store`, `ESP32/main/main_placeholder.c`, `ESP32S3/main/{main.c,lvgl_memory.*}`, `ESP32/binaries-cyd2usb/`) y código muerto en `ESP32C5/main/main.c` (-766 líneas netas). | Hecho |
| 2026-12-04 | Guía de usuario en español (`docs/GUIA_USUARIO_ES.md`), `README.md` resumido en español por defecto y `README.en.md` en inglés. | Hecho |
| 2026-12-04 | Renombre a `CYM_Coffee_Red`, integración de logo (`docs/assets/coffee_red_logo.png` y `ESP32C5/docs/coffee_red_logo.png`), Web Flasher dinámico. | Hecho |
| 2026-12-04 | Eliminación de workflows en `.github/workflows/` y creación de rama estática `gh-pages` para GitHub Pages sin CI. | Hecho |
| 2026-12-04 | Rediseño del Web Flasher con la estética de `walthercuro.com`, eliminación de canal `Dev`/elementos ajenos y logos PNG sin fondo. | Hecho |
| 2026-12-04 | Nuevo splash de arranque `CYM COFFEE RED` (`walthercuro` terminal card) y compilación de `nm-cyd-c5` (`V1.0`). | Hecho |
| 2026-12-04 | Acotado de soporte exclusivo a `nm-cyd-c5`, `ws-c5-28`, `ws-c5-35` y `cyd-2432s028`; redirección del resto de placas a `JimGat/CYM` y limpieza de binarios excluidos. | Hecho |
