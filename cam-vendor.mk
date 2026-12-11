PRODUCT_PACKAGES += \
    TranssionCamera \
    libarcsoft_chart_free_calibration \
    libarcsoft_dualcam_wt_calibration \
    libarcsoft_dualcam_wt_verification \
    libtran_camprofiles \
    libtrancamapp_filelockmgr \
    libtranssion_cali_veri \
    vendor.transsion.hardware.trandatacenter@1.0

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/proprietary/system/etc/permissions,$(TARGET_COPY_OUT_SYSTEM)/etc/permissions)

PRODUCT_SYSTEM_PROPERTIES += \
    ro.camera.sound.forced=0 \
    persist.vendor.camera.privapp.list=com.transsion.camera \
    vendor.camera.aux.packagelist=com.transsion.camera

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/proprietary/vendor,$(TARGET_COPY_OUT_VENDOR))
