LOCAL_PATH := $(call my-dir)

# NOTE: libskia.so stub is a prebuilt at
# vendor/motorola/nicklaus/proprietary/vendor/lib/ims/libskia.so (built once
# with clang --target=armv7-none-linux-androideabi -fuse-ld=lld -nostdlib).
# Building it here would install it as libskia_ims_stub.so (LOCAL_MODULE_FILENAME
# is ignored for module SharedLibs), so a prebuilt is used instead.

# Native IMS bring-up probe (temporary experiment).
include $(CLEAR_VARS)
LOCAL_MODULE := ims_native_probe
LOCAL_SRC_FILES := ims_native_probe.c
LOCAL_SHARED_LIBRARIES := liblog libdl
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 32
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR_EXECUTABLES)
include $(BUILD_EXECUTABLE)

# EXPERIMENT: send MTK TURN_ON_IMS request straight to rild socket
include $(CLEAR_VARS)
LOCAL_MODULE := ims_ril_turnon
LOCAL_SRC_FILES := ims_ril_turnon.c
LOCAL_SHARED_LIBRARIES := liblog
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 32
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR_EXECUTABLES)
include $(BUILD_EXECUTABLE)
