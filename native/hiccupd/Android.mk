LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := hiccupd
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := Hiccupd.cpp BpHiccupd.cpp BnHiccupd.cpp
LOCAL_SHARED_LIBRARIES := libbase libutils libcutils libbinder liblog
LOCAL_C_INCLUDES += frameworks/native/include system/core/include
LOCAL_CFLAGS += -Wextra -Wpedantic
include $(BUILD_EXECUTABLE)
