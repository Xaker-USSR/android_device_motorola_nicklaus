LOCAL_PATH := $(call my-dir)

# A7 ABI shims for the MTK camera blobs (GraphicBuffer ctor/unlock,
# CameraParameters keys); see shim_camera.cpp for the details.
include $(CLEAR_VARS)
LOCAL_SRC_FILES := shim_camera.cpp
LOCAL_SHARED_LIBRARIES := libui liblog libcutils
LOCAL_MODULE := libshim_camera
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 32
LOCAL_CFLAGS := -Wno-unused-parameter
include $(BUILD_SHARED_LIBRARY)
