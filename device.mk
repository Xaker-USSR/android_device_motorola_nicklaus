#
# Copyright (C) 2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Inherit from the common Open Source product configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Assert
TARGET_OTA_ASSERT_DEVICE := nicklaus,e4plus

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Screen Density
PRODUCT_AAPT_CONFIG := normal xhdpi xxhdpi
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Binder (vndservicemanager serves /dev/vndbinder; vendor HIDL HALs need it)
PRODUCT_PACKAGES += \
    vndservicemanager

# FMRadio
PRODUCT_PACKAGES += \
    libfmjni \
    FMRadio
    
# Lights
PRODUCT_PACKAGES += \
    lights.mt6737m \
    android.hardware.light@2.0-service \
    android.hardware.light@2.0-impl

# Audio (HIDL passthrough service wrapping the legacy MTK primary HAL)
PRODUCT_PACKAGES += \
    android.hardware.audio.service \
    android.hardware.audio@6.0-impl \
    android.hardware.audio.effect@6.0-impl \
    audio.primary.default \
    android.hardware.keymaster@3.0-service \
    android.hardware.keymaster@3.0-impl \
    android.hardware.gatekeeper@1.0-service \
    android.hardware.gatekeeper@1.0-impl

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/audio,system/vendor/etc)

# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth@1.0-service \
    android.hardware.bluetooth@1.0-impl

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/bluetooth/bdaddr:system/etc/bluetooth/bdaddr \
    $(LOCAL_PATH)/configs/bluetooth/bt_stack.conf.debug:system/etc/bluetooth/bt_stack.conf.debug \
    $(LOCAL_PATH)/configs/bluetooth/bt_stack.conf.sqc:system/etc/bluetooth/bt_stack.conf.sqc

# Sensors (legacy MTK HAL1 sensors.mt6737m.so behind the A11 HIDL wrapper)
PRODUCT_PACKAGES += \
    android.hardware.sensors@1.0-service \
    sensors-hal-wrapper \
    android.hardware.sensors@1.0-impl

# Vibrator (generic sysfs legacy HAL -> /sys/class/timed_output/vibrator/enable)
PRODUCT_PACKAGES += \
    android.hardware.vibrator@1.0-service \
    android.hardware.vibrator@1.0-impl \
    vibrator.default

# GNSS (legacy MTK gps.mt6737m.so behind the AOSP GNSS 1.0 legacy wrapper)
PRODUCT_PACKAGES += \
    android.hardware.gnss@1.0-service \
    android.hardware.gnss@1.0-impl

# Fingerprint (A11 HIDL 2.1 service wrapping the legacy EgisTec A7 HAL)
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint@2.1-service

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:system/etc/permissions/android.hardware.fingerprint.xml

# Media
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media/media_codecs.xml:system/etc/media_codecs.xml \
    $(LOCAL_PATH)/configs/media/media_codecs_performance.xml:system/etc/media_codecs_performance.xml \
    $(LOCAL_PATH)/configs/media/media_profiles.xml:system/etc/media_profiles.xml \
    $(LOCAL_PATH)/configs/media/mtk_omx_core.cfg:system/vendor/etc/mtk_omx_core.cfg

# Keyboard layout
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/keylayout,system/usr/keylayout)

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/idc,system/usr/idc)

# Telephony
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/telephony,system/vendor/etc)

# Misc
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/misc,system/vendor/etc)

# Vulkan
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/radvd/radvd.conf:system/vendor/etc/radvd/radvd.conf

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/wide-dhcpv6,system/vendor/etc/wide-dhcpv6)

# Motorola Camera permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/com.motorola.camera.xml:system/etc/permissions/com.motorola.camera.xml \
    $(LOCAL_PATH)/configs/com.motorola.motosignature.xml:system/etc/permissions/com.motorola.motosignature.xml \
    $(LOCAL_PATH)/configs/com.motorola.cameraone.xml:system/etc/permissions/com.motorola.cameraone.xml

# Ramdisk
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/rootdir,root)

# Thermal
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,${LOCAL_PATH}/configs/thermal,system/vendor/etc/.tp)

# Dalvik heap configurations - Now loaded from libinit_nicklaus
#$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# Call hwui memory config - Now loaded from libinit_nicklaus
#$(call inherit-product-if-exists, frameworks/native/build/phone-xxhdpi-2048-hwui-memory.mk)

# Graphics (HIDL passthrough: mapper@2.0 backed by legacy gralloc, composer@2.1
# auto-adapted from HWC1 blob via HWC2On1Adapter)
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.graphics.mapper@2.0-impl

# Health HAL (A11 BatteryService requires IHealth; generic sysfs impl)
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-service \
    android.hardware.health@2.1-impl

# Wi-Fi HAL (HIDL 1.4 service wrapping libwifi-hal + mt66xx vendor table)
PRODUCT_PACKAGES += \
    android.hardware.wifi@1.0-service

# Install the AOSP HIDL supplicant service rc (unified wpa_supplicant, Android 11)
WIFI_HIDL_UNIFIED_SUPPLICANT_SERVICE_RC_ENTRY := true

# Legacy MTK audio HAL (loaded as audio.primary.<ro.hardware.audio.primary>)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.audio.primary=mt6737m

# Camera: legacy MTK HAL1 blob (camera.mt6737m.so) behind the A11 HIDL
# legacy camera provider (2.4, instance legacy/0)
PRODUCT_PACKAGES += \
    android.hardware.camera.provider@2.4-service \
    android.hardware.camera.provider@2.4-impl \
    android.hardware.camera.provider@2.4-legacy \
    libshim_camera \
    Camera2

# A7 libc compat for mnld (double pthread_mutex_destroy in libmnl.so on GPS
# session stop; A11 bionic FORTIFY-aborts the process, A7 libc did not)
PRODUCT_PACKAGES += \
    libmnl_a7compat

PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.camera=mt6737m

# Shim for MTK gralloc/HWC blobs (missing AOSP-only symbols)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/libaosp_compat.so:$(TARGET_COPY_OUT_SYSTEM)/lib/libaosp_compat.so \
    $(LOCAL_PATH)/prebuilt/libaosp_compat.so:$(TARGET_COPY_OUT_SYSTEM)/vendor/lib/libaosp_compat.so

# logd drops kernel/auditd logs (old kernel ring spam); restore logcat
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/init/logd_compat.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/logd_compat.rc
# NOTE: boot-time SELinux Enforcing is PARKED here (breaks zygote/installd/
# audio_policy startup). Keep the AVC-silencing allow rules only. Live
# `setenforce 1` after boot is safe but not persistent.
# NOTE: configs/init/bootlog.rc was a temporary boot-hang debug aid. It wrote
# /data/misc/bootlog.txt continuously (~229 MB) until boot_completed; removed.

# A11 minijail policies lack statfs64; A7 libselinux calls it during linker init
# -> media.swcodec SIGABRT on video playback. Vendor policies extend the AOSP ones.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/seccomp/mediaswcodec.policy:$(TARGET_COPY_OUT_SYSTEM)/vendor/etc/seccomp_policy/mediaswcodec.policy \
    $(LOCAL_PATH)/configs/seccomp/mediaextractor.policy:$(TARGET_COPY_OUT_SYSTEM)/vendor/etc/seccomp_policy/mediaextractor.policy

# Bluetooth A2DP audio: Bluedroid needs IBluetoothAudioProvidersFactory and
# AudioPolicyManager needs the bluetooth module policy to open the A2DP output.
PRODUCT_PACKAGES += \
    android.hardware.bluetooth.audio@2.0-service \
    android.hardware.bluetooth.audio@2.0-impl \
    audio.a2dp.default

# EXPERIMENT (exp-ims-volte): native MTK IMS libs + bring-up probe.
PRODUCT_PACKAGES += \
    ims_native_probe \
    ims_ril_turnon \
    NicklausImsService \
    NicklausImsBootstrap

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/init/ims_native.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/ims_native.rc \
    $(LOCAL_PATH)/prebuilt/nicklaus_ims.dex:$(TARGET_COPY_OUT_SYSTEM)/framework/nicklaus_ims.dex \
    $(LOCAL_PATH)/configs/permissions/android.hardware.telephony.ims.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.telephony.ims.xml \
    $(LOCAL_PATH)/configs/carrierconfig/carrier_config_mccmnc_250099.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/carrierconfig/carrier_config_mccmnc_250099.xml

PRODUCT_COPY_FILES += \
    frameworks/av/services/audiopolicy/config/bluetooth_audio_policy_configuration.xml:$(TARGET_COPY_OUT_SYSTEM)/vendor/etc/bluetooth_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/a2dp_audio_policy_configuration.xml:$(TARGET_COPY_OUT_SYSTEM)/vendor/etc/a2dp_audio_policy_configuration.xml

# Common stuff
$(call inherit-product, device/mediatek/common/common.mk)

# Vendor
$(call inherit-product, vendor/motorola/nicklaus/nicklaus-vendor.mk)


# Boot ramdisk: fstab and sbin symlink handled via build, but ensure fstab present
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/fstab.mt6735:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt6735

# Device init rc files for second-stage init
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/init.mt6735.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.mt6735.rc \
    $(LOCAL_PATH)/rootdir/init.project.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.project.rc \
    $(LOCAL_PATH)/rootdir/init.modem.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.modem.rc \
    $(LOCAL_PATH)/rootdir/init.mt6735.usb.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.mt6735.usb.rc \
    $(LOCAL_PATH)/rootdir/init.mt6735.power.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.mt6735.power.rc \
    $(LOCAL_PATH)/rootdir/init.connectivity.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.connectivity.rc \
    $(LOCAL_PATH)/rootdir/init.microtrust.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.microtrust.rc \
    $(LOCAL_PATH)/rootdir/init.mal.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.mal.rc \
    $(LOCAL_PATH)/rootdir/init.volte.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.volte.rc \
    $(LOCAL_PATH)/rootdir/init.epdg.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.epdg.rc \
    $(LOCAL_PATH)/rootdir/ueventd.mt6735.rc:$(TARGET_OUT)/ueventd.mt6735.rc \
