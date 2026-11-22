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

PRODUCT_PACKAGES += \
    libbinder.vendor \
    libexpat.vendor \
    libhidltransport.vendor \
    libsysutils.vendor \
    libtrusty.vendor \
    libdmabufheap.vendor \
    libgralloctypes.vendor \
    libdrm.vendor \
    libxml2.vendor \
    libtinyxml \
    android.hardware.graphics.composer@2.1.vendor \
    android.hardware.graphics.composer@2.2-resources.vendor \
    android.hardware.graphics.composer@2.3.vendor \
    android.hardware.graphics.mapper@4.0.vendor \
    libavservices_minijail_vendor \
    android.hardware.bluetooth@1.1.vendor \
    android.hardware.graphics.mapper@2.0.vendor \
    android.hardware.broadcastradio@2.0.vendor \
    android.hardware.thermal@1.0.vendor \
    android.hardware.biometrics.face@1.0.vendor \
    android.hardware.media.c2@1.0.vendor \
    android.hardware.media.c2@1.1.vendor \
    libcodec2.vendor \
    android.hardware.media.c2@1.1.vendor \
    libstagefright_bufferpool@2.0.1.vendor \
    libstagefright_bufferqueue_helper.vendor \
    libhidlmemory.vendor \
    libgui.vendor \
    libion.vendor \
    android.hidl.memory.token@1.0.vendor \
    android.frameworks.sensorservice@1.0.vendor \
    android.hardware.camera.common@1.0.vendor \
    android.hardware.camera.device@1.0.vendor \
    android.hardware.power.stats@1.0.vendor \
    android.hardware.thermal@2.0.vendor \
    android.hidl.allocator@1.0.vendor \
    libhardware.vendor \
    libnl.vendor \
    libstagefright_xmlparser.vendor \
    libpower.vendor \
    libandroid_net.vendor \
    android.system.suspend-V1-ndk.vendor \
    android.hardware.audio@6.0.vendor \
    android.hardware.audio@2.0.vendor \
    android.hardware.audio.common@6.0.vendor \
    android.hardware.audio.common@2.0.vendor \
    android.hardware.audio.common-util.vendor \
    android.hardware.audio@2.0-impl \
    android.hardware.audio@6.0-impl \
    libziparchive.vendor

PRODUCT_COPY_FILES += \
    prebuilts/vndk/v30/arm/arch-arm-armv7-a-neon/shared/vndk-core/libmedia_helper.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmedia_helper-v30.so \
    prebuilts/vndk/v30/arm64/arch-arm64-armv8-a/shared/vndk-core/libmedia_helper.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmedia_helper-v30.so

# GateKeeper
PRODUCT_PACKAGES += \
     android.hardware.gatekeeper@1.0.vendor \
     libgatekeeper.vendor 

# Sensors
PRODUCT_PACKAGES += \
     android.hardware.sensors@1.0-service \
     android.hardware.sensors@1.0-impl

# DRM
PRODUCT_PACKAGES += \
     android.hardware.drm-service.clearkey \
     android.hardware.drm@1.0.vendor \
     android.hardware.drm@1.1.vendor \
     android.hardware.drm@1.2.vendor

# Dumpstate
PRODUCT_PACKAGES += \
     android.hardware.dumpstate-service.example

# Audio
PRODUCT_PACKAGES += \
     libtinyalsa.vendor \
     libtinycompress \
     libalsautils

# USB
PRODUCT_PACKAGES += \
    android.hardware.usb-service.samsung \
    android.hardware.usb@1.0.vendor \
    android.hardware.usb@1.1.vendor \
    android.hardware.usb@1.2.vendor \
    android.hardware.usb@1.3.vendor 

$(call soong_config_set,samsungUsbGadgetVars,gadget_name,musb-hdrc.0.auto)

# RIL
PRODUCT_PACKAGES += \
    secril_config_svc \
    vendor.samsung.hardware.radio@2.0.vendor \
    vendor.samsung.hardware.radio@2.1.vendor \
    vendor.samsung.hardware.radio@2.2.vendor \
    android.hardware.radio.deprecated@1.0.vendor \
    android.hardware.radio@1.5.vendor \
    android.hardware.radio.config@1.2.vendor \
    libhwbinder.vendor \
    libsqlite.vendor \
    libnetutils.vendor 

# Memtrack
PRODUCT_PACKAGES += \
    android.hardware.memtrack-service.samsung-mali

# GNSS
PRODUCT_PACKAGES += \
    android.hardware.gnss@1.0.vendor \
    android.hardware.gnss@1.1.vendor \
    android.hardware.gnss@2.0.vendor \
    android.hardware.gnss@2.1.vendor \
    android.hardware.gnss.measurement_corrections@1.1.vendor \
    android.hardware.gnss.measurement_corrections@1.1.vendor \
    android.hardware.gnss.visibility_control@1.0.vendor 

# Wi-Fi
PRODUCT_PACKAGES += \
    hostapd \
    wpa_supplicant \
    android.hardware.wifi@1.0.vendor \
    android.hardware.wifi@1.1.vendor \
    android.hardware.wifi@1.2.vendor \
    android.hardware.wifi@1.3.vendor \
    android.hardware.wifi@1.4.vendor \
    libkeystore-engine-wifi-hidl \
    libkeystore-wifi-hidl \
    libwifi-system-iface.vendor

# Camera
PRODUCT_PACKAGES += \
    android.hardware.camera.provider-service.samsung \
    libjsoncpp.vendor \
    libyuv.vendor \
    libjpeg.vendor

# Camera configuration
PRODUCT_PACKAGES += \
    sensor_config.xml

# OMX
PRODUCT_PACKAGES += \
    android.hardware.media.omx@1.0-service

# Power HAL
PRODUCT_PACKAGES += \
    android.hardware.power.stats@1.0-service.mock \
    android.hardware.power-V1-ndk_platform.vendor \
    android.hardware.power.stats@1.0.vendor \
    android.hardware.power-service.pixel-libperfmgr \
    libfmq.vendor

# Power hint
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/power/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json \

# Light HAL
PRODUCT_PACKAGES += \
    android.hardware.light-service.samsung

# Shims
PRODUCT_PACKAGES += \
    libui_shim.vendor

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
