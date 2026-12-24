#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/ruyi

# Kernel
TARGET_PREBUILT_KERNEL_DIR := device/xiaomi/ruyi-kernel

# Partitions
BOARD_SUPER_PARTITION_SIZE := 9663676416

# Include the common OEM chipset BoardConfig.
include device/xiaomi/sm8650-common/BoardConfigCommon.mk

# Board
TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt
TARGET_BOOTLOADER_BOARD_NAME := ruyi

# Display
TARGET_SCREEN_DENSITY := 520

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop

# SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Include the proprietary files BoardConfig.
include vendor/xiaomi/ruyi/BoardConfigVendor.mk
