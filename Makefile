# CYM Multi-Board Build System
# Wraps idf.py with isolated build directories and board-specific sdkconfig chains.
#
# Usage:
#   make nm-cyd-c5          Build for NM-CYD-C5 (primary, default)
#   make ws-c5-28           Build for Waveshare ESP32-C5-Touch-LCD-2.8
#   make ws-c5-35           Build for Waveshare ESP32-C5-Touch-LCD-3.5
#   make cyd-2432s028       Build for ESP32-2432S028 (Classic CYD)
#   make all-boards         Build all 4 supported boards in CYM_Coffee_Red
#
# For other boards (Pancake-C5, CYD-2432S028-L, HackerBox CYD, Hosyond S3,
# WS-S3-5B), use the upstream base project: https://github.com/JimGat/CYM
#
# Each board gets its own isolated build directory inside the SoC source dir.
# All boards require IDF to be sourced first (or run inside espressif/idf:release-v6.0):
#   . /opt/esp/idf/export.sh

.PHONY: all all-boards help \
        nm-cyd-c5 ws-c5-28 ws-c5-35 \
        cyd-2432s028 cyd2usb \
        clean-nm-cyd-c5 clean-ws-c5-28 clean-ws-c5-35 \
        clean-cyd-2432s028

all: nm-cyd-c5

# ── CI verification: build the 4 boards supported in CYM_Coffee_Red ──────────
# Fail fast on the first broken board.

all-boards: nm-cyd-c5 ws-c5-28 ws-c5-35 cyd-2432s028
	@echo ""
	@echo "=== all-boards complete: NM-CYD-C5, WS-C5-28, WS-C5-35, CYD-2432S028 all built ==="
	@echo ""

# ── ESP32-C5 boards ──────────────────────────────────────────────────────────

nm-cyd-c5:
	@scripts/build.sh nm-cyd-c5

ws-c5-28:
	@scripts/build.sh ws-c5-28

ws-c5-35:
	@scripts/build.sh ws-c5-35

clean-nm-cyd-c5:
	@scripts/build.sh nm-cyd-c5 fullclean

clean-ws-c5-28:
	@scripts/build.sh ws-c5-28 fullclean

clean-ws-c5-35:
	@scripts/build.sh ws-c5-35 fullclean

# ── ESP32 boards ─────────────────────────────────────────────────────────────

cyd-2432s028:
	@scripts/build.sh cyd-2432s028

# Alias — cyd2usb was the old internal name, keep it working
cyd2usb: cyd-2432s028

clean-cyd-2432s028:
	@scripts/build.sh cyd-2432s028 fullclean

# ── Help ─────────────────────────────────────────────────────────────────────

help:
	@echo ""
	@echo "CYM_Coffee_Red Multi-Board Build"
	@echo ""
	@echo "  ESP32-C5 boards:"
	@echo "    make nm-cyd-c5         NM-CYD-C5 (primary, WiFi 6 + NM-RF-HAT)"
	@echo "    make ws-c5-28          Waveshare ESP32-C5-Touch-LCD-2.8"
	@echo "    make ws-c5-35          Waveshare ESP32-C5-Touch-LCD-3.5"
	@echo ""
	@echo "  ESP32 boards:"
	@echo "    make cyd-2432s028      ESP32-2432S028 (Classic CYD, dual-core)"
	@echo ""
	@echo "  Verification:"
	@echo "    make all-boards        Build all 4 supported boards -- fails fast on any break"
	@echo ""
	@echo "  Clean:"
	@echo "    make clean-<board>     Full clean for a specific board's build dir"
	@echo ""
	@echo "  Other boards (Pancake-C5, CYD-2432S028-L, HackerBox, Hosyond S3, WS-S3-5B):"
	@echo "    Use the upstream base project: https://github.com/JimGat/CYM"
	@echo ""
