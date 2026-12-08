declare -F REGISTER_TMP_CLEANUP >/dev/null || REGISTER_TMP_CLEANUP() { :; }
# shellcheck disable=SC2034
SKIPUNZIP=1

# ==============================================================================
#  ProjectZesT iOS Emoji & Live Samsung FlipFont
# ==============================================================================
LOG "- Installing iOS Emoji and native Samsung FlipFont APKs (SF Pro / SF Pro Rounded)"
ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSColorEmoji.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/zest_fonts/iOSFont.ttf" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/init/init.zest.fonts.rc" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/app/SFPro/SFPro.apk" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/sysconfig/preinstalled-packages-com.monotype.android.font.sfpro.xml" 0 0 644 "u:object_r:system_file:s0"

if ! grep -q '(allow init system_file (file (mounton)))' "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
    echo '(allow init system_file (file (mounton)))' >> "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
fi

# ==============================================================================
# iOS Control Center
# ==============================================================================
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/controlcenter/NativeBridge.smali" > /dev/null; then
    ABORT "Control Center is already in the decoded target. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0001-Add-native-Control-Center-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0002-Connect-native-Control-Center-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0003-Connect-Control-Center-2.61-NotifCenter-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0004-Fix-Control-Center-master-toggle-syncSplitState.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/controlcenter/0005-Add-Settings-button-and-fix-NotifCenter-gesture-replay.patch" || return 1
SET_PROP "system" "ro.unica.control_center" "true"

# ==============================================================================
#  Dynamic Island iIsland
# ==============================================================================
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/dynamicisland/island/NativeBridge.smali" > /dev/null; then
    ABORT "The old APK-based island is already in the decoded target. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/island/SystemUI.apk/0001-Add-native-iIsland-0.3-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/island/SystemUI.apk/0002-Connect-native-Dynamic-Island-to-SystemUI.patch" || return 1

DECODE_APK "system" "priv-app/SecSettings/SecSettings.apk" || return 1
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/island/SecSettings.apk/0001-Add-native-iIsland-0.3-settings.patch" || return 1
SET_PROP "system" "ro.unica.dynamic_island" "true"

# ==============================================================================
#  iOS 27 Status Bar Icons
# ==============================================================================
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/pixelstatusicons/NativeIconsBridge.smali" > /dev/null; then
    ABORT "iOS 27 Status Icons is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
LOG "- Adding SFProRounded-Bold.otf asset and iOS status bar vector drawables to SystemUI.apk"
EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/pixelstatusicons\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/assets/pixelstatusicons/SFProRounded-Bold.otf\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/pixelstatusicons/SFProRounded-Bold.otf\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/res/drawable/\"*.xml \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/res/drawable/\""

APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0001-Add-native-iOS-27-status-icons-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0002-Connect-native-iOS-27-status-icons-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0003-Add-Kotlin-Intrinsics-and-RangesKt-helpers.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0004-Update-native-iOS-27-status-icons-overrides.patch" || return 1

# Improve status bar icons: force iOS SF Pro Rounded font, keep One UI hotspot, use iOS airplane
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes6/dev/flexy/pixelstatusicons/FontFix.smali" "replaceall" \
    'pixelstatusicons/SFProRounded-Mid.otf' \
    'pixelstatusicons/SFProRounded-Bold.otf' > /dev/null
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes6/dev/flexy/pixelstatusicons/IconRemap.smali" "replaceall" \
    '"sec_stat_sys_hotspot"' '"_skip_sec_hotspot"' > /dev/null
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali_classes6/dev/flexy/pixelstatusicons/IconRemap.smali" "replaceall" \
    '"stat_sys_hotspot"' '"_skip_stat_hotspot"' > /dev/null
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/statusicons/0005-Keep-battery-cap-neutral-color.patch" || return 1

if [ -d "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes3/com/android/systemui/statusbar/policy" ]; then
    EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes7/com/android/systemui/statusbar\""
    EVAL "mv \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes3/com/android/systemui/statusbar/policy\" \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes7/com/android/systemui/statusbar/policy\""
fi
SET_PROP "system" "ro.unica.status_icons" "true"

# ==============================================================================
#    iOS Volume Bar & App Volume Mixer
# ==============================================================================
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/com/s23hype/iosvolume/NativeVolumeBridge.smali" > /dev/null; then
    ABORT "iOS Volume Bar is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
LOG "- Applying native iOS Volume Bar & App Volume Mixer port to SystemUI.apk and SecSettings.apk"
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/iosvolume/SystemUI.apk/0001-Add-native-iOS-Volume-Bar-renderer.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/iosvolume/SystemUI.apk/0002-Connect-native-iOS-Volume-Bar-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/iosvolume/SystemUI.apk/0003-Fix-iOS-Volume-lag-recovery-and-appVolume-default.patch" || return 1

EVAL "mkdir -p \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/assets/licenses\""
EVAL "cp -a \"$MODPATH/SecSettings.apk/assets/licenses/\"*.txt \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/assets/licenses/\""
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/iosvolume/SecSettings.apk/0001-Add-native-iOS-Volume-Bar-settings.patch" || return 1
APPLY_PATCH "system" "priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/patches/iosvolume/SecSettings.apk/0002-Enable-appVolume-by-default.patch" || return 1
SET_PROP "system" "ro.unica.ios_volume" "true"

# ==============================================================================
# iOneUi Native Animations
# ==============================================================================
DECODE_APK "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" || return 1
if compgen -G "$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/smali*/io/orvex/oneui/xposed/NativeBridge.smali" > /dev/null; then
    ABORT "iOneUi is already in the decoded TouchWizHome_2017.apk. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/ioneui/TouchWizHome_2017.apk/0001-Add-native-iOneUi-launcher-engine.patch" || return 1
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/ioneui/TouchWizHome_2017.apk/0002-Connect-native-iOneUi-to-TouchWizHome.patch" || return 1
APPLY_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "$MODPATH/patches/ioneui/TouchWizHome_2017.apk/0003-Update-iOneUi-defaults-and-hooks.patch" || return 1

if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/io/orvex/oneui/xposed/NativeBridge.smali" > /dev/null; then
    ABORT "iOneUi is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/ioneui/SystemUI.apk/0001-Add-native-iOneUi-systemui-engine.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/patches/ioneui/SystemUI.apk/0002-Connect-native-iOneUi-to-SystemUI.patch" || return 1
SMALI_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "smali/com/android/systemui/application/impl/SystemUIApplicationImpl.smali" "replace" \
    "onCreate()V" \
    "invoke-super {p0}, Landroid/app/Application;->onCreate()V" \
    "invoke-super {p0}, Landroid/app/Application;->onCreate()V\n\n    invoke-static {p0}, Lio/orvex/oneui/xposed/NativeBridge;->initSystemUi(Landroid/app/Application;)V" \
    > /dev/null

# =============================================================================
# Ambient Weather Wallpaper / VisualCloudCore Patches
# =============================================================================
LOG "- Patch stock DressRoom Ambient Weather feature gate"
APPLY_PATCH "system" "system/priv-app/DressRoom/DressRoom.apk" \
    "$MODPATH/dressroom/DressRoom.apk/0001-Bypass-AICore-weather-feature-check.patch"

LOG "- Patch DressRoom UN1CA lockscreen font picker integration"
# Firmware updates can rename the obfuscated callers. Resolve exact instruction
# sequences and dry-run the whole patch before modifying the decoded APK.
REZOSS_DRESSROOM_PATCH=$(mktemp /tmp/rezoss-dressroom-fonts.XXXXXX.patch) || return 1
if ! EVAL "python3 \"$MODPATH/dressroom/resolve_font_patch.py\" \
    \"$APKTOOL_DIR/system/priv-app/DressRoom/DressRoom.apk\" \
    \"$MODPATH/dressroom/DressRoom.apk/0002-Expose-UN1CA-selected-fonts-to-lockscreen-picker.patch\" \
    > \"$REZOSS_DRESSROOM_PATCH\""; then
    rm -- "$REZOSS_DRESSROOM_PATCH"
    unset REZOSS_DRESSROOM_PATCH
    return 1
fi
if ! APPLY_PATCH "system" "system/priv-app/DressRoom/DressRoom.apk" \
    "$REZOSS_DRESSROOM_PATCH"; then
    rm -- "$REZOSS_DRESSROOM_PATCH"
    unset REZOSS_DRESSROOM_PATCH
    return 1
fi
rm -- "$REZOSS_DRESSROOM_PATCH"
unset REZOSS_DRESSROOM_PATCH

# The full native port owns editor controls and AOD normalization on a23/SDK37.
REZOSS_DRESSROOM_NATIVE_FULL=false
if [[ ("$TARGET_CODENAME" == "a23" || "$TARGET_CODENAME" == "a23") &&
        ! -f "$SRC_DIR/unica/mods/Dressroom-Advanced/disable" ]]; then
    REZOSS_DRESSROOM_NATIVE_FULL=true
fi
if ! "$REZOSS_DRESSROOM_NATIVE_FULL"; then
LOG "- Add lockscreen clock height and widget size controls"
APPLY_PATCH "system" "system/priv-app/DressRoom/DressRoom.apk" \
    "$MODPATH/dressroom/DressRoom.apk/0003-Add-clock-height-and-widget-size-controls.patch"
fi
LOG "- Remove canceled lockscreen Depth Effect integration"
DELETE_FROM_WORK_DIR "system" "system/lib64/libunica_depth_effect.so"
DELETE_FROM_WORK_DIR "system" "system/etc/unica-depth-effect/pidnet_s.tflite"
REZOSS_DEPTH_DRESSROOM_DIR="$APKTOOL_DIR/system/priv-app/DressRoom/DressRoom.apk"
REZOSS_DEPTH_DRESSROOM_HOOK="smali_classes2/vo/x.smali"
REZOSS_DEPTH_DRESSROOM_LAYOUT="res/layout/clock_panel_layout.xml"
DECODE_APK "system" "system/priv-app/DressRoom/DressRoom.apk" || return 1
if grep -q -F 'DepthEffectToggle;->bind' "$REZOSS_DEPTH_DRESSROOM_DIR/$REZOSS_DEPTH_DRESSROOM_HOOK" || \
        grep -q -F 'unica_depth_effect' "$REZOSS_DEPTH_DRESSROOM_DIR/$REZOSS_DEPTH_DRESSROOM_LAYOUT"; then
    APPLY_PATCH "system" "system/priv-app/DressRoom/DressRoom.apk" \
        "$MODPATH/dressroom/DressRoom.apk/0004-Remove-Depth-Effect-toggle.patch"
fi
unset REZOSS_DEPTH_DRESSROOM_DIR REZOSS_DEPTH_DRESSROOM_HOOK REZOSS_DEPTH_DRESSROOM_LAYOUT

# Full menu replaces old editor controls; font-bank and Ambient Weather remain.
source "$SRC_DIR/unica/mods/Dressroom-Advanced/integrate.sh" dressroom || return 1

REZOSS_DEPTH_SYSTEMUI_DIR="$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk"
REZOSS_DEPTH_SYSTEMUI_HOOK="smali_classes2/com/android/systemui/keyguard/ui/binder/KeyguardClockViewBinder.smali"
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if grep -q -F 'DepthEffectController;->attach' "$REZOSS_DEPTH_SYSTEMUI_DIR/$REZOSS_DEPTH_SYSTEMUI_HOOK"; then
    APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
        "$MODPATH/systemui/SystemUI.apk/0008-Remove-lockscreen-Depth-Effect-compositor-hook.patch"
fi
unset REZOSS_DEPTH_SYSTEMUI_DIR REZOSS_DEPTH_SYSTEMUI_HOOK

# The Galaxy Store APK may change obfuscated class names. Preserve any cached
# decode (including partial failed applies) and decode the downloaded APK fresh.
REZOSS_AOD_TEMP="$(mktemp -d /tmp/unica-aod.XXXXXX)" || return 1
REGISTER_TMP_CLEANUP "$REZOSS_AOD_TEMP"
REZOSS_AOD_DECODE="$APKTOOL_DIR/system/priv-app/AODService_v80/AODService_v80.apk"
REZOSS_AOD_PATCH_DIR="$REZOSS_AOD_TEMP/patches"
if [[ -d "$REZOSS_AOD_DECODE" ]]; then
    LOG "- Preserving previous AOD decode at $REZOSS_AOD_TEMP/previous-decode"
    mv "$REZOSS_AOD_DECODE" "$REZOSS_AOD_TEMP/previous-decode" || return 1
fi
DECODE_APK "system" "system/priv-app/AODService_v80/AODService_v80.apk" || return 1
LOG "- Resolve AOD font integration and preflight the selected patch stack"
REZOSS_AOD_PROFILE_ARGS=()
if "$REZOSS_DRESSROOM_NATIVE_FULL"; then
    REZOSS_AOD_PROFILE_ARGS+=(--native-full)
fi
python3 "$MODPATH/aodservice/prepare_patches.py" "$REZOSS_AOD_DECODE" \
    "$MODPATH/aodservice/AODService_v80.apk" "$REZOSS_AOD_PATCH_DIR" "${REZOSS_AOD_PROFILE_ARGS[@]}" || return 1

LOG "- Patch AODService UN1CA clock font list integration"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0001-Expose-UN1CA-Font-Selector-fonts-to-clock-picker.patch" || return 1

LOG "- Patch AODService stretch clock font type sync"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0002-Mirror-stretch-clock-font-type-to-AOD.patch" || return 1

LOG "- Patch AODService stretch clock font type startup backfill"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0003-Backfill-AOD-stretch-font-type-on-startup.patch" || return 1

if ! "$REZOSS_DRESSROOM_NATIVE_FULL"; then
LOG "- Patch AODService stretch clock font render normalization"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0004-Normalize-stretch-font-data-before-AOD-render.patch" || return 1

LOG "- Patch AODService AOD stretch font heights"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0005-Preserve-AOD-stretch-font-heights.patch" || return 1

LOG "- Patch AODService AOD stretch renderer gate"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0006-Allow-AOD-stretch-render-when-font-heights-exist.patch" || return 1

fi
LOG "- Patch AODService to use lockscreen clock style for AOD rendering"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0007-Use-lockscreen-clock-style-for-AOD-render.patch" || return 1

if ! "$REZOSS_DRESSROOM_NATIVE_FULL"; then
LOG "- Expand lockscreen widget grid and preserve widget proportions when resizing"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0008-Expand-and-resize-lockscreen-widget-container.patch" || return 1

LOG "- Patch AODService SDK clock item stretch font data"
APPLY_PATCH "system" "system/priv-app/AODService_v80/AODService_v80.apk" \
    "$REZOSS_AOD_PATCH_DIR/0009-Normalize-AOD-SDK-clock-item-stretch-font-data.patch" || return 1

fi
# The port replaces old normalization and widget overrides with one native owner.
source "$SRC_DIR/unica/mods/Dressroom-Advanced/integrate.sh" aod || return 1
source "$SRC_DIR/unica/mods/Dressroom-Advanced/integrate.sh" systemui || return 1
source "$SRC_DIR/unica/mods/Dressroom-Advanced/integrate.sh" wallpaper || return 1 # SpriteWallpaper.apk

unset REZOSS_AOD_TEMP REZOSS_AOD_DECODE REZOSS_AOD_PATCH_DIR REZOSS_AOD_PROFILE_ARGS REZOSS_DRESSROOM_NATIVE_FULL

