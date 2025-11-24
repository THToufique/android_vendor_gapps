#!/bin/bash

VENDOR_DIR="$(dirname "${BASH_SOURCE[0]}")"

echo "Reassembling split APK files..."

# Reassemble PrebuiltGmsCoreVic.apk
if [ -f "$VENDOR_DIR/product/packages/privileged_apps/PrebuiltGmsCoreVic/PrebuiltGmsCoreVic.apk.partaa" ]; then
    cat "$VENDOR_DIR/product/packages/privileged_apps/PrebuiltGmsCoreVic/PrebuiltGmsCoreVic.apk.part"* > "$VENDOR_DIR/product/packages/privileged_apps/PrebuiltGmsCoreVic/PrebuiltGmsCoreVic.apk"
    echo "✓ PrebuiltGmsCoreVic.apk reassembled"
fi

# Reassemble Phonesky.apk
if [ -f "$VENDOR_DIR/product/packages/privileged_apps/Phonesky/Phonesky.apk.partaa" ]; then
    cat "$VENDOR_DIR/product/packages/privileged_apps/Phonesky/Phonesky.apk.part"* > "$VENDOR_DIR/product/packages/privileged_apps/Phonesky/Phonesky.apk"
    echo "✓ Phonesky.apk reassembled"
fi

# Reassemble LatinImeGoogle.apk
if [ -f "$VENDOR_DIR/product/packages/apps/LatinIMEGooglePrebuilt/LatinImeGoogle.apk.partaa" ]; then
    cat "$VENDOR_DIR/product/packages/apps/LatinIMEGooglePrebuilt/LatinImeGoogle.apk.part"* > "$VENDOR_DIR/product/packages/apps/LatinIMEGooglePrebuilt/LatinImeGoogle.apk"
    echo "✓ LatinImeGoogle.apk reassembled"
fi

echo "APK reassembly complete!"
