#!/bin/bash

set -euo pipefail

echo "===== VERIFY FASTBOOTD ====="
MODE="$(fastboot getvar is-userspace 2>&1)"
echo "$MODE"

if [[ "$MODE" != *"is-userspace: yes"* ]]; then
    echo "ERROR: Device is not in fastbootd. Aborting."
    exit 1
fi

cd stock-images

PARTITIONS=(
    abl aop bluetooth cmnlib64 cmnlib devcfg dsp hyp
    imagefv keymaster LOGO modem multiimgoem oem_stanvbk
    qupfw storsec tz uefisecapp xbl_config xbl
)

for p in "${PARTITIONS[@]}"; do
    echo
    echo "===== FLASHING $p ====="
    fastboot flash --slot=all "$p" "$p.img"
done

echo
echo "===== ALL FIRMWARE PARTITIONS FLASHED ====="
fastboot reboot recovery
