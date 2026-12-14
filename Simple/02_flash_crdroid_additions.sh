#!/bin/bash

fastboot flash --slot=all dtbo      crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img
fastboot flash --slot=all vbmeta    crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img
fastboot flash --slot=all recovery  crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img
