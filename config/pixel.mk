WITH_GMS ?= true

ifeq ($(WITH_GMS),true)
$(call inherit-product, vendor/pixel/clocks/products/clocks.mk)
$(call inherit-product, vendor/pixel/gms/products/gms.mk)
$(call inherit-product, vendor/pixel/gsans/products/gsans.mk)
$(call inherit-product, vendor/pixel/launcher/products/launcher.mk)
$(call inherit-product, vendor/pixel/sounds/products/sounds.mk)
$(call inherit-product, vendor/pixel/themepicker/products/themepicker.mk)
endif
