# AERA Recovery — Realme 8 (nashc)

Device tree for Realme 8 / RMX3085 / RMX3085L1, MediaTek MT6785 (Helio G95).

## Product and build
- Product: `aera_nashc`
- Current bring-up lunch target: `aera_nashc-bp1a-userdebug`
- Non-A/B device, dynamic partitions, dedicated 128 MiB recovery partition.
- Linux 4.19 non-GKI kernel; Trustonic TEE and MTK WMT support.

```sh
export AERA_BUILD_DEVICE=nashc
source build/envsetup.sh
lunch aera_nashc-bp1a-userdebug
mka adbd recoveryimage
```

Output: `out/target/product/nashc/recovery.img`.

## Ramdisk-size fix (Mali EGL)
The previous tree copied a 39,096,640-byte `libGLES_mali.so` into
`recovery/root/vendor/lib64/egl/`. The same Mali library already exists in the
phone's stock vendor partition at `/vendor/lib64/egl/libGLES_mali.so`.
The duplicate ramdisk copy is intentionally omitted in this new tree to avoid
inflating recovery.img. Mali EGL, allocator/mapper configuration and GPU init
scripts are retained. The recovery fstab includes the logical vendor mount at
`/vendor`; graphics startup must occur only after that real vendor partition is
mounted. Confirm `/vendor/lib64/egl/libGLES_mali.so` and allocator startup on
device before treating GPU acceleration as verified.

## Preserved device features
The tree carries AERA product configuration, recovery fstab/flags, USB and
Wi-Fi init, Trustonic/Keymaster startup, MTK WMT firmware setup, graphics
allocator configuration, and partition-tool settings. Optional AERA framework
integrations such as ttyd, rclone, browser and Telegram are controlled by the
AERA framework source, not this device repository.

## Validation required
This GitHub tree has not been freshly built or hardware-tested. Before flashing,
verify ramdisk contents and image size, then test recovery boot, touch/display,
LVGL EGL, USB/ADB, Wi-Fi, Trustonic decryption, and logical partition mounts.
Keep a known-good recovery image and backup.
