#!/bin/bash

set -e

# fastboot flash --slot=all dtbo      crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img
# fastboot flash --slot=all vbmeta    crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img
# fastboot flash --slot=all recovery  crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img

DTBO="crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img"
VBMETA="crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img"
RECOVERY="crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img"

for slot in a b; do
    echo "===== FLASHING SLOT $slot ====="

    fastboot flash "dtbo_$slot" "$DTBO"
    fastboot flash "vbmeta_$slot" "$VBMETA"
    fastboot flash "recovery_$slot" "$RECOVERY"
done

echo "All images flashed successfully."
