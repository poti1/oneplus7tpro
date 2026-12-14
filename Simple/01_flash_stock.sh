#!/bin/bash

fastboot -w

fastboot flash --slot=all abl           stock-images/abl.img
fastboot flash --slot=all aop           stock-images/aop.img
fastboot flash --slot=all bluetooth     stock-images/bluetooth.img
fastboot flash --slot=all boot          stock-images/boot.img
fastboot flash --slot=all cmnlib64      stock-images/cmnlib64.img
fastboot flash --slot=all cmnlib        stock-images/cmnlib.img
fastboot flash --slot=all devcfg        stock-images/devcfg.img
fastboot flash --slot=all dsp           stock-images/dsp.img
fastboot flash --slot=all dtbo          stock-images/dtbo.img
fastboot flash --slot=all hyp           stock-images/hyp.img
fastboot flash --slot=all imagefv       stock-images/imagefv.img
fastboot flash --slot=all keymaster     stock-images/keymaster.img
fastboot flash --slot=all LOGO          stock-images/LOGO.img
fastboot flash --slot=all modem         stock-images/modem.img
fastboot flash --slot=all multiimgoem   stock-images/multiimgoem.img
fastboot flash --slot=all odm           stock-images/odm.img
fastboot flash --slot=all oem_stanvbk   stock-images/oem_stanvbk.img
fastboot flash --slot=all opproduct     stock-images/opproduct.img
fastboot flash --slot=all product       stock-images/product.img
fastboot flash --slot=all qupfw         stock-images/qupfw.img
fastboot flash --slot=all recovery      stock-images/recovery.img
fastboot flash --slot=all storsec       stock-images/storsec.img
fastboot flash --slot=all system_ext    stock-images/system_ext.img
fastboot flash --slot=all system        stock-images/system.img
fastboot flash --slot=all tz            stock-images/tz.img
fastboot flash --slot=all uefisecapp    stock-images/uefisecapp.img
fastboot flash --slot=all vbmeta        stock-images/vbmeta.img
fastboot flash --slot=all vbmeta_system stock-images/vbmeta_system.img
fastboot flash --slot=all vendor        stock-images/vendor.img
fastboot flash --slot=all xbl_config    stock-images/xbl_config.img
fastboot flash --slot=all xbl           stock-images/xbl.img

