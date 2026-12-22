#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Device-specific board configuration for the Redmi 12 5G (sky, SM4450).

DEVICE_PATH := device/xiaomi/sky

# Inherit the SM4450 common board configuration.
include device/xiaomi/sm4450-common/BoardConfigCommon.mk

# --------------------------------------------------------------- Target id
TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt

# ------------------------------------------------------------- Kernel extras
# AUTHORED — sky is the ravelin SKU of the parrot platform.
TARGET_KERNEL_DTS := ravelin
TARGET_KERNEL_CONFIG := vendor/sky_perf.config

# ---------------------------------------------------------------- Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab

# ---------------------------------------------------------------- SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
