# crDroid 13 install steps (OnePlus 7T Pro, hotdog)

Source: crdroid.net install page for hotdog (crDroid 13, Android 17) + real-world fixes from install session.

Stop and check the exact message if any step fails. Do not continue after a failure.

## 0. Before you start

- [ ] Google One backup has finished
- [ ] Authenticator apps (Google, Microsoft) are backed up
- [ ] Termux repos pushed, home and scripts copied to PC
- [ ] Photos and files copied to PC
- [ ] Phone is on Android 12 (patch 5 Dec 2022 is fine)
- [ ] Test SMS + calls (including Wi-Fi calling / VoLTE if you use them)
- [ ] Phone charged above 50%
- [ ] Model is HD1913
- [ ] Remove every Google account (do this last)
- [ ] Developer options: OEM unlocking + USB debugging enabled

## 1. Files needed (keep them all in one folder)

From crDroid 13 download page for hotdog:

- `crDroidAndroid-17.0-20261207-hotdog-v13.2.zip`
- `crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img`
- `crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img`
- `crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img`

GApps:
- `NikGapps-crdroid-official-arm64-17-20261126.zip`

Magisk (recommended):
- `Magisk-v31.1.apk`

Super partition fix (required if you hit Error 7 / kInstallDeviceOpenError):
- `lineage-24.0-20261113-microG-hotdog-super_empty.img`  
  Download from: https://download.lineage.microg.org/hotdog/  
  (Look for the latest `...-hotdog-super_empty.img`)

## 2. Unlock bootloader (if not already unlocked)

```bash
adb reboot bootloader
fastboot devices
fastboot oem device-info
```

If unlocked is false:

```bash
fastboot oem unlock
```

Confirm on phone (this wipes the device). After it reboots, re-enable USB debugging, then:

```bash
adb reboot bootloader
```

## 3. Flash recovery + dtbo + vbmeta

```bash
fastboot flash dtbo crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img
fastboot flash vbmeta crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img
fastboot flash recovery crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img
```

Then use the bootloader menu to select **Recovery**.

## 4. In recovery – Format data

1. Tap **Factory Reset** → **Format data / factory reset** → confirm
2. Go back to main menu

## 5. (If you previously got Error 7) Wipe super partition

If you hit `Error applying update: 7 (ErrorCode::kInstallDeviceOpenError)`:

1. Reboot to bootloader
2. Run:

```bash
fastboot wipe-super lineage-24.0-20261113-microG-hotdog-super_empty.img
```

3. Re-flash the three images again:

```bash
fastboot flash dtbo crDroidAndroid-17.0-20261207-hotdog-v13.2-dtbo.img
fastboot flash vbmeta crDroidAndroid-17.0-20261207-hotdog-v13.2-vbmeta.img
fastboot flash recovery crDroidAndroid-17.0-20261207-hotdog-v13.2-recovery.img
```

4. Boot back to recovery and Format data again

## 6. Sideload ROM + GApps + Magisk

In recovery:

1. **Apply Update** → **Apply from ADB**

```bash
adb sideload crDroidAndroid-17.0-20261207-hotdog-v13.2.zip
```

2. When asked to reboot to recovery for add-ons → choose **Yes**

3. After it returns to recovery:

```bash
adb sideload NikGapps-crdroid-official-arm64-17-20261126.zip
```

4. Still in recovery, flash Magisk:

```bash
adb sideload Magisk-v31.1.apk
```

5. Go back → **Reboot system now**

**Important notes:**
- Sideload often stops at 47% with “failed to read command”. This is normal.
- Do **not** factory wipe again after flashing GApps and Magisk.
- First boot can take up to 15 minutes.

## 7. After first boot

1. Complete setup wizard and sign in to Google
2. Open Magisk app and finish any extra setup it requests
3. Restore Termux, scripts, Termux:Widget, Hackers Keyboard, authenticator apps
4. In crDroid Settings → make sure the built-in Play Integrity spoof is enabled
5. Install Play Integrity API Checker and test
6. Test banking apps

## 8. Git speed fix (Termux) – optional

```bash
git config core.fsync none
```

For new clones:
```bash
git clone --separate-git-dir $HOME/gitdirs/proj.git URL /sdcard/git/proj
```

For existing repos:
```bash
mkdir -p $HOME/gitdirs
mv /sdcard/git/proj/.git $HOME/gitdirs/proj.git
echo "gitdir: $HOME/gitdirs/proj.git" > /sdcard/git/proj/.git
```
