<p align="center">
  <img src="docs/assets/coffee_red_logo.png" alt="CYM_Coffee_Red Logo" width="380"/>
</p>

<h1 align="center">CYM_Coffee_Red — Cheap Yellow Monster (C5 + RF-HAT Edition)</h1>

<p align="center">
  <b>v3.0.38</b> · Portable Wi-Fi 6, BLE 5, GPS Wardriving, IEEE 802.15.4 &amp; Sub-GHz / NFC / IR security toolkit
</p>

<p align="center">
  🌐 <b>Language:</b> <a href="README.md">Español (default)</a> · <b>English</b> · 📖 <a href="docs/GUIA_USUARIO_ES.md">User Guide (ES)</a>
</p>

---

## Overview

**CYM_Coffee_Red** is a customized fork at [`walthercurodelacruz/CYM_Coffee_Red`](https://github.com/walthercurodelacruz/CYM_Coffee_Red) of **Cheap Yellow Monster (`JimGat/CYM`)**, focused on the **NM-CYD-C5 (*Colorful* + `NM-RF-HAT`)** hardware stack.

* **Project lineage:** CYM started inspired by **Pancake** ([`C5Lab/pancake`](https://github.com/C5Lab/pancake) by **Janek**, **D3h420**, and **OyczE**), then evolved into a standalone **ESP-IDF 6.0 + LVGL 8.4** multi-SoC firmware spanning ESP32-C5, Classic ESP32, and ESP32-S3 from one shared source tree.
* **Fork focus:** streamline field operation on **NM-CYD-C5 + NM-RF-HAT**, clean up dead/zombie code, provide clear Spanish documentation, and run dedicated Web Flasher / CI workflows. Progress is tracked in [`COFFEE_RED_ROADMAP.md`](COFFEE_RED_ROADMAP.md).

* **Web Flasher:** [`walthercurodelacruz.github.io/CYM_Coffee_Red`](https://walthercurodelacruz.github.io/CYM_Coffee_Red/) *(Chrome/Edge over HTTPS)*.

---

## Core Feature Summary

| Domain | Capabilities |
|---|---|
| **Wi-Fi 6 (2.4 + 5 GHz)** | Scan & Attack (802.11w MFP color-coding), Deauth, Evil Twin, Captive Portal, Handshaker (PCAP/HCCAPX/PMKID + WPA-SEC), WiFi Observer & Karma, Channel Analyzer, WiFi Scope, ESP-NOW Scout, Deauth Monitor, Deauth Harvest, Pwn Detect, Hidden Camera, Drone Detect/Spoof. |
| **Bluetooth (BLE 5)** | BT Scan & Select, BT Observer, **BLE Spam** (8 modes incl. *Sour Apple*), **BLE Blaster** (+ optional nRF24 RF jam), Device Spoof, **BlueDuck** (BLE HID DuckyScript injector), **WhisperPair** (CVE-2025-36911 Fast Pair), HoneyPair, BLE MITM, GATT Walker + Saved Clones, AirTag/SmartTag/Tile (*Ring* on AirTag), BT Locator, BT Lookout, BLE PCAP, List Wizard. |
| **Wardriving & GPS** | WiGLE CSV 1.6 (Wi-Fi 2.4/5 GHz + BLE), speed-adaptive profiles, D-UCB channel bandit, power-cut safe `fsync`, GPX waypoints, 115200 / 5 Hz opt-in, NVS last-known position. |
| **NM-RF-HAT (DIP 1–6)** | **DIP 1 — CC1101:** `.sub` capture/replay, Band Scope, TPMS, Weather, POCSAG, Alarm, Z-Wave, Fox Hunt, Brute Force, Jammer.<br>**DIP 2 — nRF24L01+:** Ch Scan, `.nrf24` Sniffer, MouseJack, Futaba S-FHSS, Drone Scan, Fox Hunt, Jammer.<br>**DIP 3 — PN532:** MIFARE Classic & NTAG213/215/216 `.nfc` read/dump.<br>**DIP 4 — IR:** capture/replay, TV-B-Gone, Universal Remote, LED RMT, Jammer.<br>**DIP 5 — RF433 OOK:** capture/replay, OOK Scan, Fox Hunt, Jammer.<br>*(Enable only one DIP 1–5 at a time; DIP 6 is the HAT battery switch).* |
| **NFC / RFID via BLE** | **Chameleon Ultra** hub over BLE (8 HF/LF slots, card read, SD backups, and physical **Clone T5577** / **HID Prox** workflows with post-write read-back). |
| **IEEE 802.15.4** | Native ESP32-C5 **Zigbee Scout** & **OT Air Survey** (PAN discovery, RSSI locator, PCAPNG). |
| **Off-Grid Clock** | **Universal Clock** (*v3.0.0* — **AP NTP** server, **Client NTP**, **Display Only**), 6-char **Maidenhead** grid square for **off-grid** amateur radio (**FT4** / **FT8**), **UART RMC** GPS Stratum-1 or **PCF85063A** RTC (~4.32 s/day max drift; no PPS). |

---

## Supported Hardware

**`CYM_Coffee_Red`** maintains support exclusively for the following **4 boards**:

| Board | Target ID | Status |
|---|---|---|
| **NM-CYD-C5 (+ NM-RF-HAT)** | `nm-cyd-c5` | **Primary / preferred hardware** (full RF-HAT, Wi-Fi 6, BLE 5, 802.15.4, GPS). |
| **Waveshare ESP32-C5-Touch-LCD-2.8** | `ws-c5-28` | Supported (CST3530 capacitive touch, PCF85063A RTC, IMU, CH32V003 battery telemetry). |
| **Waveshare ESP32-C5-Touch-LCD-3.5** | `ws-c5-35` | Supported (ST7796, FT6336, CH32V006, AXP2101, GPIO28 GPS 9600 baud RX, Audio RTA, QR Decoder). |
| **Classic CYD** (`ESP32-2432S028R`) | `cyd-2432s028` | Supported (dual-core 2.4 GHz + BLE 4.2; external GPS on P3 UART expansion JST `GPIO1`; Classic USB Debug). |

> **Using another board (`CYD-2432S028-L`, `HackerBox CYD`, `Hosyond ES3C35P`, `Pancake-C5 DIY`, `WS-S3-5B`, etc.)?**  
> For all other boards, please use the **upstream base project (`JimGat/CYM`)** from which this fork derives:  
> 🔗 **Upstream Repository:** [`github.com/JimGat/CYM`](https://github.com/JimGat/CYM) · **Upstream Web Flasher:** [`jimgat.github.io/CYM`](https://jimgat.github.io/CYM/)

---

## Quick Build & Setup

```bash
# 1. Source ESP-IDF 6.0 (or use container docker.io/espressif/idf:release-v6.0)
. /path/to/esp-idf/export.sh

# 2. Build for NM-CYD-C5 (primary board)
make nm-cyd-c5

# 3. Verify all 4 supported boards
make all-boards
```

* Exported images (`CYM-NM28C5.bin` + `CYM-NM28C5-full.bin` at offset `0x0000`) are placed in `ESP32C5/binaries-esp32c5/`.
* On first boot, format a FAT32 microSD and run **`Settings` → `SD Card` → `Validate & Provision`**.

---

## Credits & Disclaimer

* **CYM Author:** **JimGat** · **Co-developer:** **@birolt29**
* **Original Inspiration (Pancake):** **Janek**, **D3h420**, **OyczE** ([`C5Lab/pancake`](https://github.com/C5Lab/pancake)).
* **Disclaimer:** For authorized security research, education, and testing on your own hardware/networks only. Never operate physical RF jammers outside an isolated RF environment.
