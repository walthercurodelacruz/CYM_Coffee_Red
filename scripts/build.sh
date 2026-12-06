#!/usr/bin/env bash
# CYM_Coffee_Red build dispatcher — NM-CYD-C5 (+ NM-RF-HAT) only.
# Usage: scripts/build.sh [nm-cyd-c5] [fullclean]
#
# Requires IDF to be sourced before calling:
#   . /opt/esp/idf/export.sh

set -euo pipefail

BOARD="${1:-nm-cyd-c5}"
ACTION="${2:-build}"   # "build" or "fullclean"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -z "${IDF_PATH:-}" ]; then
    echo ""
    echo "ERROR: IDF_PATH is not set."
    echo "Run first:  . /opt/esp/idf/export.sh"
    echo ""
    exit 1
fi

case "$BOARD" in
    nm-cyd-c5)
        SOC_DIR="$REPO_ROOT/ESP32C5"
        TARGET="esp32c5"
        BUILD_DIR="build_nm-cyd-c5"
        SDKCONFIG_DEFAULTS="sdkconfig.defaults;sdkconfig.defaults.nm-cyd-c5"
        ;;
    *)
        echo ""
        echo "ERROR: Board '$BOARD' is not supported in CYM_Coffee_Red."
        echo "CYM_Coffee_Red focuses exclusively on: nm-cyd-c5 (NM-CYD-C5 + NM-RF-HAT)."
        echo "For any other board, please use the upstream base project or Bruce:"
        echo "  CYM Upstream: https://github.com/JimGat/CYM  (https://jimgat.github.io/CYM/)"
        echo "  Bruce:        https://github.com/pr3y/Bruce"
        echo ""
        exit 1
        ;;
esac

cd "$SOC_DIR"

IFS=';' read -ra DEFAULTS_FILES <<< "$SDKCONFIG_DEFAULTS"
for f in "${DEFAULTS_FILES[@]}"; do
    if [ ! -f "$f" ]; then
        echo "ERROR: Missing sdkconfig defaults file: $SOC_DIR/$f"
        exit 1
    fi
done

if [ "$ACTION" = "fullclean" ]; then
    echo "--- Full clean: $BUILD_DIR ---"
    idf.py -B "$BUILD_DIR" fullclean
    echo ""
    echo "=== Clean complete: $BOARD ==="
    exit 0
fi

idf.py \
    -B "$BUILD_DIR" \
    -DIDF_TARGET="$TARGET" \
    -DSDKCONFIG="$BUILD_DIR/sdkconfig" \
    -DSDKCONFIG_DEFAULTS="$SDKCONFIG_DEFAULTS" \
    build

echo ""
echo "=== Build complete: $BOARD ==="
echo ""
