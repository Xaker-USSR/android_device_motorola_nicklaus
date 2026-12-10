LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := sensors-hal-wrapper
LOCAL_SRC_FILES := sensors-hal-wrapper.sh
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/bin/hw
LOCAL_MODULE_TAGS := optional
include $(BUILD_PREBUILT)
