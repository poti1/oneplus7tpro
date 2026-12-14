# OnePlus 7T Pro (`hotdog`) — crDroid 13.2 Clean Flash & Root

## Folder Layout

```
.
├── 01_flash_stock.sh
├── 02_flash_crdroid_additions.sh
├── crdroid-images/
│   ├── crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img
│   ├── crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img
│   ├── crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img
│   └── crDroidAndroid-17.0-20261207-hotdog-v13.2.zip
├── extra-images/
│   ├── Magisk-v31.1.apk
│   └── NikGapps-crdroid-official-arm64-17-20261126.zip
├── images/
│   └── <31 A12_all stock partition .img files>
└── Root/
    ├── KeyAttestation-v1.8.4.apk
    └── Modules/
        ├── PlayIntegrityFork-v19.zip
        └── Tricky-Store-v1.4.1-245-72b2e84-release.zip

```

> **Warning:** Flashing wipes all user data. Back up your files first. Do **not** install `HYPER_CHARGING_PLUS_v2.0_Beta.zip`, as it can interfere with Warp Charge and cap current at `1.5A`.

## 1. Flash Stock Firmware & crDroid Boot Images

1. Make scripts executable and boot into bootloader (`adb reboot bootloader` or **Vol Up + Vol Down + Power**):

   ```
   chmod +x *.sh
   fastboot devices
   
   ```

2. Flash stock A12 partitions, then flash crDroid `dtbo`, `vbmeta`, and `recovery` and boot into recovery:

   ```
   ./01_flash_stock.sh
   ./02_flash_crdroid_additions.sh
   fastboot reboot recovery
   
   ```

   *(If `system`, `system_ext`, `product`, `vendor`, or `odm` fail with `Partition not found` in bootloader mode, run `fastboot reboot fastboot`, flash those partitions in `fastbootd`, then return via `fastboot reboot bootloader`.)*

## 2. Format Data & Sideload crDroid, GApps, and Magisk

In **crDroid Recovery**:

1. Tap **Factory reset** → **Format data / factory reset** → **Format data**.
2. Tap **Apply update** → **Apply from ADB** and sideload crDroid (tap **Yes** around `47%` when prompted to reboot into recovery for add-ons):

   ```
   adb sideload crdroid-images/crDroidAndroid-17.0-20261207-hotdog-v13.2.zip
   
   ```

3. Sideload NikGapps before first boot:

   ```
   adb sideload extra-images/NikGapps-crdroid-official-arm64-17-20261126.zip
   
   ```

4. Sideload Magisk v31.1:

   ```
   adb sideload extra-images/Magisk-v31.1.apk
   
   ```

5. Tap **Reboot system now** and finish initial setup.

## 3. Root & Attestation Setup

1. Open **Magisk** → **Settings** → enable **Zygisk**, then reboot.
2. Push modules and install **Key Attestation**:

   ```
   adb push Root/Modules/PlayIntegrityFork-v19.zip /sdcard/Download/
   adb push Root/Modules/Tricky-Store-v1.4.1-245-72b2e84-release.zip /sdcard/Download/
   adb install Root/KeyAttestation-v1.8.4.apk
   
   ```

3. Flash both ZIPs in **Magisk** → **Modules** and reboot.
4. Run **Play Integrity Fork**'s **Action** button to refresh the fingerprint, configure **Tricky Store** with target apps and a valid non-revoked keybox, and check **Play Store** certification and **Key Attestation**.

## 4. Check Fast Charging

Plug in your Warp charger below `70%` battery with the screen off for 1–2 minutes, then check via ADB:

```
adb shell cat /sys/class/power_supply/battery/status
adb shell cat /sys/class/power_supply/battery/current_now
adb shell cat /sys/class/power_supply/battery/temp

```

Values above `1500000` (`µA`, i.e., `> 1.5A`) with normal battery temperature confirm fast charging is active.