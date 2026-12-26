#!/bin/bash
exec > >(tee /home/antigravity/build_repack.log) 2>&1
rm -f /home/antigravity/build.exit

echo "=== Repack build started at $(date -u) ==="
cd /home/antigravity/fox || { echo "1" > /home/antigravity/build.exit; exit 1; }

export PATH="$HOME/.local/bin:$PATH"
export ALLOW_MISSING_DEPENDENCIES=true
export FOX_BUILD_DEVICE="on7xelte"
export LC_ALL="C"

set +e
source build/envsetup.sh
export FOX_REMOVE_ZIP_BINARY=1
lunch twrp_on7xelte-eng
LUNCH_RC=$?
echo "=== lunch exited with $LUNCH_RC ==="
if [ $LUNCH_RC -ne 0 ]; then
    echo "$LUNCH_RC" > /home/antigravity/build.exit
    exit $LUNCH_RC
fi

# Re-export after vendorsetup/lunch just in case
export FOX_REMOVE_ZIP_BINARY=1

rm -f out/target/product/on7xelte/obj/PACKAGING/recovery_intermediates/ramdisk_files-timestamp \
      out/target/product/on7xelte/ramdisk-recovery.img \
      out/target/product/on7xelte/recovery.img

mka adbd recoveryimage
BUILD_RC=$?
echo "=== mka exited with $BUILD_RC at $(date -u) ==="
echo "$BUILD_RC" > /home/antigravity/build.exit
exit $BUILD_RC
