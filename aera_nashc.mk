#
# AERA Recovery product for Realme 8 (RMX3085 / RMX3085L1 / nashc)
# SPDX-License-Identifier: GPL-3.0-or-later
#

LOCAL_PATH := device/realme/nashc

$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_DEVICE := nashc
PRODUCT_NAME := aera_nashc
PRODUCT_BRAND := Realme
PRODUCT_MODEL := RMX3085
PRODUCT_MANUFACTURER := realme
PRODUCT_RELEASE_NAME := nashc
PRODUCT_GMS_CLIENTID_BASE := android-realme
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
PRODUCT_ENABLE_UFFD_GC := false

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=realme/RMX3085/RMX3085L1:13/SP1A.210812.016/R.1913398-178f6:user/release-keys \
    DeviceName=RMX3085L1 \
    DeviceProduct=RMX3085 \
    SystemDevice=RMX3085L1 \
    SystemName=RMX3085

# AERA UI and device features
AERA_MAINTAINER := AdamNub
AERA_SCREEN_H := 2400
AERA_STATUS_H := 115
AERA_HIDE_NOTCH := 1
AERA_STATUS_INDENT_LEFT := 160
AERA_STATUS_INDENT_RIGHT := 48
AERA_OPTIONS_LIST_NUM := 6
AERA_USE_GREEN_LED := 0

# Dynamic partition / filesystem behavior
AERA_ENABLE_ALL_PARTITION_TOOLS := 1
AERA_ENABLE_LPTOOLS := 1
AERA_WORKAROUND_BACKUP_BUG := 1
AERA_FORCE_DATA_FORMAT_F2FS := 1
AERA_UNBIND_SDCARD_F2FS := 1
AERA_WIPE_METADATA_AFTER_DATAFORMAT := 1
AERA_BIND_MOUNT_SDCARD_ON_FORMAT := 1
AERA_UNMOUNT_SDCARDS_BEFORE_REBOOT := 1
AERA_DYNAMIC_FULL_SIZE := 10200547328
AERA_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO := 1
AERA_NO_RELOAD_AFTER_DECRYPTION := 1
AERA_NO_TREBLE_COMPATIBILITY_CHECK := 1
AERA_ENABLE_FRP_WIPE := 1
AERA_USE_LZ4_COMPRESSION := 1
AERA_ENABLE_WLAN := 1
AERA_STATUS_ICONS_ALIGN := center
