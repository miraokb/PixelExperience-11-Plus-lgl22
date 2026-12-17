# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit device configuration
$(call inherit-product, device/lge/lgl22/lgl22.mk)

## Device identifier. This must come after all inclusions
PRODUCT_DEVICE := lgl22
PRODUCT_NAME := lineage_lgl22
PRODUCT_BRAND := LGE
PRODUCT_MODEL := LGL22
PRODUCT_MANUFACTURER := lge

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="g2_jp_kdi-user 4.4.2 KOT49I.LGL2220d release-keys"

BUILD_FINGERPRINT := lge/g2_jp_kdi/g2:4.4.2/KOT49I.LGL2220d/1418976314:user/release-keys
