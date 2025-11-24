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
    GoogleOneTimeInitializer \
    GoogleRestorePrebuilt \
    GoogleServicesFramework \
    PartnerSetupPrebuilt \
    Phonesky \
    PrebuiltGmsCoreVic \
    SettingsIntelligenceGooglePrebuilt

# System_ext Privileged Apps
PRODUCT_PACKAGES += \
    NexusLauncherRelease \
    SetupWizardPixelPrebuilt \
    WallpaperPickerGoogleRelease

# Copy permission files
PRODUCT_COPY_FILES += \
    vendor/gapps/product/blobs/etc/permissions/com.google.android.gms.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.gms.xml \
    vendor/gapps/product/blobs/etc/permissions/com.android.vending.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.android.vending.xml \
    vendor/gapps/product/blobs/etc/permissions/com.google.android.gsf.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.gsf.xml \
    vendor/gapps/product/blobs/etc/permissions/com.google.android.apps.setupwizard.searchselector.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.apps.setupwizard.searchselector.xml \
    vendor/gapps/product/blobs/etc/permissions/privapp-permissions-gms-minimal.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-gms-minimal.xml \
    vendor/gapps/system_ext/blobs/etc/permissions/privapp-permissions-google-se.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-google-se.xml
