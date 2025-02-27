#Build changelog
PRODUCT_PACKAGES += \
    Changelog.txt

# Extra packages
PRODUCT_PACKAGES += \
    AvatarPicker \
    MatLog

# Disable touch video heatmap to reduce latency, motion jitter, and CPU usage
# on supported devices with Deep Press input classifier HALs and models
PRODUCT_PRODUCT_PROPERTIES += \
    ro.input.video_enabled=false
