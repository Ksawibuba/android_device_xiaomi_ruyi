#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Kernel
TARGET_PREBUILT_KERNEL_DIR := device/xiaomi/ruyi-kernel
$(call inherit-product, device/xiaomi/ruyi-kernel/kernel.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2912
TARGET_SCREEN_WIDTH := 1224

# Camera
# The stock camera libraries allocate GraphicBuffer with its Android 16 size.
# Needs the libui change in patches/frameworks_native.
$(call soong_config_set_bool,libui,vendor_legacy_graphic_buffer_layout,true)

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/displayconfig/display_id_4630947108695800451.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947108695800451.xml \
    $(LOCAL_PATH)/configs/displayconfig/display_id_4630947108695800452.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947108695800452.xml

# Foldable
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/devicestate/device_state_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/devicestate/device_state_configuration.xml \
    $(LOCAL_PATH)/configs/displayconfig/display_layout_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_layout_configuration.xml \
    $(LOCAL_PATH)/configs/input-port-associations.xml:$(TARGET_COPY_OUT_VENDOR)/etc/input-port-associations.xml \
    frameworks/native/data/etc/android.hardware.sensor.hinge_angle.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.hinge_angle.xml

# Init
PRODUCT_PACKAGES += \
    init.ruyi.rc

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResRuyi \
    FrameworksResRuyiCN \
    NfcResRuyi \
    SettingsProviderResRuyi \
    SystemUIResRuyi \
    WifiResRuyi

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Vibrator
PRODUCT_COPY_FILES += \
    vendor/qcom/opensource/vibrator/excluded-input-devices.xml:$(TARGET_COPY_OUT_VENDOR)/etc/excluded-input-devices.xml

$(call soong_config_set,qti_vibrator,effect_lib,libqtivibratoreffect.xiaomi)
$(call soong_config_set_bool,qti_vibrator,use_effect_stream,true)

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/xiaomi/sm8650-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/xiaomi/ruyi/ruyi-vendor.mk)
