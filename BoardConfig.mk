-include vendor/samsung/a05s/BoardConfigVendor.mk

DEVICE_PATH := device/samsung/a05s

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_BOARD_PLATFORM := bengal
TARGET_BOOTLOADER_BOARD_NAME := a05s

TARGET_NO_BOOTLOADER := true

# A/B (seamless updates) — включаем сразу, так как устройство только AB
AB_OTA_UPDATER := true
TARGET_USES_AB_OTA := true

# Заглушки под партиции (без реальных размеров пока не нужны)
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_VENDORIMAGE_PARTITION_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor

# ------------------------------------------------------------------
# KERNEL — вариант A: PREBUILT (стоковый/уже собранный boot.img)
# Быстрый путь, чтобы разблокировать сборку системных образов,
# не разбираясь пока с toolchain/defconfig.
# ------------------------------------------------------------------
# Kernel — prebuilt (Image with appended DTB)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel

BOARD_KERNEL_CMDLINE := console=ttyMSM0,115200n8 androidboot.hardware=qcom \
    androidboot.memcg=1 lpm_levels.sleep_disabled=1 \
    service_locator.enable=1 swiotlb=2048 \
    loop.max_part=7 cgroup.memory=nokmem,nosocket \
    androidboot.usbcontroller=a600000.dwc3

BOARD_KERNEL_BASE        := 0x00000000
BOARD_KERNEL_PAGESIZE    := 4096
BOARD_RAMDISK_OFFSET     := 0x02400000
BOARD_KERNEL_OFFSET      := 0x00080000
BOARD_KERNEL_TAGS_OFFSET := 0x01e00000

BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)

BOARD_BOOTIMG_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)

# DTB appended в kernel — отдельный include не нужен
BOARD_INCLUDE_DTB_IN_BOOTIMG := false

# DTBO отдельный образ
BOARD_INCLUDE_DTBO_IN_BOOTIMG := true
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
# ------------------------------------------------------------------
# KERNEL — вариант B: SOURCE BUILD (Samsung 5.15.180 GKI 2.0)
# Раскомментируй, когда будешь собирать из исходников, и закомментируй
# TARGET_PREBUILT_KERNEL выше — они взаимоисключающие.
# ------------------------------------------------------------------
# TARGET_KERNEL_SOURCE := kernel/samsung/a05s
# TARGET_KERNEL_CONFIG := vendor/bengal-perf_defconfig
# TARGET_KERNEL_ARCH := arm64
# TARGET_KERNEL_HEADER_ARCH := arm64
# KERNEL_TOOLCHAIN := $(DEVICE_PATH)/../../../prebuilts/clang/host/linux-x86/clang-r450784e
# TARGET_KERNEL_CLANG_VERSION := r450784e
# BOARD_KERNEL_IMAGE_NAME := Image
# TARGET_USES_MKE2FS := true

# ------------------------------------------------------------------
# DTBO / VBMETA — нужны в обоих вариантах
# ------------------------------------------------------------------
BOARD_AVB_ENABLE := true
BOARD_AVB_ALGORITHM := SHA256_RSA2048
BOARD_AVB_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_BOOT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_BOOT_ROLLBACK_INDEX := 0
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 1

# ------------------------------------------------------------------
# RECOVERY
# ------------------------------------------------------------------
# Для A/B устройств recovery встроен в boot.img
TARGET_NO_RECOVERY := true
BOARD_USES_RECOVERY_AS_BOOT := true

# Указываем путь к fstab для recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab

# Отключаем selinux в recovery для тестирования
BOARD_SUPPRESS_SECURE_ERASE := true
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
BOARD_HAS_LARGE_FILESYSTEM := true

# Для работы с A/B разделами в recovery
BOARD_USES_RECOVERY_AS_BOOT := true
BOARD_USES_GENERIC_AB := true

# Опционально: кастомизация recovery
# BOOTLOADER_MESSAGE_OFFSET := 0
# TARGET_RECOVERY_UI_LIB := librecovery_ui_samsung
