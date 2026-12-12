#!/usr/bin/env bash
# OrangeFox build configuration for Walmart onn. 8" Tablet 2024 (100135923 / t302aa)

export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL="C"

# Device / Architecture
export TARGET_ARCH="arm64"
export FOX_AB_DEVICE=1
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION=0

# Flashing & Boot Patching
export OF_USE_MAGISKBOOT=1
export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export OF_PATCH_AVB20=1
export OF_NO_RELOAD_AFTER_DECRYPTION=1

# Display Geometry (800x1280 physical, 180 dpi, no notch)
# OrangeFox UI uses a 1080-wide logical canvas and scales to the 800x1280 framebuffer;
# 1920 ensures all menus, keyboards, and dialogs fit cleanly without vertical clipping.
export OF_SCREEN_H=1920
export OF_STATUS_H=64
export OF_STATUS_INDENT_LEFT=16
export OF_STATUS_INDENT_RIGHT=16
export OF_CLOCK_POS=1
export OF_ALLOW_DISABLE_NAVBAR=1
export OF_FLASHLIGHT_ENABLE=0
export OF_HIDE_NOTCH=0

# Keep ramdisk lean to fit inside the 32 MB boot_a partition
export FOX_DELETE_AROMAFM=1
export FOX_ENABLE_APP_MANAGER=0
export FOX_USE_SPECIFIC_MAGISK_ZIP=""
export FOX_BUGGED_AOSP_ARB_WORKAROUND="1546300800"
export OF_MAINTAINER="onn-100135923-port"
export FOX_BUILD_TYPE="Unofficial-Stage1b"
