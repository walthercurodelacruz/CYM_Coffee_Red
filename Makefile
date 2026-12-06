# CYM_Coffee_Red Build System (NM-CYD-C5 only)
#
# Usage:
#   make                    Build for NM-CYD-C5 (default)
#   make nm-cyd-c5          Build for NM-CYD-C5 (+ NM-RF-HAT)
#   make clean-nm-cyd-c5    Full clean for NM-CYD-C5 build dir
#
# CYM_Coffee_Red focuses exclusively on NM-CYD-C5.
# For any other board, use the upstream project (https://github.com/JimGat/CYM)
# or Bruce (https://github.com/pr3y/Bruce).
#
# Requires ESP-IDF 6.0 to be sourced first (or run inside espressif/idf:release-v6.0):
#   . /opt/esp/idf/export.sh

.PHONY: all nm-cyd-c5 clean-nm-cyd-c5 help

all: nm-cyd-c5

nm-cyd-c5:
	@scripts/build.sh nm-cyd-c5

clean-nm-cyd-c5:
	@scripts/build.sh nm-cyd-c5 fullclean

help:
	@echo ""
	@echo "CYM_Coffee_Red Build (NM-CYD-C5 + NM-RF-HAT)"
	@echo ""
	@echo "  make nm-cyd-c5         Build firmware for NM-CYD-C5"
	@echo "  make clean-nm-cyd-c5   Full clean for NM-CYD-C5 build dir"
	@echo ""
	@echo "  Other boards: use upstream JimGat/CYM or Bruce."
	@echo ""
