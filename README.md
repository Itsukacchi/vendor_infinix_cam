# Prebuilt Stock Transsion Camera (`vendor_infinix_cam`)

Prebuilt **Transsion Stock Camera** (`com.transsion.camera`) extracted from **Infinix Note 30 (`X6833B`)** stock firmware, packaged as a standalone AOSP vendor repository for MediaTek Helio G99 (`MT6789`) devices such as **Infinix Note 30 (`X6833B`)** and **Infinix Note 30 Pro (`X678B`)**.

---

## Repository Contents

```text
vendor/infinix/cam/
├── Android.bp                  # Soong build rules (android_app_import & cc_prebuilt_library_shared)
├── cam-vendor.mk               # Product packages, privapp-permissions copy rules & camera system props
├── README.md
└── proprietary/
    └── system/
        ├── etc/permissions/
        │   └── privapp-permissions-com.transsion.camera.xml
        ├── lib64/              # Missing Transsion & ArcSoft calibration/data shared libraries
        └── priv-app/TranssionCamera/
            └── TranssionCamera.apk
```

### Key Features
* **Presigned & Preprocessed APK (`targetSdkVersion 33`):** Preserves original Transsion v2/v3 APK signatures (`presigned: true`, `preprocessed: true`) and disables dexpreopt to avoid signature invalidation.
* **Automatic Camera Override:** Automatically replaces default AOSP/LineageOS cameras (`overrides: ["Camera2", "Aperture", "Glimpse"]`).
* **Auxiliary & Privileged Camera Whitelisting:** Sets `persist.vendor.camera.privapp.list=com.transsion.camera` and `vendor.camera.aux.packagelist=com.transsion.camera` so multi-lens switching and high-res modes work properly.
* **Conflict-Free Shared Libraries:** Includes only supplementary Transsion/ArcSoft `.so` libraries not already defined in standard device vendor trees, built with `check_elf_files: false`.

---

## Integration Guide (For Any AOSP / LineageOS-Based ROM)

### 1. Add to Local Manifest
Create or edit `.repo/local_manifests/infinix_cam.xml` in your ROM source root:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
    <remote name="Itsukacchi"
            fetch="[https://github.com/Itsukacchi](https://github.com/Itsukacchi)" />

    <project path="vendor/infinix/cam"
             name="vendor_infinix_cam"
             remote="Itsukacchi"
             revision="main" />
</manifest>
```

Then sync the repository (ensure **Git LFS** is installed so the 511 MB APK downloads properly):
```bash
git lfs install
repo sync -c -j$(nproc --all) vendor/infinix/cam
```

### 2. Inherit in Device Tree (`device.mk`)
Add the following line to your device makefile (e.g., `device/infinix/X6833B/device.mk` or `device/infinix/X678B/device.mk`):

```makefile
# Transsion Stock Camera
$(call inherit-product-if-exists, vendor/infinix/cam/cam-vendor.mk)
```

### 3. Required SELinux Policy (`sepolicy/vendor/trancamserver.te`)
Ensure your device vendor sepolicy allows `priv_app` to communicate with `trancamserver` and access `/data/vendor/camera`:

```te
binder_call(priv_app, trancamserver)
allow priv_app hal_trancamserver_hwservice:hwservice_manager find;
allow priv_app transsion_camera_data_file:dir { search getattr open read write add_name };
allow priv_app transsion_camera_data_file:file { getattr open read write create };
```

---

## Maintainer & Credits
* **Maintainer:** Itsuka (`Itsukacchi`)
* **Source Firmware:** Infinix Note 30 (`X6833B`) Stock XOS
