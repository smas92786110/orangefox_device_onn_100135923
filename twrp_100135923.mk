#
# OrangeFox / TWRP product makefile for Walmart onn. 8" Tablet 2024 (100135923 / t302aa)
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

$(call inherit-product, device/onn/100135923/device.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := 100135923
PRODUCT_NAME := twrp_100135923
PRODUCT_BRAND := onn
PRODUCT_MODEL := 100135923
PRODUCT_MANUFACTURER := onn

PRODUCT_GMS_CLIENTID_BASE := android-onn
