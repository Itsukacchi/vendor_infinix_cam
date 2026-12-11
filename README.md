# Prebuilt Stock Transsion Camera (`vendor_infinix_cam`)

Prebuilt **Transsion Stock Camera** (`com.transsion.camera`) with complete **Trancam Vendor AI/DSP Data Assets** extracted from **Infinix Note 30 (`X6833B`)** stock XOS firmware for MediaTek Helio G99 (`MT6789`) devices (**X6833B** & **X678B**).

---

## Repository Contents
* `Android.bp` — Soong build rules (`android_app_import` & `cc_prebuilt_library_shared`)
* `cam-vendor.mk` — Product packages, privapp-permissions, camera props & `/vendor/data/camera` copy rules
* `sepolicy/vendor/file_contexts` — SELinux context labels for `/vendor/data/camera`
* `patches/0001-X6833B-dts-and-cam.patch` — Device tree patch for `dtsaudio` postprocess & camera SELinux
* `proprietary/system/` — `TranssionCamera.apk`, `privapp-permissions`, & supplementary ArcSoft/Transsion `.so` libs
* `proprietary/vendor/data/camera/` — AI sky/portrait `.mnn`/`.tflite` models, Meishe LUTs (`.mslut`), Morpho & Vidhance stabilization calibrations/licenses, & watermarks

---

## Integration Guide
1. **Local Manifest (`.repo/local_manifests/infinix_cam.xml`):** Add remote `Itsukacchi` (`https://github.com/Itsukacchi`) and project `vendor_infinix_cam` (`path="vendor/infinix/cam"`, `revision="main"`), then run `git lfs install && repo sync vendor/infinix/cam`.
2. **Inherit in `device.mk`:** `$(call inherit-product-if-exists, vendor/infinix/cam/cam-vendor.mk)`
3. **Apply DT Patch (after `repo sync`):** `git -C device/infinix/X6833B apply ../../../vendor/infinix/cam/patches/0001-X6833B-dts-and-cam.patch`

## Maintainer
* **Itsuka (`Itsukacchi`)** — Source: Infinix Note 30 (`X6833B`)
