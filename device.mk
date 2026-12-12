#
# Device configuration for Walmart onn. 8" Tablet 2024 (100135923 / t302aa, MT6768/MT8786)
#

LOCAL_PATH := device/onn/100135923

# Shipping API level (Android 12 vendor, VNDK 31)
PRODUCT_SHIPPING_API_LEVEL := 31

# Dynamic Partitions & A/B Boot-as-Recovery
PRODUCT_USE_DYNAMIC_PARTITIONS := true
AB_OTA_UPDATER := true

AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    gz \
    lk \
    md1img \
    product \
    scp \
    spmfw \
    sspm \
    system \
    system_ext \
    tee \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor

AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Boot control HAL & Update Engine
PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload \
    android.hardware.boot@1.2-impl \
    android.hardware.boot@1.2-impl.recovery \
    android.hardware.boot@1.2-service

# Fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd
