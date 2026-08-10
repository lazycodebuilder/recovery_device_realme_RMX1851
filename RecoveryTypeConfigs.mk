# ================================================================
# Copyright (C) 2024-2025 The TeamWin Recovery Project
# SPDX-License-Identifier: Apache-2.0
# ================================================================

# ================================================================
# Configuration Validation and Defaults
# ================================================================
# Supported recovery types
VALID_RECOVERY_TYPES := twrp pbrp ofrp shrp

# Validate recovery type
ifeq ($(filter $(LAZY_TARGET_RECOVERY_TYPE),$(VALID_RECOVERY_TYPES)),)
    $(warning Invalid recovery type specified for LAZY_TARGET_RECOVERY_TYPE. Supported types are: '$(VALID_RECOVERY_TYPES)'. Using default value: 'twrp'.)
    # Set default recovery type to 'twrp'
    LAZY_TARGET_RECOVERY_TYPE ?= twrp
endif

# Validate legacy build support value
ifeq ($(filter true false,$(LAZY_SUPPORT_LEGACY_BUILD)),)
    $(warning Invalid value for LAZY_SUPPORT_LEGACY_BUILD. Accepted values are 'true' or 'false'. Using default value: 'false'.)
    # Set default legacy build support to 'false'
    LAZY_SUPPORT_LEGACY_BUILD ?= false
endif

# Validate debug flag inclusion value
ifeq ($(filter true false,$(LAZY_INCLUDE_DEBUG_FLAGS)),)
    $(warning Invalid value for LAZY_INCLUDE_DEBUG_FLAGS. Accepted values are 'true' or 'false'. Using default value: 'false'.)
    # Set default debug flag inclusion to 'false'
    LAZY_INCLUDE_DEBUG_FLAGS ?= false
endif

# ================================================================
# Common Feature Configuration
# ================================================================
# Include Prebuilt ICU Libraries for Legacy Build
LAZY_INCLUDE_PREBUILT_ICU_LIBS := $(if $(filter true,$(LAZY_SUPPORT_LEGACY_BUILD)),true)

# FastbootD configuration based on recovery type and Legacy Support
LAZY_INCLUDE_FASTBOOTD := $(if $(filter shrp_true pbrp_true,$(LAZY_TARGET_RECOVERY_TYPE)_$(LAZY_SUPPORT_LEGACY_BUILD)),false,true)

# ================================================================
# Recovery Type Specific Configurations
# ================================================================
ifeq ($(LAZY_TARGET_RECOVERY_TYPE), twrp)
    ## TWRP Configuration
    ## TWRP-specific flags here
    # Add TW_DEVICE_VERSION
    TW_DEVICE_VERSION := v0.1.2 | LazymeaoProjects
    # Statusbar icons flags
    TW_STATUS_ICONS_ALIGN := center
    TW_CUSTOM_CPU_POS := 40
    TW_CUSTOM_CLOCK_POS := 300
    TW_CUSTOM_BATTERY_POS := 810
else ifeq ($(LAZY_TARGET_RECOVERY_TYPE), pbrp)
    ## PBRP Configuration
    # Disable default DM-Verity
    PB_DISABLE_DEFAULT_DM_VERITY := true
    # Disable default Treble compatibility
    PB_DISABLE_DEFAULT_TREBLE_COMP := true
    # Disable default AVB2 patching
    PB_DISABLE_DEFAULT_PATCH_AVB2 := true
    # Path to the torch (flashlight) LED
    PB_TORCH_PATH := "/sys/class/leds/led:torch_0"
    # Maximum brightness level for the torch LED
    PB_TORCH_MAX_BRIGHTNESS := 500
else ifeq ($(LAZY_TARGET_RECOVERY_TYPE), shrp)
    ## TWRP-specific flags here
    # Add TW_DEVICE_VERSION
    TW_DEVICE_VERSION := v0.1.2
    ## SHRP Configuration
    # Device codename
    SHRP_DEVICE_CODE := RMX1851
    # Path of your SHRP device tree
    SHRP_PATH := $(DEVICE_PATH)
    # Maintainer name
    SHRP_MAINTAINER := LazymeaoProjects
    # Recovery Type (for "About" section only)
    SHRP_REC_TYPE := SAR
    # Recovery path
    SHRP_REC := /dev/block/bootdevice/by-name/recovery
    # Use this flag only if SHRP_REC is set
    SHRP_HAS_RECOVERY_PARTITION := true
    ## Emergency DownLoad mode
    SHRP_EDL_MODE := 1
    # Internal storage path
    SHRP_INTERNAL := /sdcard
    # External SDcard path
    SHRP_EXTERNAL := /sdcard1
    # USB OTG path
    SHRP_OTG := /usb_otg
    # Flashlight
    SHRP_FLASH := 1
    ## For notch devices
    SHRP_NOTCH := true
    # SHRP Express, enables on-the-fly theme patching (also persistent) + persistent lock
    SHRP_EXPRESS := true
    # SHRP Express use Data save shrp files inside /data instead of /system
    # Note - SHRP_EXPRESS must be true to use this flag otherwise it won't work.
    SHRP_EXPRESS_USE_DATA := true
    # SHRP Dark mode, use this flag to have dark theme set by default
    SHRP_DARK := true
    # Custom led paths for flashlight
    SHRP_CUSTOM_FLASHLIGHT := true
    SHRP_FONP_1 := /sys/class/leds/led:torch_0/brightness
    SHRP_FONP_2 := /sys/class/leds/led:torch_1/brightness
    SHRP_FONP_3 := /sys/class/leds/led:switch_0/brightness
    # Max brightness of flashlight
    SHRP_FLASH_MAX_BRIGHTNESS := 500
    ## Addon - Substratum Overlay (OMS -Normal- disabler)
    SHRP_SKIP_DEFAULT_ADDON_1 := true
    # Addon - Substratum Overlay (OMS -legacy- disabler)
    SHRP_SKIP_DEFAULT_ADDON_2 := true
    # Addon - Clear Fingerprint (remove fingerprint lock from system)
    # To store this addon into the recovery ramdisk instead set to "true" here.
    INC_IN_REC_ADDON_3 := true
    # Addon - Force Encryption (remove force encryption from your device)
    # To store this addon into the recovery ramdisk instead set to "true" here.
    INC_IN_REC_ADDON_4 := true
    # To hide the prebuilt magisk flash option from recovery, set value to "true".
    SHRP_EXCLUDE_MAGISK_FLASH := true
endif
