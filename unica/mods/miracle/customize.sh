SKIPUNZIP=1

# 2026 Audio Pack
LOG_STEP_IN "- Adding 2026 Audio Pack"

DELETE_FROM_WORK_DIR "system" \
    "system/hidden/INTERNAL_SDCARD/Music/Samsung/Over_the_Horizon.mp3"

ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/hidden/INTERNAL_SDCARD/Music/Samsung/Over_the_Horizon.m4a" \
    0 0 644 "u:object_r:system_file:s0"

DELETE_FROM_WORK_DIR "system" "system/media/audio/notifications"
DELETE_FROM_WORK_DIR "system" "system/media/audio/ringtones"

if $TARGET_AUDIO_SUPPORT_ACH_RINGTONE; then
    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/etc/ringtones_count_list.txt" \
        0 0 644 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/media/audio/notifications" \
        0 0 755 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/media/audio/ringtones" \
        0 0 755 "u:object_r:system_file:s0"

    SET_PROP "vendor" "ro.config.ringtone" "ACH_Galaxy_Bells.ogg"
    SET_PROP "vendor" "ro.config.notification_sound" "ACH_Brightline.ogg"
    SET_PROP "vendor" "ro.config.alarm_alert" "ACH_Morning_Xylophone.ogg"
    SET_PROP "vendor" "ro.config.media_sound" "Media_preview_Over_the_horizon.ogg"
    SET_PROP "vendor" "ro.config.ringtone_2" "ACH_Atomic_Bell.ogg"
    SET_PROP "vendor" "ro.config.notification_sound_2" "ACH_Three_Star.ogg"
else
    ADD_TO_WORK_DIR "a56xnaxx" "system" \
        "system/etc/ringtones_count_list.txt" \
        0 0 644 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "a56xnaxx" "system" \
        "system/media/audio/notifications" \
        0 0 755 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "a56xnaxx" "system" \
        "system/media/audio/ringtones" \
        0 0 755 "u:object_r:system_file:s0"

    SET_PROP "vendor" "ro.config.ringtone" "ACH_Galaxy_Bells.ogg"
    SET_PROP "vendor" "ro.config.notification_sound" "ACH_Spaceline.ogg"
    SET_PROP "vendor" "ro.config.alarm_alert" "ACH_Homecoming.ogg"
    SET_PROP "vendor" "ro.config.media_sound" "Media_preview_Over_the_horizon.ogg"
    SET_PROP "vendor" "ro.config.ringtone_2" "ACH_Atomic_Bell.ogg"
    SET_PROP "vendor" "ro.config.notification_sound_2" "ACH_Signal.ogg"
fi

ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/media/audio/ui/Media_preview_Over_the_horizon.ogg" \
    0 0 644 "u:object_r:system_file:s0"

APPLY_PATCH "system" \
    "system/priv-app/SecSoundPicker/SecSoundPicker.apk" \
    "$MODPATH/brandsound/SecSoundPicker.apk/0001-Enable-SUPPORT_SAMSUNG_BRAND_SOUND_ONEUI_7.patch"

LOG_STEP_OUT

# Adaptive colour tone
LOG_STEP_IN "- Adding Adaptive colour tone feature"

if [ "$SOURCE_PLATFORM_SDK_VERSION" -ge "36" ]; then
    LOG "- Keeping native Android 16 adaptive display implementation"
else
    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/etc/permissions/privapp-permissions-com.samsung.android.sead.xml" \
        0 0 644 "u:object_r:system_file:s0"

    ADD_TO_WORK_DIR "m2qxxx" "system" \
        "system/priv-app/EnvironmentAdaptiveDisplay/EnvironmentAdaptiveDisplay.apk" \
        0 0 644 "u:object_r:system_file:s0"

    APPLY_PATCH "system" \
        "system/priv-app/EnvironmentAdaptiveDisplay/EnvironmentAdaptiveDisplay.apk" \
        "$MODPATH/ead_app/EnvironmentAdaptiveDisplay.apk/0001-Fix-resource-IDs-mismatch.patch"

    if $TARGET_LCD_SUPPORT_MDNIE_HW; then
        APPLY_PATCH "system" \
            "system/framework/services.jar" \
            "$MODPATH/ead/services.jar/0001-Add-Adaptive-color-tone-feature.patch"
    else
        APPLY_PATCH "system" \
            "system/framework/services.jar" \
            "$MODPATH/ead_mdnie/services.jar/0001-Add-Adaptive-color-tone-feature.patch"
    fi

    if $TARGET_COMMON_SUPPORT_DYN_RESOLUTION_CONTROL; then
        if [ "$TARGET_PLATFORM_SDK_VERSION" -ge "36" ]; then
            APPLY_PATCH "system" \
                "system/priv-app/SecSettings/SecSettings.apk" \
                "$MODPATH/ead_resolution/SecSettings.apk/0001-Add-Adaptive-color-tone-feature.patch"
        else
            APPLY_PATCH "system" \
                "system/priv-app/SecSettings/SecSettings.apk" \
                "$MODPATH/ead_resolution_legacy/SecSettings.apk/0001-Add-Adaptive-color-tone-feature.patch"
        fi
    else
        APPLY_PATCH "system" \
            "system/priv-app/SecSettings/SecSettings.apk" \
            "$MODPATH/ead/SecSettings.apk/0001-Add-Adaptive-color-tone-feature.patch"
    fi

    APPLY_PATCH "system" \
        "system/priv-app/SettingsProvider/SettingsProvider.apk" \
        "$MODPATH/ead/SettingsProvider.apk/0001-Add-Adaptive-color-tone-feature.patch"

    APPLY_PATCH "system_ext" \
        "priv-app/SystemUI/SystemUI.apk" \
        "$MODPATH/ead/SystemUI.apk/0001-Add-Adaptive-color-tone-toggle.patch"
fi

LOG_STEP_OUT

# Set AI Version to 20263
SET_FLOATING_FEATURE_CONFIG \
    "SEC_FLOATING_FEATURE_COMMON_CONFIG_AI_VERSION" \
    "20263"

ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/app/SketchBook/SketchBook.apk" \
    0 0 644 "u:object_r:system_file:s0"

# Media Context Analyzer
LOG_STEP_IN "- Adding Media Context Analyzer feature"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/Detection.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/human-pet-det_SR-V131.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/human-pet-pose_SR-V200.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/Keyword.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/mediacontextanalyzer/keyword-classification_SR-V031.tflite" 0 0 644 "u:object_r:system_file:s0"
EVAL "ln -s \"human-pet-pose_SR-V200.tflite\" \"$WORK_DIR/system/system/etc/mediacontextanalyzer/Pose.tflite\""
SET_METADATA "system" "system/etc/mediacontextanalyzer/Pose.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/lib64/libcontextanalyzer_jni.media.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/lib64/libmediacontextanalyzer.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "a56xnaxx" "system" "system/lib64/libvideo-highlight-arm64-v8a.so" 0 0 644 "u:object_r:system_lib_file:s0"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_CONFIG_MEDIA_CONTEXT_ANALYZER_CORE" "GPU"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_MMFW_SUPPORT_MEDIA_CONTEXT_ANALYZER" "TRUE"
LOG_STEP_OUT

# Audio eraser
# Requires SEC_PRODUCT_FEATURE_MMFW_SUPPORT_MEDIA_CONTEXT_ANALYZER
LOG_STEP_IN "- Adding Audio eraser feature"

ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/audio_ae_intervals.conf" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/fastScanner.tflite" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/mss_v0.23.0_VMWO_2_fp32.sorione" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/etc/public.libraries-audio.samsung.txt" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmediasndk.mediacore.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmediasndk.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmultisourceseparator.audio.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libmultisourceseparator.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libsbs.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libtensorflowlite_gpu_delegate.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/lib64/libveframework.videoeditor.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"

SET_FLOATING_FEATURE_CONFIG \
    "SEC_FLOATING_FEATURE_AUDIO_CONFIG_MULTISOURCE_SEPARATOR" \
    "{FastScanning_6, SourceSeparator_4, Version_1.3.0}"

LOG_STEP_OUT

# Now brief
# Requires SEC_FLOATING_FEATURE_COMMON_CONFIG_AI_VERSION >= 20251
# or SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_AI_BRIEF_FOR_UT
LOG_STEP_IN "- Adding Now brief feature"
ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/etc/default-permissions/default-permissions-com.samsung.android.app.moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/etc/permissions/privapp-permissions-com.samsung.android.app.moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/etc/sysconfig/moments.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m2qxxx" "system" "system/priv-app/Moments/Moments.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/default-permissions/default-permissions-com.samsung.android.smartsuggestions.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/permissions/privapp-permissions-com.samsung.android.smartsuggestions.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk" 0 0 644 "u:object_r:system_file:s0"
# Remove split parts, only the joined APK must remain in the image
rm -f "$WORK_DIR/system/system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk."[0-9][0-9]

# Patch SmartSuggestions DEX (Contents Visibility, Now Nudge, Developer Mode) & sign
LOG "- Patching SmartSuggestions DEX (Contents Visibility, Now Nudge, Developer Mode)"
_SS_APK="$WORK_DIR/system/system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk"
_SS_TMP="$TMP_DIR/zest_smartsuggestions_dex"
_SS_CERT_PREFIX="aosp"
$ROM_IS_OFFICIAL && _SS_CERT_PREFIX="unica"
EVAL "rm -rf \"$_SS_TMP\" && mkdir -p \"$_SS_TMP\""
EVAL "unzip -q -p \"$_SS_APK\" classes12.dex > \"$_SS_TMP/classes12.dex\""
EVAL "unzip -q -p \"$_SS_APK\" classes3.dex > \"$_SS_TMP/classes3.dex\""
EVAL "unzip -q -p \"$_SS_APK\" classes15.dex > \"$_SS_TMP/classes15.dex\""
EVAL "unzip -q -p \"$_SS_APK\" classes16.dex > \"$_SS_TMP/classes16.dex\""
EVAL "unzip -q -p \"$_SS_APK\" AndroidManifest.xml > \"$_SS_TMP/AndroidManifest.xml\""
EVAL "python3 \"$MODPATH/smartsuggestions/patch_contents_visibility_dex.py\" \"$_SS_TMP/classes15.dex\""
EVAL "python3 \"$MODPATH/smartsuggestions/patch_now_nudge_dex.py\" \"$_SS_TMP/classes16.dex\""
EVAL "python3 \"$MODPATH/smartsuggestions/patch_smartsuggestions_dev_mode.py\" \"$_SS_TMP/classes12.dex\" \"$_SS_TMP/classes3.dex\" \"$_SS_TMP/classes15.dex\" \"$_SS_TMP/AndroidManifest.xml\""
EVAL "cp -a \"$_SS_APK\" \"$_SS_TMP/SamsungSmartSuggestions.apk\""
EVAL "cd \"$_SS_TMP\" && zip -q -0 \"SamsungSmartSuggestions.apk\" classes12.dex classes3.dex classes15.dex classes16.dex AndroidManifest.xml"
EVAL "signapk \"$SRC_DIR/security/${_SS_CERT_PREFIX}_platform.x509.pem\" \"$SRC_DIR/security/${_SS_CERT_PREFIX}_platform.pk8\" \"$_SS_TMP/SamsungSmartSuggestions.apk\" \"$_SS_TMP/SamsungSmartSuggestions.signed.apk\""
EVAL "mv -f \"$_SS_TMP/SamsungSmartSuggestions.signed.apk\" \"$_SS_APK\""
EVAL "rm -rf \"$_SS_TMP\""
unset _SS_APK _SS_TMP _SS_CERT_PREFIX

# HACK [
# Samsung has released an update for the Smart suggestions app in March 2026.
# The versioning of the "basic-global-release" flavor differs from the "full-global-release" one.
# This is done on purpose: Samsung uses a lower version number to avoid installing this variant
# on unsupported devices by triggering the downgrade check in PM. To avoid users updating to the
# "non-AI" app, let's fake the versionCode so that it matches the latest available version.
DECODE_APK "system" "system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk"
LOG "- Patching versionCode in SamsungSmartSuggestions.apk"
EVAL "sed -i \"s/710500000/711100100/g\" \"$APKTOOL_DIR/system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk/apktool.yml\""
# ]

# Apply hardware-independent SmartSuggestions Now Brief / Now Bar / Now Nudge / Custom Card patches
for _SS_PATCH in "$MODPATH/smartsuggestions/SamsungSmartSuggestions.apk/"*.patch; do
    [ -f "$_SS_PATCH" ] || continue
    APPLY_PATCH "system" "system/priv-app/SamsungSmartSuggestions/SamsungSmartSuggestions.apk" "$_SS_PATCH"
done
unset _SS_PATCH
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_SUPPORT_PERSONALIZED_DATA_CORE" "TRUE"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NOW_NUDGE_VERSION" "2"
LOG_STEP_OUT

# Pet Detector in Galaxy AI
LOG_STEP_IN "- Adding Pet Detector support in Galaxy AI features"
if [ -d "$WORK_DIR/vendor/etc/petdetector/studio_pd" ]; then
    DELETE_FROM_WORK_DIR "vendor" "etc/petdetector/studio_pd"
fi
ADD_TO_WORK_DIR "gts11xx" "vendor" "etc/petdetector/studio_pd/config_thresholds.json" 0 0 644 "u:object_r:vendor_configs_file:s0"
ADD_TO_WORK_DIR "gts11xx" "vendor" "etc/petdetector/studio_pd/studio_pd_cnn.info" 0 0 644 "u:object_r:vendor_configs_file:s0"
ADD_TO_WORK_DIR "gts11xx" "vendor" "etc/petdetector/studio_pd/studio_pd_cnn.tflite" 0 0 644 "u:object_r:vendor_configs_file:s0"
LOG_STEP_OUT

# Adds galaxyai full
LOG_STEP_IN "- Adding GalaxyAI Full"

DELETE_FROM_WORK_DIR "system" "system/priv-app/PhotoEditor_Full"
ADD_TO_WORK_DIR "m2qxxx" "system" \
    "system/priv-app/PhotoEditor_AIFull/PhotoEditor_AIFull.apk" 0 0 644 "u:object_r:system_file:s0"
SET_PROP "system" "persist.sys.unica.galaxyai" "true"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_DISABLE_NATIVE_AI" --delete
LOG_STEP_OUT

# Media & AI Native Libraries
ADD_TO_WORK_DIR "m3qxxx" "system" "lib64/libdvs.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dvs.info" 0 2000 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dvs_od_cnn.dlc" 0 2000 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dvs_segmenter_cnn.dlc" 0 2000 644 "u:object_r:vendor_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "vendor" "etc/saiv/image_understanding/db/dvs/dis_refiner_cnn.dlc" 0 2000 644 "u:object_r:vendor_file:s0"

# Adds SmartManagerCN
LOG_STEP_IN "- Adding SmartManagerCN"

DELETE_FROM_WORK_DIR "system" "system/priv-app/SmartManager_v5"
DELETE_FROM_WORK_DIR "system" "system/app/SmartManager_v6_DeviceSecurity"

ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/privapp-permissions-com.samsung.android.applock.xml" 0 0 644 "u:object_r:system_file:s0"
if ! grep -q 'com.samsung.android.permission.BIOMETRICS_PRIVILEGED' \
        "$WORK_DIR/system/system/etc/permissions/privapp-permissions-com.samsung.android.applock.xml"; then
    sed -i 's|</privapp-permissions>|        <permission name="com.samsung.android.permission.BIOMETRICS_PRIVILEGED" />\n    </privapp-permissions>|' \
        "$WORK_DIR/system/system/etc/permissions/privapp-permissions-com.samsung.android.applock.xml"
fi
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/privapp-permissions-com.samsung.android.sm_cn.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/signature-permissions-com.samsung.android.sm_cn.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/signature-permissions-com.sec.android.app.firewall.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "etc/permissions/privapp-permissions-com.sec.android.app.firewall.xml" 0 0 644 "u:object_r:system_file:s0"

# Install Samsung-signed SAppLock.apk directly into priv-app without re-signing
# so its original Samsung platform signature matches android.uid.system cleanly.
DELETE_FROM_WORK_DIR "system" "system/app/AppLock"
DELETE_FROM_WORK_DIR "system" "system/priv-app/AppLock"
EVAL "mkdir -p \"$WORK_DIR/system/system/priv-app/SAppLock\""
EVAL "cp -a \"$MODPATH/applock/SAppLock.apk\" \"$WORK_DIR/system/system/priv-app/SAppLock/SAppLock.apk\""
SET_METADATA "system" "system/priv-app/SAppLock" 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/priv-app/SAppLock/SAppLock.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "priv-app/Firewall/Firewall.apk" 0 0 644 "u:object_r:system_file:s0"
APPLY_PATCH "system" "system/priv-app/Firewall/Firewall.apk" \
    "$MODPATH/firewall/Firewall.apk/0001-Fix-SprDrawable-styleable-fallback-on-Android-17.patch"
ADD_TO_WORK_DIR "m3qxxx" "system" "priv-app/SmartManagerCN/SmartManagerCN.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "app/SmartManager_v6_DeviceSecurity_CN/SmartManager_v6_DeviceSecurity_CN.apk" 0 0 644 "u:object_r:system_file:s0"

SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SMARTMANAGER_CONFIG_PACKAGE_NAME" "com.samsung.android.sm_cn"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SECURITY_CONFIG_DEVICEMONITOR_PACKAGE_NAME" "com.samsung.android.sm.devicesecurity.tcm"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_SUPPORT_NAL_PRELOADAPP_REGULATION" "TRUE"

LOG_STEP_OUT

# Adds AppSamsung
LOG_STEP_IN "- Adding Some AppSamsung"

ADD_TO_WORK_DIR "m3qxxx" "system" "app/ClockPackage/ClockPackage.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "app/SamsungCalculator/SamsungCalculator.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "app/SamsungCalendar/SamsungCalendar.apk" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" "app/VoiceNote/VoiceNote.apk" 0 0 644 "u:object_r:system_file:s0"

# ClockPackage and VoiceNote use signature-permissions-*.xml (for nonsystem preload apps);
# install them via /system/preload + vpl_apks_count_list.txt so Samsung PreloadInstaller
# installs them cleanly on boot instead of being skipped in /system/app.
for _PRELOAD_APP in ClockPackage VoiceNote; do
    EVAL "mkdir -p \"$WORK_DIR/system/system/preload/$_PRELOAD_APP\""
    EVAL "mv \"$WORK_DIR/system/system/app/$_PRELOAD_APP/$_PRELOAD_APP.apk\" \"$WORK_DIR/system/system/preload/$_PRELOAD_APP/$_PRELOAD_APP.apk\""
    DELETE_FROM_WORK_DIR "system" "system/app/$_PRELOAD_APP"
    SET_METADATA "system" "system/preload/$_PRELOAD_APP" 0 0 755 "u:object_r:system_file:s0"
    SET_METADATA "system" "system/preload/$_PRELOAD_APP/$_PRELOAD_APP.apk" 0 0 644 "u:object_r:system_file:s0"
    if ! grep -q "system/preload/$_PRELOAD_APP/$_PRELOAD_APP.apk" "$WORK_DIR/system/system/etc/vpl_apks_count_list.txt"; then
        EVAL "echo \"system/preload/$_PRELOAD_APP/$_PRELOAD_APP.apk\" >> \"$WORK_DIR/system/system/etc/vpl_apks_count_list.txt\""
    fi
done
unset _PRELOAD_APP

LOG_STEP_OUT

# Adds OfflineLanguageModel
LOG_STEP_IN "- Adding OfflineLanguageModel"

ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/permissions/privapp_whitelist_com.samsung.android.offline.languagemodel.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/etc/permissions/signature-permissions-com.samsung.android.offline.languagemodel.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m3qxxx" "system" \
    "system/priv-app/OfflineLanguageModel_stub/OfflineLanguageModel_stub.apk" 0 0 644 "u:object_r:system_file:s0"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_GENAI_SUPPORT_OFFLINE_LANGUAGEMODEL" "TRUE"
LOG_STEP_OUT

