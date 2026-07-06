$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product-if-exists, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product-if-exists, vendor/samsung/a05s/device-vendor.mk)

# Inherit device configuration
$(call inherit-product, device/samsung/a05s/device.mk)

PRODUCT_NAME := lineage_a05s
PRODUCT_DEVICE := a05s
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A057F

TARGET_BOOT_ANIMATION_RES := 1080

# Build boot image from prebuilt kernel (TARGET_PREBUILT_KERNEL)
PRODUCT_BUILD_BOOT_IMAGE := true
