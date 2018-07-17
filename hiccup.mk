HICCUP_FRAMEWORK_DIR := vendor/fairphone/hiccup/

# Force enable Hiccup: Set ro.hiccup.force_enable to 1 to force enable Hiccup. Set
# to 0 to let the user enable/disable Hiccup.
PRODUCT_PROPERTY_OVERRIDES += \
    persist.fp.hiccup.present=1 \
    persist.fp.hiccup.logging=0 \
    ro.fp.hiccup.force_enable=0

PRODUCT_COPY_FILES= \
    $(HICCUP_FRAMEWORK_DIR)/init.fp.hiccup.rc:system/etc/init/init.fp.hiccup.rc \
    $(HICCUP_FRAMEWORK_DIR)/frameworks/com.fairphone.hiccup.xml:system/etc/permissions/com.fairphone.hiccup.xml

# Hiccup specific SELinux policy variable definitions
BOARD_SEPOLICY_DIRS += \
    $(HICCUP_FRAMEWORK_DIR)/sepolicy

BOARD_SEPOLICY_UNION += \
    property_contexts \
    property.te \
    service_contexts \
    service.te \
    file_contexts \
    hiccup.te \

PRODUCT_PACKAGES += \
    com.fairphone.hiccup \
    Hiccup \
    hiccupd
