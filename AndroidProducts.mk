#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES :=

ifneq ($(wildcard vendor/lineage/config/common_full_phone.mk),)
PRODUCT_MAKEFILES += $(LOCAL_DIR)/lineage_ruyi.mk
endif

ifneq ($(wildcard vendor/custom/config/common_full_phone.mk),)
PRODUCT_MAKEFILES += $(LOCAL_DIR)/custom_ruyi.mk
endif
