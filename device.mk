#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Enable updating of APEXes
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# API levels
PRODUCT_SHIPPING_API_LEVEL := 30

# fastbootd
PRODUCT_PACKAGES += \
    android.hardware.fastboot@1.1-impl-mock \
    fastbootd

# Health
PRODUCT_PACKAGES += \
    android.hardware.health-service.samsung \
    android.hardware.health-service.samsung-recovery

# Overlays
PRODUCT_ENFORCE_RRO_TARGETS := *

# Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Product characteristics
PRODUCT_CHARACTERISTICS := tablet

# Keymaster
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.0-service \
    libkeymaster_messages.vendor \
    libkeymaster_portable.vendor 

# Sensors
PRODUCT_PACKAGES += \
     android.hardware.sensors@1.0-service \
     android.hardware.sensors@1.0-impl

# DRM
PRODUCT_PACKAGES += \
     android.hardware.drm-service.clearkey

# Dumpstate
PRODUCT_PACKAGES += \
     android.hardware.dumpstate-service.example

# Audio
PRODUCT_PACKAGES += \
     android.hardware.audio@2.0-impl \
     android.hardware.audio@6.0-impl \
     android.hardware.audio.effect@2.0-impl \
     android.hardware.audio.effect@6.0-impl

# USB
PRODUCT_PACKAGES += \
    android.hardware.usb-service.samsung

$(call soong_config_set,samsungUsbGadgetVars,gadget_name,musb-hdrc.0.auto)

# RIL
PRODUCT_PACKAGES += \
    secril_config_svc

# Memtrack
PRODUCT_PACKAGES += \
    android.hardware.memtrack-service.samsung-mali

# Wi-Fi
PRODUCT_PACKAGES += \
    android.hardware.wifi-service \
    wpa_supplicant \
    hostapd

# Camera
PRODUCT_PACKAGES += \
    android.hardware.camera.provider-service.samsung

# Camera configuration
PRODUCT_PACKAGES += \
    sensor_config.xml

# OMX
PRODUCT_PACKAGES += \
    android.hardware.media.omx@1.0-service

# Power HAL
PRODUCT_PACKAGES += \
    android.hardware.power.stats@1.0-service.mock \
    android.hardware.power-service.pixel-libperfmgr

# Power hint
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/power/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json \

# Light HAL
PRODUCT_PACKAGES += \
    android.hardware.light-service.samsung

# Permissions
PRODUCT_PACKAGES += \
    android.software.ipsec_tunnels.prebuilt.xml \
    android.hardware.bluetooth.prebuilt.xml \
    android.hardware.bluetooth_le.prebuilt.xml \
    android.hardware.camera.front.prebuilt.xml \
    android.hardware.camera.full.prebuilt.xml \
    android.hardware.camera.raw.prebuilt.xml \
    android.hardware.ethernet.prebuilt.xml \
    android.hardware.location.gps.prebuilt.xml \
    android.hardware.sensor.accelerometer.prebuilt.xml \
    android.hardware.sensor.gyroscope.prebuilt.xml \
    android.hardware.sensor.light.prebuilt.xml \
    android.hardware.sensor.stepcounter.prebuilt.xml \
    android.hardware.sensor.stepdetector.prebuilt.xml \
    android.hardware.usb.accessory.prebuilt.xml \
    android.hardware.usb.host.prebuilt.xml \
    android.hardware.wifi.direct.prebuilt.xml \
    android.hardware.wifi.passpoint.prebuilt.xml \
    android.hardware.wifi.prebuilt.xml

PRODUCT_PACKAGES += \
    fstab.P15945AA1 \
    init.P15945AA1.rc \
    init.P15945AA1.usb.rc \
    init.cali.rc \
    init.factorytest.rc \
    init.gta4lve.rc \
    init.storage.rc \
    init.recovery.P15945AA1.rc \
    init.recovery.common.rc \
    init.recovery.samsung.rc \
    init.md.rc \
    ueventd.P15945AA1.rc \

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/init/fstab.P15945AA1:$(TARGET_COPY_OUT_RAMDISK)/fstab.P15945AA1

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/cgroup/task_profiles.json:$(TARGET_COPY_OUT_VENDOR)/etc/task_profiles.json \
    $(LOCAL_PATH)/configs/cgroup/cgroups.json:$(TARGET_COPY_OUT_VENDOR)/etc/cgroups.json

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH) \
    hardware/samsung \
    hardware/google/interfaces \
    hardware/google/pixel

# Inherit the proprietary files
$(call inherit-product, vendor/samsung/gta4lve/gta4lve-vendor.mk)
