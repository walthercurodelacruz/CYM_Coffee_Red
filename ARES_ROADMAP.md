# CYM_Ares — Roadmap de Mejoras (`C5-rf-hat-colorful`)

Fork de **CYM (`JimGat/CYM`)** enfocado en **NM-CYD-C5 (Colorful) + NM-RF-HAT** (`walthercurodelacruz/CYM_Ares`).  
Este documento resume las 3 líneas fundamentales de mejora y el estado real de avance.

---

## 3 Mejoras Fundamentales

### 1. Documentación y Manual de Usuario en Español
- [x] Crear guía práctica de campo ([`docs/GUIA_USUARIO_ES.md`](docs/GUIA_USUARIO_ES.md)) organizada por los menús reales de la placa (`WiFi`, `Bluetooth`, `Detect & Defend`, `Wardrive`, `Radio / NM-RF-HAT`, `Infrared`, `NFC/RFID`, `Clock`, `Settings`).
- [x] Documentar por cada función: propósito, requisitos (antena, DIP switch 1–6, GPS, microSD) y archivos generados.
- [x] Resumir [`README.md`](README.md) en español por defecto y crear versión en inglés ([`README.en.md`](README.en.md)).

### 2. Web Flasher y CI/CD propios para `CYM_Ares` (`nm-cyd-c5`)
- [ ] Actualizar [`ESP32C5/docs/index.html`](ESP32C5/docs/index.html) (`REPO = "walthercurodelacruz/CYM_Ares"`) para que el Web Flasher descargue manifiestos y `.bin` desde este fork.
- [ ] Configurar workflow en `.github/workflows/` para compilar `scripts/build.sh nm-cyd-c5` en cada push/PR, correr tests portables y publicar en GitHub Pages.
- [ ] Empaquetar un `sd-card-pack.zip` unificado para inicializar la microSD sin confusión.

### 3. Firmware, `NM-RF-HAT` y Limpieza Arquitectónica
- [x] Enlazar repositorio local a `walthercurodelacruz/CYM_Ares` (`origin`) manteniendo `JimGat/CYM` como `upstream` (solo lectura).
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
