#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Firmware for SpacemiT K3 Pico-ITX

PRODUCT_SOONG_NAMESPACES += vendor/rise/spacemit/k3

# rtw89 asks newest-first (RTW8852B_FW_FORMAT_MAX = 2 -> tries -2, then -1, then
# plain), so the set of files present decides which firmware runs. Ship -1 but
# NOT -2: with -2 available the driver loads 0.29.128.0 and the card scans without
# finding anything, while Bianbu on this same board runs -1.bin (0.29.29.15) and
# scans fine — its older driver stops at format 1. Omitting -2 lands our driver on
# the firmware known to work here.
PRODUCT_PACKAGES += \
    rtw8852b_fw.bin \
    rtw8852b_fw-1.bin

# Bluetooth RTL8852B firmware (btusb + btrtl, USB)
PRODUCT_PACKAGES += \
    rtl8852bu_fw.bin \
    rtl8852bu_config.bin

# Intel AX210 (8086:2725) Wi-Fi 6E firmware for the M.2 PCIe card
PRODUCT_PACKAGES += \
    iwlwifi-ty-a0-gf-a0-89.ucode \
    iwlwifi-ty-a0-gf-a0.pnvm

# Intel AX200 (8086:2723) Wi-Fi 6 firmware
PRODUCT_PACKAGES += \
    iwlwifi-cc-a0-77.ucode

# MediaTek MT7922 (MT7921E) and MT7925E Wi-Fi firmware come from the
# AOSP linux-firmware prebuilts (mediatek/... install paths).
PRODUCT_PACKAGES += \
    linux_firmware_mt7922 \
    linux_firmware_mt7925
