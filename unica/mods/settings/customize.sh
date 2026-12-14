# Show battery regulatory info in Settings
# Requires SEM_BATTERY_PROPERTY_IC_AUTHENTICATION_RESULT support
if [ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS")" ]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_BATTERY_SUPPORT_BSOH_SETTINGS" --delete
fi
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY" "TRUE"

SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;' \
    'invoke-virtual {p0, p1}, Landroid/app/Application;->attach(Landroid/content/Context;)V' \
    '    invoke-virtual {p0, p1}, Landroid/app/Application;->attach(Landroid/content/Context;)V\n\n    invoke-static {p1}, Lio/mesalabs/unica/SamsungPropsHooks;->init(Landroid/content/Context;)V' \
    > /dev/null
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali/android/app/Instrumentation.smali" "replace" \
    'newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;' \
    'invoke-virtual {p0, p3}, Landroid/app/Application;->attach(Landroid/content/Context;)V' \
    '    invoke-virtual {p0, p3}, Landroid/app/Application;->attach(Landroid/content/Context;)V\n\n    invoke-static {p3}, Lio/mesalabs/unica/SamsungPropsHooks;->init(Landroid/content/Context;)V' \
    > /dev/null

DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
SECSETTINGS_APK="$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk"

# Disable stock OTA references
if [ ! -f "$WORK_DIR/system/system/priv-app/ChoiDujour/ChoiDujour.apk" ]; then
    SOFTWARE_UPDATE_UTILS="$(find "$SECSETTINGS_APK" \
        -type f -path '*/com/samsung/android/settings/softwareupdate/SoftwareUpdateUtils.smali' -printf '%P\n' -quit)"
    [ "$SOFTWARE_UPDATE_UTILS" ] || ABORT "SoftwareUpdateUtils.smali not found"
    if grep -q -F '.method public static isOTAUpgradeAllowed(Landroid/content/Context;)Z' \
            "$SECSETTINGS_APK/$SOFTWARE_UPDATE_UTILS"; then
        SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
            "$SOFTWARE_UPDATE_UTILS" "return" \
            'isOTAUpgradeAllowed(Landroid/content/Context;)Z' \
            'false'
    else
        SOFTWARE_UPDATE_CONTROLLER="$(find "$SECSETTINGS_APK" \
            -type f -path '*/com/samsung/android/settings/homepage/TopLevelSoftwareUpdatePreferenceController.smali' \
            -printf '%P\n' -quit)"
        [ "$SOFTWARE_UPDATE_CONTROLLER" ] || \
            ABORT "TopLevelSoftwareUpdatePreferenceController.smali not found"
        SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
            "$SOFTWARE_UPDATE_CONTROLLER" "return" \
            'getAvailabilityStatus()I' \
            '3'
    fi
    unset SOFTWARE_UPDATE_UTILS
fi

# Always show One UI minor version
ONEUI_VERSION_CONTROLLER="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/samsung/android/settings/deviceinfo/softwareinfo/OneUIVersionPreferenceController.smali' \
    -printf '%P\n' -quit)"
[ "$ONEUI_VERSION_CONTROLLER" ] || ABORT "OneUIVersionPreferenceController.smali not found"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$ONEUI_VERSION_CONTROLLER" "replace" \
    'isDeviceWithMicroVersion()Z' \
    'move-result p0' \
    'const/4 p0, 0x1'

# Show real device model number
MODEL_NAME_GETTER="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/samsung/android/settings/deviceinfo/aboutphone/ModelNameGetter.smali' \
    -printf '%P\n' -quit)"
[ "$MODEL_NAME_GETTER" ] || ABORT "ModelNameGetter.smali not found"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$MODEL_NAME_GETTER" "replace" \
    'getModelName()Ljava/lang/String;' \
    'ro.product.model' \
    'ro.boot.em.model'

# Toggleable Mask IMEI, Serial Number, Phone Number & Network Addresses with '*'
SEC_DEVICE_INFO_UTILS="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/samsung/android/settings/deviceinfo/SecDeviceInfoUtils.smali' \
    -printf '%P\n' -quit)"
[ "$SEC_DEVICE_INFO_UTILS" ] || ABORT "SecDeviceInfoUtils.smali not found"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$SEC_DEVICE_INFO_UTILS" "replace" \
    'getImei(Landroid/content/Context;IZ)Ljava/lang/String;' \
    'return-object p1' \
    '    const-string v0, "zest_hide_imei"\n\n    invoke-static {p0, p1, v0}, Lio/mesalabs/unica/settings/ui/HideImeiPreferenceController;->maskIfEnabled(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object p1\n\n    return-object p1' \
    > /dev/null
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$SEC_DEVICE_INFO_UTILS" "replace" \
    'getSerialNumber(Landroid/content/Context;)Ljava/lang/String;' \
    'return-object v0' \
    '    const-string v1, "zest_hide_serial"\n\n    invoke-static {p0, v0, v1}, Lio/mesalabs/unica/settings/ui/HideImeiPreferenceController;->maskIfEnabled(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v0\n\n    return-object v0' \
    > /dev/null
unset SEC_DEVICE_INFO_UTILS

DEVICE_INFO_HEADER="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader.smali' \
    -printf '%P\n' -quit)"
[ "$DEVICE_INFO_HEADER" ] && SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$DEVICE_INFO_HEADER" "replace" \
    'initInfoChart()V' \
    'invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;)Ljava/lang/String;' \
    '    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v0\n\n    iget-object v3, v1, Lcom/samsung/android/settings/deviceinfo/aboutphone/DeviceInfoHeader;->mContext:Landroid/content/Context;\n\n    const-string v9, "zest_hide_phone"\n\n    invoke-static {v3, v0, v9}, Lio/mesalabs/unica/settings/ui/HideImeiPreferenceController;->maskIfEnabled(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;' \
    > /dev/null
unset DEVICE_INFO_HEADER

IP_LAMBDA="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/android/settingslib/deviceinfo/AbstractIpAddressPreferenceController$$ExternalSyntheticLambda0.smali' \
    -printf '%P\n' -quit)"
[ "$IP_LAMBDA" ] && SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$IP_LAMBDA" "replace" \
    'run()V' \
    'invoke-virtual {p0, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V' \
    '    invoke-virtual {p0}, Landroidx/preference/Preference;->getContext()Landroid/content/Context;\n\n    move-result-object v1\n\n    invoke-static {v1, v0}, Lio/mesalabs/unica/settings/ui/HideImeiPreferenceController;->maskAddresses(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v0\n\n    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V' \
    > /dev/null
unset IP_LAMBDA

WIFI_MAC_CTRL="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/android/settingslib/deviceinfo/AbstractWifiMacAddressPreferenceController.smali' \
    -printf '%P\n' -quit)"
[ "$WIFI_MAC_CTRL" ] && SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$WIFI_MAC_CTRL" "replace" \
    'updateConnectivity()V' \
    'invoke-virtual {p0, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V' \
    '    invoke-virtual {p0}, Landroidx/preference/Preference;->getContext()Landroid/content/Context;\n\n    move-result-object v1\n\n    invoke-static {v1, v0}, Lio/mesalabs/unica/settings/ui/HideImeiPreferenceController;->maskAddresses(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v0\n\n    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V' \
    > /dev/null
unset WIFI_MAC_CTRL

BT_ADDR_CB="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/android/settingslib/deviceinfo/AbstractBluetoothAddressPreferenceController$1.smali' \
    -printf '%P\n' -quit)"
[ "$BT_ADDR_CB" ] && SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$BT_ADDR_CB" "replace" \
    'onSuccess(Ljava/lang/Object;)V' \
    'invoke-virtual {p0, p1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V' \
    '    invoke-virtual {p0}, Landroidx/preference/Preference;->getContext()Landroid/content/Context;\n\n    move-result-object v0\n\n    invoke-static {v0, p1}, Lio/mesalabs/unica/settings/ui/HideImeiPreferenceController;->maskAddresses(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object p1\n\n    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V' \
    > /dev/null
unset BT_ADDR_CB

LOG_STEP_IN "- Adding ProjectZesT Settings"

# Dynamically patch SecSettings
# - Add missing/non-xml files in place
# - Patch existing files
#   - Use the first line of the file to tell sed how to apply the rest of the content
#   - Exception made for files under *res/values* where the "resources" tag gets nuked
while IFS= read -r f; do
    f="${f//$MODPATH\/SecSettings.apk\//}"

    if [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] || \
            [[ "$f" != *".xml" ]]; then
        LOG "- Adding \"$f\" to /system/system/priv-app/SecSettings.apk"
        EVAL "mkdir -p \"$(dirname "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f")\""
        EVAL "cp -a \"$MODPATH/SecSettings.apk/${f//\$/\\$}\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/${f//\$/\\$}\""
    else
        LOG "- Patching \"$f\" in /system/system/priv-app/SecSettings.apk"
        if [[ "$f" == *"res/values"* ]]; then
            PATCH_INST="/<\/resources>/i"
            CONTENT="$(sed -e "/?xml/d" -e "/resources>/d" "$MODPATH/SecSettings.apk/$f")"
        else
            PATCH_INST="$(head -n 1 "$MODPATH/SecSettings.apk/$f")"
            CONTENT="$(tail -n +2 "$MODPATH/SecSettings.apk/$f")"
        fi
        CONTENT="$(sed -e "s/\"/\\\\\"/g" -e "s/\\$/\\\\$/g" -e "s/ /\\\ /g" -e "s/\\\\n/\\\\\\\\\n/g" <<< "$CONTENT")"
        CONTENT="$(sed -E ':a;N;$!ba;s/\r{0,1}\n/\\n/g' <<< "$CONTENT")"
        EVAL "sed -i \"$PATCH_INST $CONTENT\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f\""
    fi
done < <(find "$MODPATH/SecSettings.apk" -type f)

# Add UN1CA Settings SearchIndexableData registrations
SEARCH_INDEXABLE_RESOURCES="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/android/settingslib/search/SearchIndexableResourcesMobile.smali' -printf '%P\n' -quit)"
SEARCH_FEATURE_PROVIDER="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/android/settings/search/SearchFeatureProviderImpl$$ExternalSyntheticLambda0.smali' \
    -printf '%P\n' -quit)"
[ "$SEARCH_INDEXABLE_RESOURCES" ] || ABORT "SearchIndexableResourcesMobile.smali not found"
[ "$SEARCH_FEATURE_PROVIDER" ] || ABORT "SearchFeatureProviderImpl lambda not found"
LOG "- Patching \"$SEARCH_INDEXABLE_RESOURCES\" in /system/system/priv-app/SecSettings.apk"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$SEARCH_INDEXABLE_RESOURCES" "replaceall" \
    '.class public final Lcom/android/settingslib/search/SearchIndexableResourcesMobile;' \
    '.class public Lcom/android/settingslib/search/SearchIndexableResourcesMobile;' \
    > /dev/null
LOG "- Patching \"$SEARCH_FEATURE_PROVIDER\" in /system/system/priv-app/SecSettings.apk"
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$SEARCH_FEATURE_PROVIDER" "replace" \
    'invoke()Ljava/lang/Object;' \
    'return-object p0' \
    '    invoke-static {p0}, Lio/mesalabs/unica/search/UnicaSearchIndexableResources;->addIndexes(Lcom/android/settingslib/search/SearchIndexableResourcesBase;)V\n\n    return-object p0' \
    > /dev/null

# Hide "Intelligent features" ("Fitur cerdas") from Advanced Features & Settings Search
INTELLIGENT_FEATURES_CTRL="$(find "$SECSETTINGS_APK" -type f \
    -path '*/com/samsung/android/settings/usefulfeature/intelligence/intelligentfeatures/controller/IntelligentFeaturesPreferenceController.smali' -printf '%P\n' -quit)"
if [ -n "$INTELLIGENT_FEATURES_CTRL" ]; then
    LOG "- Hiding Intelligent features (Fitur cerdas) in Advanced Features"
    SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "$INTELLIGENT_FEATURES_CTRL" "return" \
        'getAvailabilityStatus()I' '3' \
        > /dev/null
fi
if [ -f "$SECSETTINGS_APK/res/xml/sec_useful_feature.xml" ]; then
    EVAL "sed -i '/key_intelligent_features/d' \"$SECSETTINGS_APK/res/xml/sec_useful_feature.xml\""
fi
unset INTELLIGENT_FEATURES_CTRL

DECODE_APK "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
TOP_LEVEL_KEYS_COLLECTOR="$(find "$APKTOOL_DIR/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
    -type f -path '*/com/samsung/android/settings/intelligence/search/categorizing/TopLevelKeysCollector.smali' \
    -printf '%P\n' -quit)"
[ "$TOP_LEVEL_KEYS_COLLECTOR" ] || ABORT "TopLevelKeysCollector.smali not found"
LOG "- Patching \"$TOP_LEVEL_KEYS_COLLECTOR\" in /system/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk"
TOP_LEVEL_KEYS_FILE="$APKTOOL_DIR/system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk/$TOP_LEVEL_KEYS_COLLECTOR"
if ! grep -q -F '"top_level_unica"' "$TOP_LEVEL_KEYS_FILE"; then
    TOP_LEVEL_KEYS_LOCALS="$(awk '
        /^\.method .*<init>\(Landroid\/content\/Context;\)V$/ { inside=1; next }
        inside && /^    \.locals [0-9]+$/ { print $2; exit }
    ' "$TOP_LEVEL_KEYS_FILE")"
    TOP_LEVEL_KEYS_ARRAY="$(awk '
        /^\.method .*<init>\(Landroid\/content\/Context;\)V$/ { inside=1; next }
        inside && /filled-new-array\/range \{v1 \.\. v[0-9]+\}, \[Ljava\/lang\/String;/ {
            print
            exit
        }
        inside && /^\.end method$/ { exit }
    ' "$TOP_LEVEL_KEYS_FILE")"
    if [[ ! "$TOP_LEVEL_KEYS_LOCALS" =~ ^[0-9]+$ ]] || \
            [[ ! "$TOP_LEVEL_KEYS_ARRAY" =~ v1[[:space:]]+\.\.[[:space:]]+v([0-9]+) ]]; then
        ABORT "Unable to resolve TopLevelKeysCollector registers"
    fi
    TOP_LEVEL_KEYS_LAST_REGISTER="${BASH_REMATCH[1]}"
    TOP_LEVEL_KEYS_NEW_REGISTER=$((TOP_LEVEL_KEYS_LAST_REGISTER + 1))
    TOP_LEVEL_KEYS_NEW_LOCALS=$((TOP_LEVEL_KEYS_LOCALS + 1))
    SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
        "$TOP_LEVEL_KEYS_COLLECTOR" "replace" \
        '<init>(Landroid/content/Context;)V' \
        ".locals $TOP_LEVEL_KEYS_LOCALS" \
        ".locals $TOP_LEVEL_KEYS_NEW_LOCALS" \
        > /dev/null
    SMALI_PATCH "system" "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" \
        "$TOP_LEVEL_KEYS_COLLECTOR" "replace" \
        '<init>(Landroid/content/Context;)V' \
        "$TOP_LEVEL_KEYS_ARRAY" \
        "    const-string v$TOP_LEVEL_KEYS_NEW_REGISTER, \"top_level_unica\"\n\n    filled-new-array/range {v1 .. v$TOP_LEVEL_KEYS_NEW_REGISTER}, [Ljava/lang/String;" \
        > /dev/null
fi

# Default HWUI renderer to SkiaGL (user can opt-in to Vulkan via toggle)
SET_PROP "system" "persist.sys.unica.vulkan" "false"
SET_PROP "system" "debug.hwui.renderer" "skiagl"

unset PATCH_INST CONTENT SECSETTINGS_APK SOFTWARE_UPDATE_UTILS
unset ONEUI_VERSION_CONTROLLER MODEL_NAME_GETTER SEARCH_INDEXABLE_RESOURCES SEARCH_FEATURE_PROVIDER
unset TOP_LEVEL_KEYS_COLLECTOR

LOG_STEP_OUT
