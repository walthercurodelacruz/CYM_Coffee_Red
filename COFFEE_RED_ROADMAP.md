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
- [ ] **Limpieza de UX/Menús:** unificar rutas repetidas (`Passive Log`, `Deauth Mon.`, `WiFi Observer`), fusionar `BLE PCAP`/`BLE Targeted` y ocultar tiles *Coming Soon* sin implementar.
- [ ] **Temas / Splash desde SD:** cargar gráficos de arranque desde `/sdcard/lab/theme/` sin recompilar el binario.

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
