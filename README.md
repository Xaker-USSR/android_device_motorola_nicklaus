# LineageOS 18.1 for Motorola Moto E4 Plus (`nicklaus`)

Unofficial Android 11 (LineageOS 18.1) bringup for the Motorola Moto E4 Plus
XT1770/XT1773 (`nicklaus` / `nicklaus_retru_fn`, MediaTek MT6737M, 3.18
kernel, 720x1280, 2 GB RAM). Based on stock Android 7.1.1 firmware
NMA26.42-162-1/1 blobs plus Android 11 HAL/services shims.

## Status (verified on device, build 2026-12-26)

| Feature | Status |
|---|---|
| Boot to UI, touch, gesture/3-button nav | Works |
| Voice calls (incoming/outgoing, CSFB) | Works (audio both ways) |
| SMS receive | Works |
| Mobile data (LTE) | Works |
| Wi-Fi (STA/AP) | Works |
| Bluetooth adapter, discovery, A2DP audio | Works |
| Camera (back photo, front capture) | Works |
| Sensors (accelerometer, light/autobrightness, proximity, Moto extras) | Works |
| GPS/GNSS | Works |
| Fingerprint enrollment + unlock | Works (needs PIN set first) |
| Vibrator, flashlight (rear + front), offline charging | Works |
| IMEIs, IMS/VoLTE PDN | IMEIs OK; **VoLTE unavailable** (`nwimsvops=99`, no IMS PDN) |
| SELinux | **Permissive** (enforcing from boot hangs) |
| Signing | Own `release-keys` via standard target-files pipeline |

## Known limitations

- VoLTE/IMS is not functional on this modem/network combination; voice uses
  CSFB (LTE -> 3G/2G) and depends on the operator/cell having CS fallback.
- Bootloader must be unlocked, TWRP 3.2.3 required to flash; no OTA updater.
- GApps are **not** included — flash `MindTheGapps-11.0.0-arm` separately after
  the ROM zip, before first boot.
- Contains stock Motorola/MediaTek proprietary blobs — observe their
  redistribution terms.
- TWRP recovery reports 50% battery (recovery kernel fuel-gauge quirk);
  Android reports real battery level.
- Residual UI jank at 720p (Mali-T720 MP1 LPDDR3 fill-rate limit).

## Repository layout

Drop `nicklaus.xml` into `.repo/local_manifests/` of a LineageOS 18.1 tree:

```sh
export PATH=/path/to/repo-tool:$PATH
repo init -u https://github.com/LineageOS/android.git -b lineage-18.1 \
  --depth=1 -c --no-clone-bundle --no-tags
mkdir -p .repo/local_manifests
curl -o .repo/local_manifests/nicklaus.xml \
  https://raw.githubusercontent.com/Xaker-USSR/android_device_motorola_nicklaus/nicklaus-bringup-20261210/nicklaus.xml
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
```

The ROM zip uses a pinned known-good `boot.img` (`device/motorola/nicklaus/prebuilt/boot_good.img`),
so the kernel tree is not required to produce a flashable zip.

## Build

Java 11 is mandatory for Android 11:

```sh
cd lineage-18.1
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk
export USE_CCACHE=1
source build/envsetup.sh
lunch lineage_nicklaus-userdebug
mka bacon -j$(nproc)
```

Output: `out/target/product/nicklaus/lineage-18.1-*-UNOFFICIAL-nicklaus.zip`.
The zip contains `system.new.dat.br` + `boot.img` only (no `recovery.img`),
so flashing does not overwrite TWRP.

## Flash (TWRP)

1. Boot to TWRP (`adb reboot recovery` or hardware keys).
2. Wipe Data / Cache / Dalvik (required when switching signing keys).
3. Sideload the ROM zip: `adb sideload lineage-18.1-...zip` (expect `RC=0`).
4. Clear BCB: `dd if=/dev/zero of=/dev/block/platform/mtk-msdc.0/11230000.msdc0/by-name/para bs=4096 count=16 conv=notrunc`.
5. Optionally sideload MindTheGapps-11 immediately after the ROM.
6. Reboot; first boot may take 5–15 minutes.

Do NOT flash any unpacked `.img` from this repo's root that turns out to be an
HTML page; use a verified TWRP 3.2.3 image.

## Credits

LineageOS / AOSP, Motorola/MediaTek for stock blobs, and everyone who worked
on MTK 3.18 / Android 11 bringup.
