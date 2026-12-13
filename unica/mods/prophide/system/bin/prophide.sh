#!/system/bin/sh
# https://android.googlesource.com/platform/external/avb/+/88b13e12a0ebe3c5195dbb5f48ba00ec896d1517

# Verified Boot / AVB / Bootloader state
rezetprop -n ro.boot.flash.locked "1"
rezetprop -n ro.boot.vbmeta.avb_version "1.3"
rezetprop -n ro.boot.other.vbmeta.avb_version "1.3"
rezetprop -n ro.boot.vbmeta.device_state "locked"
rezetprop -n ro.boot.vbmeta.digest "$(dd if=/dev/block/by-name/vbmeta bs=1 count=VB_SIZE 2> /dev/null | sha256sum -b | cut -d ' ' -f 1)"
rezetprop -n ro.boot.vbmeta.hash_alg "sha256"
rezetprop -n ro.boot.vbmeta.invalidate_on_error "yes"
rezetprop -n ro.boot.vbmeta.public_key_digest "$(dd if=/dev/block/by-name/vbmeta bs=1 skip=PK_OFFSET count=PK_SIZE 2> /dev/null | sha256sum -b | cut -d ' ' -f 1)"
rezetprop -n ro.boot.vbmeta.size "VB_SIZE"
rezetprop -n ro.boot.verifiedbootstate "green"
rezetprop -n ro.boot.veritymode "enforcing"
rezetprop -n ro.boot.veritymode.managed "yes"
rezetprop -n ro.boot.mode "normal"
rezetprop -n ro.boot.selinux "enforcing"
rezetprop -n ro.is_ever_orange "0"
rezetprop -n vendor.boot.verifiedbootstate "green"
rezetprop -n vendor.boot.vbmeta.device_state "locked"

# Knox / Warranty / OEM Unlock state
rezetprop -n ro.boot.warranty_bit "0"
rezetprop -n ro.vendor.boot.warranty_bit "0"
rezetprop -n ro.warranty_bit "0"
rezetprop -n ro.vendor.warranty_bit "0"
rezetprop -n ro.oem_unlock_supported "0"
rezetprop -n ro.boot.oem_unlock_support "0"
rezetprop -n sys.oem_unlock_allowed "0"

# Production / Debug / Security state
rezetprop -n ro.secure "1"
rezetprop -n ro.adb.secure "1"
rezetprop -n ro.debuggable "0"
rezetprop -n ro.force.debuggable "0"
rezetprop -n ro.build.type "user"
rezetprop -n ro.build.tags "release-keys"
rezetprop -n ro.build.selinux "0"
rezetprop -n ro.crypto.state "encrypted"
rezetprop -n service.adb.root "0"
rezetprop -n ro.vendor.build.security_patch "$(getprop ro.build.version.security_patch)"
