#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# eng defaults OVERRIDE_DISABLE_DEXOPT_ALL to true in runtime_libart.mk, which sets
# dalvik.vm.disable-odrefresh=true and leaves zygote with no ART boot image (DESL-8).
# Keep dexpreopt enabled so the boot image is built at build time instead.
OVERRIDE_DISABLE_DEXOPT_ALL := false

# Inherit from the SM4450 common product configuration.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

$(call inherit-product, device/xiaomi/sm4450-common/sm4450-common.mk)

# Inherit the stock proprietary blobs extracted for sky.
$(call inherit-product, vendor/xiaomi/sky/sky-vendor.mk)

# Inherit from the common LineageOS configuration.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# ------------------------------------------------------------------ Target
PRODUCT_NAME := lineage_sky
PRODUCT_DEVICE := sky
PRODUCT_BRAND := Xiaomi
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 23076RA4BR

# AUTHORED — override the platform defaults set by the common makefile.
PRODUCT_BOARD := ravelin

# ------------------------------------------------------------------ Props
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=560

TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# DEBUG: pre-authorize our adb key in recovery ramdisk
PRODUCT_ADB_KEYS := device/xiaomi/sky/adb_keys

# Recovery minui DRM pixel format (4-byte needed; otherwise 16bpp buffer overruns)
PRODUCT_PROPERTY_OVERRIDES += ro.minui.pixel_format=RGBX_8888

# Recovery UI scale (minui font/text)
PRODUCT_PROPERTY_OVERRIDES += ro.recovery.ui.scale=2

