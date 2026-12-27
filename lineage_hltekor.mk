# Copyright (C) 2013-2016 The CyanogenMod Project
# Copyright (C) 2017-2018 The LineageOS Project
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

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

$(call inherit-product, device/samsung/hltekor/full_hlte.mk)

PRODUCT_DEVICE := hltekor
PRODUCT_NAME := lineage_hltekor

# Names of the original software. These are the ones of the SM-N900S; init_hlte.cpp sets the ones
# of the SM-N900K and SM-N900L
PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceProduct=hlteskt \
    BuildFlavor=hlteskt-user \
    BuildDesc="hlteskt-user 5.0 LRX21V N900SKSU0GPI1 release-keys"
