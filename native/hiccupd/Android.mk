LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := hiccupd
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := Hiccupd.cpp BpHiccupd.cpp BnHiccupd.cpp
LOCAL_SHARED_LIBRARIES := libutils libcutils libbinder liblog
LOCAL_C_INCLUDES += frameworks/native/include system/core/include
include $(BUILD_EXECUTABLE)

include $(CLEAR_VARS)
LOCAL_MODULE := hiccup_client
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := BpHiccupd.cpp HiccupClient.cpp
LOCAL_SHARED_LIBRARIES := libutils libcutils libbinder liblog
LOCAL_C_INCLUDES += frameworks/native/include system/core/include
include $(BUILD_EXECUTABLE)
