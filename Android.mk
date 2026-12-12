LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),100135923)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
