#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The CyanogenMod Project
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/samsung/gta4lve',
    'hardware/samsung',
]

def lib_fixup_vendor_suffix(lib: str, partition: str, *args, **kwargs):
    return f'{lib}_{partition}' if partition == 'vendor' else None

lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
    'libcodec2_vndk': lib_fixup_vendor_suffix,
    'android.hardware.power-V1-ndk_platform': lib_fixup_vendor_suffix,
    'libcodec2_hidl@1.0': lib_fixup_vendor_suffix,
    'libcodec2_hidl@1.1': lib_fixup_vendor_suffix,
}  # fmt: skip

blob_fixups: blob_fixups_user_type = {
    (
        'vendor/lib/hw/hwcomposer.ums512.so',
        'vendor/lib64/hw/hwcomposer.ums512.so',
        'vendor/lib/hw/camera.ums512.so',
        'vendor/lib64/hw/camera.ums512.so',
    ): blob_fixup()
        .add_needed('libui_shim.so'),
    'vendor/bin/hw/samsung.software.media.c2@1.0-service': blob_fixup()
        .add_needed('libui_shim.so')
        .add_needed('libbinder.so'),
    (
        'vendor/lib64/libcodec2_vndk.so',
        'vendor/lib/libcodec2_vndk.so', 
     ): blob_fixup()
        .add_needed('libui_shim.so'),
    'vendor/bin/hw/android.hardware.graphics.composer@2.3-service': blob_fixup()
        .replace_needed(
            'android.hardware.graphics.composer@2.1-resources.so',
            'android.hardware.graphics.composer@2.1-v30.so',
        ),
    (
        'vendor/lib/hw/android.hardware.audio@6.0-impl.so',
        'vendor/lib64/hw/android.hardware.audio@6.0-impl.so',
        'vendor/lib/hw/android.hardware.audio@2.0-impl.so',
        'vendor/lib64/hw/android.hardware.audio@2.0-impl.so',
    ): blob_fixup()
        .add_needed('libmedia_helper-v30.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'gta4lve',
    'samsung',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
