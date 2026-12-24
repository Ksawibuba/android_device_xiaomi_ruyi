# Device tree for Xiaomi MIX Flip (ruyi)

Android 17 (QPR2 based ROMs), one build for both the global and the China model.

**Status: never compiled to completion and never booted.** Everything here was
checked statically only. Expect build errors and bringup work.

| | |
| :-- | :-- |
| SoC | Snapdragon 8 Gen 3 (SM8650, pineapple) |
| Main display | 1224x2912, 120 Hz |
| Cover display | 1208x1392, 120 Hz |
| Models | 2405CPX3DG (global), 2405CPX3DC (China) |
| Blobs and kernel | OS4.0.2.0.XNIMIXM (global), Android 17 |
| China reference | OS4.0.3.0.XNICNXM |

## Syncing

    mkdir -p .repo/local_manifests
    curl -L -o .repo/local_manifests/ruyi.xml https://raw.githubusercontent.com/Ksawibuba/android_device_xiaomi_ruyi/lineage-24.0/local_manifests/ruyi.xml
    repo sync -c -j8

Products: `custom_ruyi` (PixelOS) and `lineage_ruyi` (LineageOS). For another
ROM copy one of them and change the inherited `vendor/<rom>` config.

The camera needs `libui` to keep the Android 16 `GraphicBuffer` size, otherwise
the camera HAL corrupts its heap. If the ROM does not have the change yet:

    cd frameworks/native && git am ../../device/xiaomi/ruyi/patches/frameworks_native/*.patch

The Wi-Fi Display blobs link `libaudiofoundation_system`, which only exists in
QPR2 sources. On older Android 17 sources remove `lib_fixup_audio_system` from
`sm8650-common/extract-files.py` and run `setup-makefiles.py` again.

## Installing

Be on HyperOS OS4 (Android 17) **of the phone's own region** first. Modem and
other firmware images are not part of the build. The kernel and all modules are
the stock prebuilts from `device/xiaomi/ruyi-kernel`.

## Global and China

The kernel is identical in both firmwares, and the blobs differ only by build
and small config values, so the global set is used for both. At boot
`ro.boot.hwc` selects:

- model and product name, radio region, secure element types (`libinit`)
- dual SIM without eSIM on the China model (`FrameworksResRuyiCN` overlay)

## Left out on purpose

- StrongBox and Weaver (NXP secure element), Xiaomi TEE services: keys use the
  regular Qualcomm TEE.
- Xiaomi face unlock and media event services, which need HyperOS.
- Tent mode device state, unknown to AOSP.

## Updating the blobs

    ./extract-files.py /path/to/firmware/dump

Run the one in `device/xiaomi/sm8650-common` too.

## Credits

Common tree and part of the fixups come from
[onelots](https://github.com/onelots) and the LineageOS contributors.
