#!/bin/bash
#
# Copyright (C) 2016 The CyanogenMod Project
# Copyright (C) 2017-2020 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

set -e

DEVICE=gta4lve
VENDOR=samsung

# Load extract_utils and do some sanity checks
MY_DIR="${BASH_SOURCE%/*}"
if [[ ! -d "${MY_DIR}" ]]; then MY_DIR="${PWD}"; fi

ANDROID_ROOT="${MY_DIR}/../../.."

HELPER="${ANDROID_ROOT}/tools/extract-utils/extract_utils.sh"
if [ ! -f "${HELPER}" ]; then
    echo "Unable to find helper script at ${HELPER}"
    exit 1
fi
source "${HELPER}"

# Blob fixups
function blob_fixup() {
    case "${1}" in
        *hwcomposer.ums512.so|*camera.ums512.so)
            [ -z "${2}" ] && return 0

            "${PATCHELF}" --add-needed \
                "libui_shim.so" \
                "${2}"
            ;;

        vendor/bin/hw/samsung.software.media.c2@1.0-service)
            [ -z "${2}" ] && return 0

            "${PATCHELF}" --add-needed \
                "libui_shim.so" \
                "${2}"

            "${PATCHELF}" --add-needed \
                "libbinder.so" \
                "${2}"
            ;;

        vendor/bin/hw/android.hardware.graphics.composer@2.1-service)
            [ -z "${2}" ] && return 0

            "${PATCHELF}" --replace-needed \
                "android.hardware.graphics.composer@2.1-resources.so" \
                "android.hardware.graphics.composer@2.1-v30.so" \
                "${2}"
            ;;

        *android.hardware.audio@6.0-impl.so|*android.hardware.audio@2.0-impl.so)
            [ -z "${2}" ] && return 0

            "${PATCHELF}" --add-needed \
                "libmedia_helper-v30.so" \
                "${2}"
            ;;
    esac
}

# Default to sanitizing the vendor folder before extraction
CLEAN_VENDOR=true

KANG=
SECTION=

while [ "${#}" -gt 0 ]; do
    case "${1}" in
        -n | --no-cleanup )
                CLEAN_VENDOR=false
                ;;
        -k | --kang )
                KANG="--kang"
                ;;
        -s | --section )
                SECTION="${2}"; shift
                CLEAN_VENDOR=false
                ;;
        * )
                SRC="${1}"
                ;;
    esac
    shift
done

if [ -z "${SRC}" ]; then
    SRC="adb"
fi

# Initialize the helper
setup_vendor "${DEVICE}" "${VENDOR}" "${ANDROID_ROOT}" false "${CLEAN_VENDOR}"

extract "${MY_DIR}/proprietary-files.txt" "${SRC}" "${KANG}" --section "${SECTION}"

"${MY_DIR}/setup-makefiles.sh"
