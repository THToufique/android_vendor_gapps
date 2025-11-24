# Minimal GMS Package

A minimal Google Mobile Services package containing NikGapps Core apps and essential Google apps.

## Included Apps

### NikGapps Core (6 apps)
- **GmsCore** (PrebuiltGmsCoreVic) - Google Play Services
- **GooglePlayStore** (Phonesky) - Google Play Store
- **GoogleServicesFramework** - Google Services Framework
- **GoogleCalendarSyncAdapter** - Calendar sync
- **GoogleContactsSyncAdapter** - Contacts sync
- **ExtraFiles** - Additional required files

### Essential Google Apps (from GMS)
- **NexusLauncherRelease** - Pixel Launcher
- **SettingsIntelligenceGooglePrebuilt** - Settings Intelligence
- **SoundPickerPrebuilt** - Sound Picker
- **LatinIMEGooglePrebuilt** - Gboard (Google Keyboard)

## Installation

### Method 1: Clone to vendor directory

```bash
# Navigate to your ROM source root
cd /path/to/rom/source

# Clone this repository to vendor/gms_minimal
git clone <repository-url> vendor/gms_minimal
```

### Method 2: Manual copy

```bash
# Copy the gms_minimal folder to your ROM's vendor directory
cp -r gms_minimal /path/to/rom/source/vendor/
```

## Usage in Device Tree

Add the following line to your device tree makefile (e.g., `device.mk` or `device_vendor.mk`):

```makefile
# Include Minimal GMS
$(call inherit-product, vendor/gms_minimal/gms_minimal.mk)
```

### Example device.mk

```makefile
# Device configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device
$(call inherit-product, device/manufacturer/codename/device.mk)

# Include Minimal GMS
$(call inherit-product, vendor/gms_minimal/gms_minimal.mk)

# Device identifier
PRODUCT_NAME := lineage_codename
PRODUCT_DEVICE := codename
PRODUCT_BRAND := Manufacturer
PRODUCT_MODEL := Device Name
PRODUCT_MANUFACTURER := Manufacturer
```

## Structure

```
gms_minimal/
├── gms_minimal.mk                    # Main makefile
├── README.md                         # This file
├── product/
│   ├── packages/
│   │   ├── apps/
│   │   │   ├── GoogleCalendarSyncAdapter/
│   │   │   ├── GoogleContactsSyncAdapter/
│   │   │   ├── LatinIMEGooglePrebuilt/
│   │   │   └── SoundPickerPrebuilt/
│   │   └── privileged_apps/
│   │       ├── GoogleServicesFramework/
│   │       ├── Phonesky/
│   │       ├── PrebuiltGmsCoreVic/
│   │       └── SettingsIntelligenceGooglePrebuilt/
│   └── blobs/
│       └── etc/
│           └── permissions/
│               ├── com.google.android.gms.xml
│               ├── com.android.vending.xml
│               ├── com.google.android.gsf.xml
│               └── privapp-permissions-gms-minimal.xml
└── system_ext/
    ├── packages/
    │   └── privileged_apps/
    │       └── NexusLauncherRelease/
    └── blobs/
        └── etc/
            └── permissions/
                └── privapp-permissions-google-se.xml
```

## Building

After adding to your device tree, build your ROM normally:

```bash
# Setup environment
. build/envsetup.sh

# Choose your device
lunch lineage_codename-userdebug

# Build
mka bacon
```

## Notes

- All apps are presigned and will be installed as system apps
- Proper permissions are configured for privileged apps
- Compatible with Android 12+ (API 31+)
- Minimal footprint compared to full GApps packages

## Credits

- NikGapps Core apps from NikGapps project
- Essential Google apps from hentaiOS GMS repository
