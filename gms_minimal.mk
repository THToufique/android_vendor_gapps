# Minimal GMS Package
# NikGapps Core + Essential Google Apps

# Product Apps
PRODUCT_PACKAGES += \
    GoogleCalendarSyncAdapter \
    GoogleContactsSyncAdapter \
    LatinIMEGooglePrebuilt \
    SoundPickerPrebuilt

# Product Privileged Apps
PRODUCT_PACKAGES += \
    GoogleServicesFramework \
    Phonesky \
    PrebuiltGmsCoreVic \
    SettingsIntelligenceGooglePrebuilt

# System_ext Privileged Apps
PRODUCT_PACKAGES += \
    NexusLauncherRelease

# Copy permission files
PRODUCT_COPY_FILES += \
    vendor/gms_minimal/product/blobs/etc/permissions/com.google.android.gms.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.gms.xml \
    vendor/gms_minimal/product/blobs/etc/permissions/com.android.vending.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.android.vending.xml \
    vendor/gms_minimal/product/blobs/etc/permissions/com.google.android.gsf.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.gsf.xml \
    vendor/gms_minimal/product/blobs/etc/permissions/privapp-permissions-gms-minimal.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-gms-minimal.xml \
    vendor/gms_minimal/system_ext/blobs/etc/permissions/privapp-permissions-google-se.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-google-se.xml
