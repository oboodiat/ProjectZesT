#!/system/bin/sh

LOG_TAG="ZesTBootAnim"
MODULE_ROOT="/data/adb/modules"
MODULE_ZIP_REL="system/media/bootanimation.zip"
CACHE_DIR="/data/misc/bootanim"
CACHE_ZIP="$CACHE_DIR/rezoss.zip"
AOSP_BOOTANIM="/system/bin/bootanimation_zip"
CUSTOM_PROP="persist.sys.zest.custom_bootanim"
WAIT_TIMEOUT=15
BOOTANIM_WAIT_TIMEOUT=60

log_msg()
{
    log -t "$LOG_TAG" "$1"
}

is_boot_completed()
{
    [ "$(getprop sys.boot_completed 2>/dev/null)" = "1" ]
}

is_stock_bootanim_running()
{
    [ "$(getprop init.svc.bootanim 2>/dev/null)" = "running" ]
}

is_custom_bootanim_running()
{
    [ "$(getprop init.svc.rezoss_bootanim 2>/dev/null)" = "running" ]
}

find_module_zip_once()
{
    FOUND_ZIP=""
    [ -d "$MODULE_ROOT" ] || return 1
    for MODULE_DIR in "$MODULE_ROOT"/*; do
        [ -d "$MODULE_DIR" ] || continue
        [ -f "$MODULE_DIR/module.prop" ] || continue
        [ -f "$MODULE_DIR/disable" ] && continue
        [ -f "$MODULE_DIR/remove" ] && continue
        MODULE_ZIP="$MODULE_DIR/$MODULE_ZIP_REL"
        [ -s "$MODULE_ZIP" ] || continue
        FOUND_ZIP="$MODULE_ZIP"
        return 0
    done
    return 1
}

cache_module_zip()
{
    SRC_ZIP="$1"
    TMP_ZIP="$CACHE_ZIP.tmp.$$"
    mkdir -p "$CACHE_DIR" || return 1
    rm -f "$TMP_ZIP" 2>/dev/null
    cp "$SRC_ZIP" "$TMP_ZIP" || { rm -f "$TMP_ZIP" 2>/dev/null; return 1; }
    chown system:graphics "$TMP_ZIP" 2>/dev/null || chown system:system "$TMP_ZIP" 2>/dev/null || true
    chmod 0644 "$TMP_ZIP" 2>/dev/null || true
    restorecon "$TMP_ZIP" 2>/dev/null || true
    mv -f "$TMP_ZIP" "$CACHE_ZIP" || { rm -f "$TMP_ZIP" 2>/dev/null; return 1; }
    restorecon "$CACHE_ZIP" 2>/dev/null || true
    log_msg "cached module bootanimation from $SRC_ZIP"
    return 0
}

start_custom_bootanim()
{
    WAITED=0
    [ -x "$AOSP_BOOTANIM" ] || return 0
    [ -s "$CACHE_ZIP" ] || return 0
    is_custom_bootanim_running && return 0

    while [ "$WAITED" -le "$BOOTANIM_WAIT_TIMEOUT" ]; do
        is_custom_bootanim_running && return 0
        if is_stock_bootanim_running; then
            setprop ctl.stop bootanim 2>/dev/null
            setprop ctl.start rezoss_bootanim 2>/dev/null
            log_msg "started AOSP zip bootanimation service"
            return 0
        fi
        is_boot_completed && return 0
        [ "$WAITED" -ge "$BOOTANIM_WAIT_TIMEOUT" ] && break
        sleep 1
        WAITED=$((WAITED + 1))
    done
    return 0
}

# Priority 1: User-selected bootanimation.zip from ProjectZesT Exclusive Settings
if [ "$(getprop "$CUSTOM_PROP" 2>/dev/null)" = "1" ] && [ -s "$CACHE_ZIP" ]; then
    chmod 0644 "$CACHE_ZIP" 2>/dev/null || true
    restorecon "$CACHE_ZIP" 2>/dev/null || true
    start_custom_bootanim
    exit 0
fi

# Priority 2: Magisk / KernelSU module bootanimation.zip
WAITED=0
while [ "$WAITED" -le "$WAIT_TIMEOUT" ]; do
    if find_module_zip_once; then
        if cache_module_zip "$FOUND_ZIP"; then
            start_custom_bootanim
        fi
        exit 0
    fi
    is_boot_completed && break
    [ "$WAITED" -ge "$WAIT_TIMEOUT" ] && break
    sleep 1
    WAITED=$((WAITED + 1))
done

# Priority 3: Keep stock Samsung QMG bootanimation
if [ -e "$CACHE_ZIP" ] && ! is_custom_bootanim_running; then
    rm -f "$CACHE_ZIP" 2>/dev/null
fi
exit 0
