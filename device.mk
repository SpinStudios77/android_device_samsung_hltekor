#
# Copyright (C) 2014-2016 The CyanogenMod Project
# Copyright (C) 2018,2021 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Get non-open-source specific aspects
$(call inherit-product, vendor/samsung/hltekor/hltekor-vendor.mk)

# Overlays
# The framework overlay is the one of hlte: with another one, the framework and all apps would be
# built again for each model. RadioTypesOverlayHlteGsm has what differs.
DEVICE_PACKAGE_OVERLAYS += device/samsung/hlte/overlay $(LOCAL_PATH)/overlay
PRODUCT_PACKAGES += RadioTypesOverlayHlteGsm

# NFC: Broadcom BCM2079x through the legacy nfc_nci HAL (hardware/broadcom/nfc, kept
# building on LineageOS 23.2 by Android-ThreeTen-Project) behind HIDL nfc@1.0.
$(call inherit-product, device/samsung/hlte-common/nfc/bcm2079x/product.mk)

# Common hlte
$(call inherit-product, device/samsung/hlte-common/hlte.mk)
