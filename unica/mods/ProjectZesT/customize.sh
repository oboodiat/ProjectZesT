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
SET_METADATA "system" "system/etc/init/init.zest.ram.rc" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/app/SFPro/SFPro.apk" 0 0 644 "u:object_r:system_file:s0"
SET_METADATA "system" "system/etc/sysconfig/preinstalled-packages-com.monotype.android.font.sfpro.xml" 0 0 644 "u:object_r:system_file:s0"

if ! grep -q '(allow init system_file (file (mounton)))' "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"; then
    echo '(allow init system_file (file (mounton)))' >> "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
fi

# ==============================================================================
# iOS Control Center 3.24 (native SystemUI renderer)
# ==============================================================================
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk" || return 1
if compgen -G "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali*/dev/flexy/controlcenter/NativeBridge.smali" > /dev/null; then
    ABORT "Control Center is already in the decoded target. Rebuild from a clean target."
    return 1
fi
LOG "- Installing Control Center 3.24 native SystemUI renderer"
EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes6\""
EVAL "tar -xJf \"$MODPATH/controlcenter/controlcenter-renderer-smali.tar.xz\" -C \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes6\""
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/controlcenter/0002-Connect-native-Control-Center-to-SystemUI.patch" || return 1
APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" \
    "$MODPATH/controlcenter/0003-Connect-Control-Center-2.61-NotifCenter-to-SystemUI.patch" || return 1
SET_PROP "system" "ro.unica.control_center" "true"

# ==============================================================================
#  Dynamic Island (DynamicX 2.5.1 native SystemUI renderer — no standalone APK)
# ==============================================================================
LOG "- Adding DynamicX Inter font assets to SystemUI.apk"
EVAL "mkdir -p \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/fonts\""
EVAL "cp -a \"$MODPATH/SystemUI.apk/assets/fonts/\"*.ttf \"$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/assets/fonts/\""
DECODE_APK "system" "priv-app/SecSettings/SecSettings.apk" || return 1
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

# The full native port owns editor controls and AOD normalization on a23/a23xq/SDK37.
REZOSS_DRESSROOM_NATIVE_FULL=false
if [[ ("$TARGET_CODENAME" == "a23" || "$TARGET_CODENAME" == "a23xq") &&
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

# ==============================================================================
#  DynamicX 2.5.1 Native SystemUI Renderer (dedicated contiguous DEX)
# ==============================================================================
LOG "- Installing DynamicX 2.5.1 native SystemUI renderer and hooks"
_DX_SYSUI="$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk"
if compgen -G "$_DX_SYSUI/smali*/io/dynamicmotion/zoryx/xposed/NativeDynamicXBridge.smali" > /dev/null; then
    ABORT "DynamicX 2.5.1 is already in the decoded SystemUI.apk. Rebuild from a clean target."
    return 1
fi
_DX_MAX_DEX=1
for _d in "$_DX_SYSUI"/smali_classes*; do
    [ -d "$_d" ] || continue
    _n="${_d##*smali_classes}"
    if [[ "$_n" =~ ^[0-9]+$ ]] && (( _n > _DX_MAX_DEX )); then
        _DX_MAX_DEX="$_n"
    fi
done
_DX_DEX_DIR="$_DX_SYSUI/smali_classes$((_DX_MAX_DEX + 1))"
EVAL "mkdir -p \"$_DX_DEX_DIR\""
EVAL "tar -xJf \"$MODPATH/dynamicx/dynamicx-renderer-smali.tar.xz\" -C \"$_DX_DEX_DIR\""
EVAL "python3 \"$MODPATH/dynamicx/connect_systemui.py\" \"$_DX_SYSUI\""
unset _DX_SYSUI _DX_MAX_DEX _DX_DEX_DIR _d _n

# ==============================================================================
#  4GB / 6GB RAM & LMKD / SLMK / Dalvik Optimization (from 12GB+ flagship base)
# ==============================================================================
LOG "- Applying 4GB / 6GB RAM, LMKD, SLMK, and Dalvik memory optimizations"
# Reduce Dalvik odex/vdex madvise pinning from 100MB (flagship) to 16MB
SET_PROP "system" "dalvik.vm.madvise.odexfile.size" "16777216"
SET_PROP "system" "dalvik.vm.madvise.vdexfile.size" "16777216"
SET_PROP "system" "persist.device_config.runtime_native_boot.iorap_readahead_enable" "false"

# Tune LMKD for responsive reclaim on 4GB / 6GB RAM
SET_PROP "system" "ro.lmk.use_psi" "true"
SET_PROP "system" "ro.lmk.kill_heaviest_task" "true"
SET_PROP "system" "ro.lmk.psi_partial_stall_ms" "50"
SET_PROP "system" "ro.lmk.psi_complete_stall_ms" "300"
SET_PROP "system" "ro.lmk.swap_free_low_percentage" "15"

# Limit excessive background services & cached processes
SET_PROP "system" "ro.sys.fw.bg_apps_limit" "24"
SET_PROP "system" "persist.sys.fw.bservice_enable" "true"
SET_PROP "system" "persist.sys.fw.bservice_limit" "5"
SET_PROP "system" "persist.sys.fw.bservice_age" "5000"

# Tune Samsung SLMK / DHA & Chimera for 4GB (1st tier) and 6GB (2nd tier)
SET_PROP "vendor" "ro.slmk.dha_cached_min" "2"
SET_PROP "vendor" "ro.slmk.dha_cached_max" "8"
SET_PROP "vendor" "ro.slmk.dha_empty_min" "4"
SET_PROP "vendor" "ro.slmk.dha_empty_max" "10"
SET_PROP "vendor" "ro.slmk.2nd.dha_cached_max" "10"
SET_PROP "vendor" "ro.slmk.2nd.dha_empty_max" "14"
SET_PROP "vendor" "ro.slmk.3rd.dha_cached_max" "12"
SET_PROP "vendor" "ro.slmk.max_snapshot_num" "2"
SET_PROP "vendor" "ro.slmk.chimera.protect_activitytime_ms" "180000"
SET_PROP "vendor" "ro.slmk.swap_free_low_percentage" "15"
SET_PROP "vendor" "ro.slmk.2nd.swap_free_low_percentage" "15"
SET_PROP "vendor" "ro.zram.mark_idle_delay_mins" "30"
SET_PROP "vendor" "ro.zram.first_wb_delay_mins" "360"

# ==============================================================================
#  Mountless AOSP Boot Animation (.zip) Support + Exclusive Settings Access
# ==============================================================================
LOG "- Adding mountless AOSP .zip bootanimation support"
ADD_TO_WORK_DIR "$MODPATH/bootanimation_zip" "system" \
    "system/bin/bootanimation_zip" 0 2000 755 "u:object_r:bootanim_exec:s0"
ADD_TO_WORK_DIR "$MODPATH/bootanimation_zip" "system" \
    "system/lib64/libbootanimation_rezoss_custom.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$MODPATH/bootanimation_zip" "system" \
    "system/lib64/libbootanimation.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$MODPATH/bootanimation_zip" "system" \
    "system/etc/init/zest_bootanimation.rc" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "$MODPATH/bootanimation_zip" "system" \
    "system/etc/unica/zest_bootanimation.sh" 0 2000 755 "u:object_r:system_file:s0"

_BOOTANIM_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
for _RULE in \
    '(allow sec_system_init_shell bootanim_exec (file (ioctl read getattr lock map open watch watch_reads)))' \
    '(allow sec_system_init_shell bootanim_oem_file (file (ioctl read getattr lock map open watch watch_reads)))' \
    '(allow sec_system_init_shell bootanim_data_file (dir (ioctl read write create getattr setattr lock rename open watch watch_reads add_name remove_name search rmdir)))' \
    '(allow sec_system_init_shell bootanim_data_file (file (ioctl read write create getattr setattr lock map open watch watch_reads rename unlink)))' \
    '(allow bootanim bootanim_data_file (dir (ioctl read getattr lock open watch watch_reads search)))' \
    '(allow bootanim bootanim_data_file (file (ioctl read getattr lock map open watch watch_reads)))' \
    '(allow system_app bootanim_data_file (dir (ioctl read write create getattr setattr lock rename open watch watch_reads add_name remove_name search rmdir)))' \
    '(allow system_app bootanim_data_file (file (ioctl read write create getattr setattr lock map open watch watch_reads rename unlink)))'; do
    if [ -f "$_BOOTANIM_CIL" ] && ! grep -q -F "$_RULE" "$_BOOTANIM_CIL"; then
        printf '%s\n' "$_RULE" >> "$_BOOTANIM_CIL"
    fi
done
unset _BOOTANIM_CIL _RULE



