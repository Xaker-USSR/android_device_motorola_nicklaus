LOCAL_PATH := $(call my-dir)

# A7 libc compat for mnld (libmnl.so double pthread_mutex_destroy on GNSS
# session stop; A11 bionic FORTIFY-aborts, A7 libc tolerated it).
include $(CLEAR_VARS)
LOCAL_SRC_FILES := libmnl_a7compat.c
LOCAL_SHARED_LIBRARIES := libdl
LOCAL_MODULE := libmnl_a7compat
LOCAL_MODULE_TAGS := optional
LOCAL_MULTILIB := 32
LOCAL_VENDOR_MODULE := true
include $(BUILD_SHARED_LIBRARY)
