#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from ruyi device
$(call inherit-product, device/xiaomi/ruyi/device.mk)

# Inherit some common ROM stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_ruyi
PRODUCT_DEVICE := ruyi
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := 2405CPX3DG

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="ruyi_global-user 17 CP2A.260605.016 17OS4.0.261209.151104893.QCPEGL.S release-keys" \
    BuildFingerprint=Xiaomi/ruyi_global/ruyi:17/CP2A.260605.016/17OS4.0.261209.151104893.QCPEGL.S:user/release-keys

-include vendor/lineage-priv/keys/keys.mk
