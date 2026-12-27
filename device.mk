#
# Copyright (C) The Infinity-X Project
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

# Inherit proprietary files
$(call inherit-product, vendor/samsung/a33x/a33x-vendor.mk)

# Inherit common makefile
$(call inherit-product, device/samsung/s5e8825-common/common.mk)

# Inherit Dalvik VM configs
$(call inherit-product, frameworks/native/build/phone-xhdpi-6144-dalvik-heap.mk)

DEVICE_PATH := device/samsung/a33x

# Audio - Configuration
PRODUCT_PACKAGES += mixer_paths.xml

$(call soong_config_set,samsungAudioVars,soundbooster_dsp_library,//vendor/samsung/a33x:lib_SoundBooster_ver1100)

# Fingerprint - Init
PRODUCT_PACKAGES += init.s5e8825.udfps.rc

# Fingerprint - Sensor
PRODUCT_PACKAGES += sensors.samsung

# Init
PRODUCT_PACKAGES += \
    init.a33x.rc \
    init.a33x.unify.rc

# Installer
TARGET_ANDROID_INFO_EXTRA_FILE := device/samsung/a33x/configs/installer/android-info-extra.txt

# Nfc
PRODUCT_PACKAGES += android.hardware.nfc@1.2-service.samsung

# Nfc - Configuration
PRODUCT_PACKAGES += \
    libnfc-nci.conf \
    libnfc-sec-vendor.conf

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay
PRODUCT_PACKAGES += WiFiOverlayA33X

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)

# UDFPS
$(call soong_config_set,samsungUdfpsVars,dim_layer_zorder,0xff)
$(call soong_config_set,samsungUdfpsVars,udfps_zorder,0x100)
$(call soong_config_set,surfaceflinger,udfps_lib,//hardware/samsung/fingerprint:libudfps_extension.samsung)
