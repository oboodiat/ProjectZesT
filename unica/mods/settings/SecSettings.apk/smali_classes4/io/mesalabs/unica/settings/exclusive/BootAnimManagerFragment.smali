.class public Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "BootAnimManagerFragment.java"


# static fields
.field private static final CACHE_DIR:Ljava/lang/String; = "/data/misc/bootanim"

.field private static final CACHE_ZIP:Ljava/lang/String; = "/data/misc/bootanim/rezoss.zip"

.field private static final PROP_CUSTOM:Ljava/lang/String; = "persist.sys.zest.custom_bootanim"

.field private static final REQ_PICK_ZIP:I = 0x1339

.field private static final SECURE_NAME:Ljava/lang/String; = "zest_bootanim_name"


# direct methods
.method static bridge synthetic -$$Nest$mresetBootAnim(Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->resetBootAnim()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private applyZip(Landroid/net/Uri;)V
    .registers 11

    .line 119
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 120
    if-nez v0, :cond_7

    return-void

    .line 121
    :cond_7
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/bootanim"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_17

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 123
    :cond_17
    new-instance v1, Ljava/io/File;

    const-string v3, "rezoss.zip.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/bootanim/rezoss.zip"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 126
    const/4 v3, 0x1

    :try_start_26
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    .line 127
    if-eqz v4, :cond_e6

    .line 128
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_35
    .catchall {:try_start_26 .. :try_end_35} :catchall_ee

    .line 130
    const/16 v6, 0x4000

    :try_start_37
    new-array v6, v6, [B

    .line 132
    :goto_39
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, 0x0

    if-lez v7, :cond_44

    invoke-virtual {v5, v6, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_39

    .line 133
    :cond_44
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V
    :try_end_47
    .catchall {:try_start_37 .. :try_end_47} :catchall_da

    .line 135
    :try_start_47
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4c

    :catchall_4b
    move-exception v4

    .line 136
    :goto_4c
    :try_start_4c
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_52

    :catchall_50
    move-exception v4

    .line 137
    nop

    .line 139
    :goto_52
    nop

    .line 140
    :try_start_53
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_58
    .catchall {:try_start_53 .. :try_end_58} :catchall_ee

    .line 142
    :try_start_58
    const-string v5, "desc.txt"

    invoke-virtual {v4, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    .line 143
    if-eqz v5, :cond_68

    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5
    :try_end_64
    .catchall {:try_start_58 .. :try_end_64} :catchall_d3

    if-nez v5, :cond_68

    move v5, v3

    goto :goto_69

    :cond_68
    move v5, v8

    .line 145
    :goto_69
    :try_start_69
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_6f

    :catchall_6d
    move-exception v4

    .line 146
    nop

    .line 147
    :goto_6f
    if-nez v5, :cond_7e

    .line 148
    :try_start_71
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 149
    const-string p1, "Invalid bootanimation.zip (missing desc.txt)"

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 150
    return-void

    .line 152
    :cond_7e
    invoke-virtual {v1, v3, v8}, Ljava/io/File;->setReadable(ZZ)Z

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_8a

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 154
    :cond_8a
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_cb

    .line 155
    invoke-virtual {v2, v3, v8}, Ljava/io/File;->setReadable(ZZ)Z

    .line 156
    invoke-static {v0, p1}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 157
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "zest_bootanim_name"

    invoke-static {v2, v4, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 158
    const-string v2, "persist.sys.zest.custom_bootanim"

    const-string v4, "1"

    invoke-static {v2, v4}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->refreshStatus()V

    .line 160
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Applied: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " (reboot to see)"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 164
    goto :goto_110

    .line 154
    :cond_cb
    new-instance p1, Ljava/lang/Exception;

    const-string v2, "Failed to install bootanimation.zip"

    invoke-direct {p1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_d3
    .catchall {:try_start_71 .. :try_end_d3} :catchall_ee

    .line 145
    :catchall_d3
    move-exception p1

    :try_start_d4
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d7
    .catchall {:try_start_d4 .. :try_end_d7} :catchall_d8

    goto :goto_d9

    :catchall_d8
    move-exception v2

    .line 146
    :goto_d9
    :try_start_d9
    throw p1
    :try_end_da
    .catchall {:try_start_d9 .. :try_end_da} :catchall_ee

    .line 135
    :catchall_da
    move-exception p1

    :try_start_db
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    goto :goto_e0

    :catchall_df
    move-exception v2

    .line 136
    :goto_e0
    :try_start_e0
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_e4

    goto :goto_e5

    :catchall_e4
    move-exception v2

    .line 137
    :goto_e5
    :try_start_e5
    throw p1

    .line 127
    :cond_e6
    new-instance p1, Ljava/lang/Exception;

    const-string v2, "Cannot open file"

    invoke-direct {p1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_ee
    .catchall {:try_start_e5 .. :try_end_ee} :catchall_ee

    .line 161
    :catchall_ee
    move-exception p1

    .line 162
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 163
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 165
    :goto_110
    return-void
.end method

.method private bindAll()V
    .registers 3

    .line 59
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->refreshStatus()V

    .line 60
    const-string v0, "zest_bootanim_pick"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 61
    if-eqz v0, :cond_13

    .line 62
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 81
    :cond_13
    const-string v0, "zest_bootanim_reset"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 82
    if-eqz v0, :cond_23

    .line 83
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 91
    :cond_23
    return-void
.end method

.method private static getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 201
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 202
    const-string v1, "get"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 203
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_24
    .catchall {:try_start_0 .. :try_end_24} :catchall_25

    return-object p0

    .line 204
    :catchall_25
    move-exception p0

    .line 205
    return-object p1
.end method

.method private static queryDisplayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 8

    .line 184
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string p0, "_display_name"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_35

    .line 185
    if-eqz p0, :cond_36

    .line 187
    :try_start_14
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 188
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 189
    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_25
    .catchall {:try_start_14 .. :try_end_25} :catchall_2f

    if-nez v0, :cond_2b

    .line 192
    :try_start_27
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 189
    return-object p1

    .line 192
    :cond_2b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 193
    goto :goto_36

    .line 192
    :catchall_2f
    move-exception v0

    move-object p1, v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 193
    throw p1
    :try_end_35
    .catchall {:try_start_27 .. :try_end_35} :catchall_35

    .line 195
    :catchall_35
    move-exception v0

    :cond_36
    :goto_36
    nop

    .line 196
    const-string p0, "bootanimation.zip"

    return-object p0
.end method

.method private refreshStatus()V
    .registers 7

    .line 94
    const-string v0, "zest_bootanim_status"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 95
    if-nez v0, :cond_9

    return-void

    .line 96
    :cond_9
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 97
    if-nez v1, :cond_10

    return-void

    .line 98
    :cond_10
    const-string v2, "persist.sys.zest.custom_bootanim"

    const-string v3, "0"

    invoke-static {v2, v3}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->getProp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/bootanim/rezoss.zip"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2f

    const/4 v2, 0x1

    goto :goto_30

    :cond_2f
    const/4 v2, 0x0

    .line 99
    :goto_30
    if-eqz v2, :cond_4a

    .line 100
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "zest_bootanim_name"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 101
    if-eqz v1, :cond_44

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_46

    :cond_44
    const-string v1, "bootanimation.zip"

    .line 102
    :cond_46
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 103
    goto :goto_66

    .line 104
    :cond_4a
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "string"

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "zest_bootanim_status_stock"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 105
    if-eqz v2, :cond_61

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_63

    :cond_61
    const-string v1, "Stock Samsung (QMG)"

    :goto_63
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 107
    :goto_66
    return-void
.end method

.method private resetBootAnim()V
    .registers 5

    .line 168
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 169
    if-nez v0, :cond_7

    return-void

    .line 171
    :cond_7
    :try_start_7
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/bootanim/rezoss.zip"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 172
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 173
    :cond_17
    const-string v1, "persist.sys.zest.custom_bootanim"

    const-string v2, "0"

    invoke-static {v1, v2}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->setProp(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "zest_bootanim_name"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 175
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->refreshStatus()V

    .line 176
    const-string v1, "Restored Stock Samsung Boot Animation (reboot to apply)"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_36
    .catchall {:try_start_7 .. :try_end_36} :catchall_37

    .line 179
    goto :goto_57

    .line 177
    :catchall_37
    move-exception v1

    .line 178
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Reset failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 180
    :goto_57
    return-void
.end method

.method private static setProp(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 211
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 212
    const-string v1, "set"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 213
    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    goto :goto_23

    .line 214
    :catchall_22
    move-exception p0

    :goto_23
    nop

    .line 215
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 30
    const-string v0, "BootAnimManagerFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 35
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 40
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 41
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 42
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_bootanim_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 111
    invoke-super {p0, p1, p2, p3}, Lcom/android/settings/dashboard/DashboardFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 112
    const/16 v0, 0x1339

    if-ne p1, v0, :cond_18

    const/4 p1, -0x1

    if-ne p2, p1, :cond_18

    if-nez p3, :cond_d

    goto :goto_18

    .line 113
    :cond_d
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 114
    if-nez p1, :cond_14

    return-void

    .line 115
    :cond_14
    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->applyZip(Landroid/net/Uri;)V

    .line 116
    return-void

    .line 112
    :cond_18
    :goto_18
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 47
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->bindAll()V

    .line 49
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 53
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 54
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 55
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->bindAll()V

    .line 56
    return-void
.end method
