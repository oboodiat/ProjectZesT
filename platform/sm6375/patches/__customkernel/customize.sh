KERNEL_API="https://api.github.com/repos/blxyzY/android_kernel_samsung_a23_5.15/releases/latest"
KERNEL_ZIP_URL="$(curl -fsSL "$KERNEL_API" | grep -oE '"browser_download_url":[[:space:]]*"[^"]+\.zip"' | head -n 1 | cut -d '"' -f 4)"

if [ -z "$KERNEL_ZIP_URL" ]; then
    LOGE "Failed to retrieve the kernel .zip URL from $KERNEL_API"
    return 1
fi

KERNEL_TMP="$TMP_DIR/kernel_pkg"
EVAL "rm -rf \"$KERNEL_TMP\" && mkdir -p \"$KERNEL_TMP/unzipped\""

LOG "  - Downloading and extracting the kernel archive..."
DOWNLOAD_FILE "$KERNEL_ZIP_URL" "$KERNEL_TMP/kernel.zip"
EVAL "unzip -oq \"$KERNEL_TMP/kernel.zip\" -d \"$KERNEL_TMP/unzipped\""
LOG "  - Done: Kernel archive successfully extracted"

LOG "  - Copying boot.img, dtbo.img, and vendor_boot.img..."
for IMG in boot.img dtbo.img vendor_boot.img; do
    FOUND_IMG="$(find "$KERNEL_TMP/unzipped" -type f -name "$IMG" -print -quit)"
    if [ -n "$FOUND_IMG" ]; then
        EVAL "rm -f \"$WORK_DIR/kernel/$IMG\""
        EVAL "cp -f \"$FOUND_IMG\" \"$WORK_DIR/kernel/$IMG\""
        LOG "    + Done copying $IMG"
    else
        LOGW "    ! $IMG not found in the kernel archives"
    fi
done

sudo modprobe f2fs 2>/dev/null || true

for PART in vendor vendor_dlkm; do
    FOUND_PART="$(find "$KERNEL_TMP/unzipped" -type f -name "${PART}.img" -print -quit)"
    [ -z "$FOUND_PART" ] && continue

    LOG "  - Processing partition ${PART}.img (F2FS)..."
    if file "$FOUND_PART" | grep -q "Android sparse image"; then
        LOG "    + convert ${PART}.img (sparse) ke raw image..."
        EVAL "simg2img \"$FOUND_PART\" \"$KERNEL_TMP/${PART}.raw.img\""
        FOUND_PART="$KERNEL_TMP/${PART}.raw.img"
    fi

    PART_MNT="$KERNEL_TMP/${PART}_mnt"
    EVAL "mkdir -p \"$PART_MNT\""

    if ! sudo mount -t f2fs -o ro,loop "$FOUND_PART" "$PART_MNT"; then
        LOGE "failed mount ${PART}.img as F2FS"
        EVAL "rm -rf \"$KERNEL_TMP\""
        return 1
    fi

    LOG "    + copying the ${PART}.img ke \$WORK_DIR/${PART}..."
    EVAL "rm -rf \"$WORK_DIR/$PART\" && mkdir -p \"$WORK_DIR/$PART\""
    sudo cp -a "$PART_MNT/." "$WORK_DIR/$PART/"
    sudo chown -R "$(id -u):$(id -g)" "$WORK_DIR/$PART"
    LOG "    + Finished copying the content ${PART}"

    LOG "    + created fs_config-${PART} dan file_context-${PART}..."
    sudo python3 - "$PART_MNT" "$PART" "$WORK_DIR/configs/fs_config-$PART" "$WORK_DIR/configs/file_context-$PART" << 'PY'
import os, re, stat, struct, sys

mnt_dir, part, fs_cfg_out, fc_out = sys.argv[1:5]
escape_re = re.compile(r'([.^$*+?{}\[\]\\|()])')

fs_lines = []
fc_lines = []

def record(full_path, rel_path):
    st = os.lstat(full_path)
    uid, gid = st.st_uid, st.st_gid
    mode = f"{stat.S_IMODE(st.st_mode):04o}"

    cap_str = ""
    try:
        cap_raw = os.getxattr(full_path, "security.capability", follow_symlinks=False)
        if len(cap_raw) >= 16:
            low, high = struct.unpack_from("<I4xI", cap_raw, 4)
            perm = low | (high << 32)
            if perm:
                cap_str = f" capabilities=0x{perm:x}"
    except OSError:
        pass

    if rel_path == ".":
        # Tambahkan entri root "/" wajib untuk mkfs.erofs
        fs_lines.append(f"/ {uid} {gid} {mode}{cap_str}\n")
        aosp_path = part
    else:
        aosp_path = f"{part}/{rel_path}"

    fs_lines.append(f"{aosp_path} {uid} {gid} {mode}{cap_str}\n")

    try:
        ctx = os.getxattr(full_path, "security.selinux", follow_symlinks=False).rstrip(b"\x00").decode("utf-8", errors="replace")
        if ctx:
            fc_path = "/" + escape_re.sub(r"\\\1", aosp_path)
            fc_lines.append(f"{fc_path} {ctx}\n")
            if rel_path == ".":
                fc_lines.append(f"/ {ctx}\n")
    except OSError:
        pass

record(mnt_dir, ".")
for root, dirs, files in os.walk(mnt_dir):
    dirs.sort()
    files.sort()
    for name in dirs + files:
        full = os.path.join(root, name)
        rel = os.path.relpath(full, mnt_dir)
        record(full, rel)

# Sortir & hapus duplikat agar valid untuk binary search mkfs.erofs
fs_lines = sorted(set(fs_lines))
fc_lines = sorted(set(fc_lines))

os.makedirs(os.path.dirname(fs_cfg_out), exist_ok=True)
with open(fs_cfg_out, "w", encoding="utf-8") as f:
    f.writelines(fs_lines)
with open(fc_out, "w", encoding="utf-8") as f:
    f.writelines(fc_lines)
PY

    sudo chown "$(id -u):$(id -g)" "$WORK_DIR/configs/fs_config-$PART" "$WORK_DIR/configs/file_context-$PART"
    sudo umount "$PART_MNT"
    LOG "  - Finished processing partition ${PART} (unmounted)"
done

EVAL "rm -rf \"$KERNEL_TMP\""
LOG "  - Done: All kernel files and vendor partitions are complete"
unset KERNEL_API KERNEL_ZIP_URL KERNEL_TMP IMG FOUND_IMG PART FOUND_PART PART_MNT
