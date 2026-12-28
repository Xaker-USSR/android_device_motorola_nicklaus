# Device configuration for Motorola Moto E4 Plus ("nicklaus")

<p>
  <img src="https://img.shields.io/badge/Android-11%20(R)-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android 11"/>
  <img src="https://img.shields.io/badge/LineageOS-18.1-167C80?style=flat-square&logo=lineageos&logoColor=white" alt="LineageOS 18.1"/>
  <img src="https://img.shields.io/badge/Kernel-3.18.35+-blue?style=flat-square&logo=linux&logoColor=white" alt="Kernel 3.18"/>
  <img src="https://img.shields.io/badge/Build-release--keys-brightgreen?style=flat-square" alt="release-keys"/>
  <a href="https://github.com/Xaker-USSR/android_device_motorola_nicklaus/releases">
    <img src="https://img.shields.io/badge/Download-GitHub%20Releases-orange?style=flat-square&logo=github" alt="Download"/>
  </a>
</p>

The Motorola Moto E4 Plus (codenamed **"nicklaus"** / `nicklaus_retru_fn`, models `XT1770` / `XT1773`) is a mid-range smartphone from Motorola Mobility released in June 2017.

---

## ⚠️ Disclaimer

```text
/*
 * Your warranty is now void.
 *
 * I am not responsible for bricked devices, dead SD cards,
 * thermonuclear war, or you getting fired because the alarm app failed. Please
 * do some research if you have any concerns about features included in this ROM
 * before flashing it! YOU are choosing to make these modifications, and if
 * you point the finger at me for messing up your device, I will laugh at you.
 */
```

---

## 📱 Device specifications

| Basic | Spec Sheet |
| :--- | :--- |
| **CPU** | Quad-core 1.3 GHz Cortex-A53 |
| **Chipset** | MediaTek MT6737M |
| **GPU** | ARM Mali-T720 MP1 |
| **Memory** | 2 GB / 3 GB LPDDR3 RAM |
| **Shipped Android Version** | 7.1.1 (NMA26.42-162-1/1) |
| **Storage** | 16 GB / 32 GB eMMC |
| **MicroSD** | Up to 128 GB |
| **Battery** | Non-removable Li-Ion 5000 mAh |
| **Dimensions** | 155 × 77.5 × 9.6 mm (198 g) |
| **Display** | 720 × 1280 pixels, 5.5 inches (~267 ppi), IPS LCD |
| **Rear Camera** | 13 MP, f/2.0, autofocus, LED flash |
| **Front Camera** | 5 MP, f/2.2, LED flash |
| **Kernel** | Linux 3.18.35+ (prebuilt pinned `boot.img`) |

---

## 🚀 Bringup Status (Build `2026-12-26`)

### ✅ What's working
* **Boot & Graphics:** Boots cleanly to UI, touchscreen, gestures & 3-button navigation
* **RIL & Mobile Data:** Dual SIM, LTE / 3G / 2G mobile data, both IMEIs preserved
* **Voice Calls:** Incoming & outgoing CSFB calls with clear two-way audio (earpiece & speakerphone)
* **SMS:** Incoming & outgoing SMS messages
* **Connectivity:** Wi-Fi (2.4 GHz STA & Hotspot), Bluetooth (discovery, pairing, A2DP audio), GPS/GNSS
* **Camera & Torch:** Rear & front photo capture, rear & front LED flash
* **Sensors:** Accelerometer, proximity, ambient light (auto-brightness), Moto gestures
* **Security:** Fingerprint enrollment & unlock (set a PIN/pattern first)
* **Power:** Offline power-off charging animation

### ⚠️ Known limitations
* **VoLTE / IMS:** Not supported by legacy MT6737M modem/carrier profile (`nwimsvops=99`); voice calls fall back to 3G/2G (CSFB)
* **SELinux:** `Permissive` (required by stock Android 7.1.1 MediaTek proprietary blobs)
* **GApps:** Not included — flash `MindTheGapps-11.0.0-arm` separately before first boot

---

## 📥 Installation (TWRP)

> **Important:** Because this release is signed with private `release-keys`, a **clean wipe (Format Data)** is mandatory when switching from stock ROM or `test-keys` builds.

1. Unlock bootloader and flash **TWRP 3.2.3** for `nicklaus`.
2. Boot into TWRP recovery (`Vol Down + Power` or `adb reboot recovery`).
3. **Backup** your NVRAM/EFS (IMEI) and current system first.
4. Go to **Wipe → Format Data** (type `yes`) and wipe **Dalvik / ART Cache, Cache, System, Data**.
5. Sideload the ROM package from [GitHub Releases](https://github.com/Xaker-USSR/android_device_motorola_nicklaus/releases):
   ```sh
   adb sideload lineage-18.1-20261226-RELEASE-nicklaus.zip
   ```
6. *(Optional)* Sideload **MindTheGapps 11.0.0 (ARM)** immediately after the ROM zip, before first boot.
7. Reboot System (first boot takes **5–10 minutes**).

---

## 🛠️ Build instructions

1. Initialize the LineageOS 18.1 source tree (**OpenJDK 11** required):
   ```sh
   repo init -u https://github.com/LineageOS/android.git -b lineage-18.1 \
     --depth=1 -c --no-clone-bundle --no-tags
   ```
2. Fetch the local manifest for `nicklaus`:
   ```sh
   mkdir -p .repo/local_manifests
   curl -o .repo/local_manifests/nicklaus.xml \
     https://raw.githubusercontent.com/Xaker-USSR/android_device_motorola_nicklaus/nicklaus-bringup-20261210/nicklaus.xml
   ```
3. Sync repositories and build:
   ```sh
   repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
   export JAVA_HOME=/usr/lib/jvm/java-11-openjdk
   export USE_CCACHE=1
   source build/envsetup.sh
   lunch lineage_nicklaus-userdebug
   mka bacon -j$(nproc)
   ```

---

## 📦 Published repositories (branch `nicklaus-bringup-20261210`)

All source trees used to build this ROM are published under
`https://github.com/Xaker-USSR` and referenced by `nicklaus.xml`:

1. https://github.com/Xaker-USSR/android_build (`build/make`)
2. https://github.com/Xaker-USSR/android_device_mediatek_common (`device/mediatek/common`)
3. https://github.com/Xaker-USSR/android_device_motorola_nicklaus (`device/motorola/nicklaus`)
4. https://github.com/Xaker-USSR/android_frameworks_av (`frameworks/av`)
5. https://github.com/Xaker-USSR/android_frameworks_base (`frameworks/base`)
6. https://github.com/Xaker-USSR/android_frameworks_native (`frameworks/native`)
7. https://github.com/Xaker-USSR/android_frameworks_opt_net_wifi (`frameworks/opt/net/wifi`)
8. https://github.com/Xaker-USSR/android_frameworks_opt_telephony (`frameworks/opt/telephony`)
9. https://github.com/Xaker-USSR/android_hardware_interfaces (`hardware/interfaces`)
10. https://github.com/Xaker-USSR/android_hardware_libhardware (`hardware/libhardware`)
11. https://github.com/Xaker-USSR/android_hardware_ril (`hardware/ril`)
12. https://github.com/Xaker-USSR/android_kernel_motorola_nicklaus (`kernel/motorola/nicklaus`)
13. https://github.com/Xaker-USSR/android_lineage-sdk (`lineage-sdk`)
14. https://github.com/Xaker-USSR/android_packages_apps_Bluetooth (`packages/apps/Bluetooth`)
15. https://github.com/Xaker-USSR/android_packages_apps_Camera2 (`packages/apps/Camera2`)
16. https://github.com/Xaker-USSR/android_packages_apps_NicklausImsBootstrap (`packages/apps/NicklausImsBootstrap`)
17. https://github.com/Xaker-USSR/android_packages_apps_NicklausImsService (`packages/apps/NicklausImsService`)
18. https://github.com/Xaker-USSR/android_system_bt (`system/bt`)
19. https://github.com/Xaker-USSR/android_system_sepolicy (`system/sepolicy`)
20. https://github.com/Xaker-USSR/android_vendor_motorola_nicklaus (`vendor/motorola`)

Kernel source for the shipped `boot.img`:
https://github.com/Xaker-USSR/android_kernel_motorola_nicklaus
(branch `nicklaus-bringup-20261210`, `arch/arm/configs/nicklaus_defconfig`,
GPLv2; built with the LineageOS 18.1 prebuilt toolchain
`prebuilts/gcc/linux-x86/arm/arm-linux-androideabi-4.9`).

---

## 🙏 Credits

- LineageOS / AOSP — base sources and build system
- TWRP (`mlm-games/twrp_motorola_nicklaus`) — recovery
- Motorola / MediaTek — stock proprietary blobs and kernel base (`Klozz/android_kernel_motorola_nicklaus`)
- `xaker_ussr` / Xaker-USSR — port, bringup, fixes and release packaging
- AI assistants — used strictly as a development tool; all responsibility for the build
  and its publication rests with the maintainer

---

## 📜 Copyright

```text
#
# Copyright (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
```
