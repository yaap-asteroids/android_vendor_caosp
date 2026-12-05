# Clean lightweight CAOSP Pixel layer

# Bootanimation
ifneq ($(WITH_LINEAGE_BOOTANIMATION),true)
$(call soong_config_set_bool,vendor_caosp,use_caosp_bootanimation,true)
ifeq ($(strip $(TARGET_SCREEN_WIDTH)),)
    $(warning "TARGET_SCREEN_WIDTH is undefined, assuming 1080p")
else
    $(call soong_config_set,vendor_caosp,bootanimation_res,$(TARGET_SCREEN_WIDTH))
endif

PRODUCT_PACKAGES += \
    bootanimation_caosp
endif

# Charger
PRODUCT_PACKAGES += \
    caosp_charger_animation \
    caosp_charger_animation_vendor

# Enable Material Design 3 Expressive
PRODUCT_PRODUCT_PROPERTIES += \
    is_expressive_design_enabled=true

# Call Recording
TARGET_CALL_RECORDING_SUPPORTED ?= true

ifneq ($(TARGET_CALL_RECORDING_SUPPORTED),false)
PRODUCT_COPY_FILES += \
    vendor/caosp/config/permissions/com.google.android.apps.dialer.call_recording_audio.features.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.apps.dialer.call_recording_audio.features.xml
endif

# GMS & Pixel apps
include vendor/caosp/config/pixel.mk

# Hardware permissions for SystemUI / Settings
PRODUCT_COPY_FILES += \
    vendor/caosp/config/permissions/privapp-permissions-lineagehw.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-lineagehw.xml

# Google Photos Pixel Exclusive XML
PRODUCT_COPY_FILES += \
    vendor/caosp/prebuilt/common/etc/sysconfig/pixel_2016_exclusive.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/pixel_2016_exclusive.xml

# Oh My Font (SF Pro, SF Pro Rounded, New York, SF Mono, Courier Prime)
PRODUCT_COPY_FILES += \
    vendor/caosp/prebuilt/common/fonts/OMF-Regular.ttc:$(TARGET_COPY_OUT_PRODUCT)/fonts/OMF-Regular.ttc \
    vendor/caosp/prebuilt/common/fonts/OMF-Italic.ttc:$(TARGET_COPY_OUT_PRODUCT)/fonts/OMF-Italic.ttc \
    vendor/caosp/prebuilt/common/fonts/NOTICE.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts/omf/NOTICE.txt \
    vendor/caosp/prebuilt/common/fonts/LICENSE-CourierPrime-OFL-1.1.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts/omf/LICENSE-CourierPrime-OFL-1.1.txt \
    vendor/caosp/prebuilt/common/fonts/LICENSE-Apache-2.0.txt:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts/omf/LICENSE-Apache-2.0.txt

# Overlays
PRODUCT_PACKAGES += \
    FrameworkOverlayCaosp \
    GoogleDialerOverlayCaosp \
    SettingsOverlayCaosp

# Quick Tap
ifneq ($(TARGET_SUPPORTS_QUICK_TAP),false)
PRODUCT_PACKAGES += \
    ColumbusService
endif

# Soong config variables
SOONG_CONFIG_NAMESPACES += lineageGlobalVars
SOONG_CONFIG_lineageGlobalVars += \
    spoof_first_api_level_32
SOONG_CONFIG_lineageGlobalVars_spoof_first_api_level_32 := $(SPOOF_FIRST_API_LEVEL_32)
