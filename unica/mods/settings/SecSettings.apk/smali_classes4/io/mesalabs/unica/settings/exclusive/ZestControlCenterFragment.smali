.class public Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestControlCenterFragment.java"


# static fields
.field private static final APP_KINDS:[Ljava/lang/String;

.field private static final APP_LABELS:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "controlcenter"

.field private static final URI_HAPTIC:Landroid/net/Uri;

.field private static final URI_MAIN:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mnotifyChanged(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->notifyChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprefs(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)Landroid/content/SharedPreferences;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowAppPickerForKind(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->showAppPickerForKind(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowKindSelector(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->showKindSelector()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetAPP_KINDS()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_KINDS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetAPP_LABELS()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_LABELS:[Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 14

    .line 28
    const-string v0, "content://dev.flexy.controlcenter.settings"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_MAIN:Landroid/net/Uri;

    .line 29
    const-string v0, "content://dev.flexy.controlcenter.settings/haptic"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_HAPTIC:Landroid/net/Uri;

    .line 31
    const/4 v0, 0x7

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "translate"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "home"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "recognizemusic"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "voicememo"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "magnifier"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "quicknote"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "googlewallet"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    sput-object v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_KINDS:[Ljava/lang/String;

    .line 35
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Translate"

    aput-object v1, v0, v3

    const-string v1, "Home"

    aput-object v1, v0, v4

    const-string v1, "Recognize Music"

    aput-object v1, v0, v5

    const-string v1, "Voice Memo"

    aput-object v1, v0, v6

    const-string v1, "Magnifier"

    aput-object v1, v0, v7

    const-string v1, "Quick Note"

    aput-object v1, v0, v8

    const-string v1, "Wallet"

    aput-object v1, v0, v9

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_LABELS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 11

    .line 99
    const-string v0, "unica_control_center"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindGlobalToggle(Ljava/lang/String;Z)V

    .line 102
    const-string v0, "ios_motion"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 103
    const-string v0, "glass_refract"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    const-string v0, "glass_edge27"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    const-string v0, "legacy_motion"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 104
    const-string v0, "notif_center"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 105
    const-string v0, "nc_blur"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 106
    const-string v0, "haptic_on"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 107
    const-string v0, "haptic_touch"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindPrefIntToggle(Ljava/lang/String;Z)V

    .line 110
    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/String;

    const-string v4, "System Live Blur"

    aput-object v4, v3, v2

    const-string v4, "Screen Capture Blur"

    aput-object v4, v3, v1

    const-string v4, "backdrop"

    const-string v5, "Backdrop Blur Mode"

    invoke-direct {p0, v4, v5, v3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 114
    const/4 v3, 0x7

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "System Default"

    aput-object v4, v3, v2

    const-string v4, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    aput-object v4, v3, v1

    const-string v4, "English"

    aput-object v4, v3, v0

    const-string v4, "Espa\u00f1ol"

    const/4 v5, 0x3

    aput-object v4, v3, v5

    const/4 v4, 0x4

    const-string v6, "Portugu\u00eas"

    aput-object v6, v3, v4

    const/4 v4, 0x5

    const-string v6, "Bahasa Indonesia"

    aput-object v6, v3, v4

    const/4 v4, 0x6

    const-string v6, "\u0627\u0644\u0639\u0631\u0628\u064a\u0629"

    aput-object v6, v3, v4

    const-string v4, "lang"

    const-string v6, "Panel Language"

    invoke-direct {p0, v4, v6, v3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 118
    new-array v3, v5, [Ljava/lang/String;

    const-string v4, "Page (Soft Swell)"

    aput-object v4, v3, v2

    const-string v4, "Click (Short Tap)"

    aput-object v4, v3, v1

    const-string v1, "Tick (Lightest)"

    aput-object v1, v3, v0

    const-string v0, "haptic_style"

    const-string v1, "Haptic Feel"

    invoke-direct {p0, v0, v1, v3, v2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    .line 122
    const/16 v8, 0x64

    const-string v9, "%"

    const-string v5, "haptic_strength"

    const/16 v6, 0xa

    const/16 v7, 0xc8

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    const/16 v8, 0x32

    const-string v9, "%"

    const-string v5, "glass_clarity"

    const/4 v6, 0x0

    const/16 v7, 0x64

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 125
    const-string v0, "haptic_try"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 126
    if-eqz v0, :cond_94

    .line 127
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 146
    :cond_94
    const-string v0, "cc_custom_apps"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 147
    if-eqz v0, :cond_a4

    .line 148
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$2;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 158
    :cond_a4
    const-string v0, "cc_reset_apps"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 159
    if-eqz v0, :cond_b4

    .line 160
    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 180
    :cond_b4
    return-void
.end method

.method private bindChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 14

    .line 302
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v7

    .line 303
    if-nez v7, :cond_7

    return-void

    .line 304
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 305
    if-eqz v0, :cond_12

    invoke-interface {v0, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_13

    :cond_12
    move v0, p4

    .line 306
    :goto_13
    if-ltz v0, :cond_18

    array-length v1, p3

    if-lt v0, v1, :cond_19

    :cond_18
    move v0, p4

    .line 307
    :cond_19
    aget-object v0, p3, v0

    invoke-virtual {v7, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 308
    new-instance v8, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p1

    move v3, p4

    move-object v4, p3

    move-object v5, p2

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$9;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Landroidx/preference/Preference;)V

    invoke-virtual {v7, v8}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 332
    return-void
.end method

.method private bindGlobalToggle(Ljava/lang/String;Z)V
    .registers 8

    .line 257
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 258
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 259
    :cond_9
    check-cast v0, Landroidx/preference/TwoStatePreference;

    .line 260
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 261
    nop

    .line 262
    if-eqz v1, :cond_29

    .line 264
    :try_start_12
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_1c

    move v4, v2

    goto :goto_1d

    :cond_1c
    move v4, v3

    :goto_1d
    invoke-static {v1, p1, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2
    :try_end_21
    .catchall {:try_start_12 .. :try_end_21} :catchall_27

    if-eqz p2, :cond_25

    move p2, v2

    goto :goto_26

    :cond_25
    move p2, v3

    .line 265
    :goto_26
    goto :goto_29

    :catchall_27
    move-exception v1

    goto :goto_26

    .line 267
    :cond_29
    :goto_29
    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 268
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$7;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$7;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/TwoStatePreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 280
    return-void
.end method

.method private bindPrefIntToggle(Ljava/lang/String;Z)V
    .registers 6

    .line 283
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 284
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 285
    :cond_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 286
    if-nez v1, :cond_10

    return-void

    .line 287
    :cond_10
    move-object v2, v0

    check-cast v2, Landroidx/preference/TwoStatePreference;

    invoke-direct {p0, v1, p1, p2}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->readIntBool(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 288
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$8;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$8;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 299
    return-void
.end method

.method private bindSeek(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 335
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 336
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 337
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 338
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 339
    if-eqz v1, :cond_15

    invoke-interface {v1, p1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    .line 340
    :cond_15
    if-ge p4, p2, :cond_18

    move p4, p2

    .line 341
    :cond_18
    if-le p4, p3, :cond_1b

    move p4, p3

    .line 342
    :cond_1b
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 343
    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 344
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 345
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 346
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$10;

    invoke-direct {p2, p0, p1, v0, p5}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$10;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Ljava/lang/String;Landroidx/preference/SeekBarPreference;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 359
    return-void
.end method

.method private notifyChanged()V
    .registers 5

    .line 76
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 77
    if-nez v0, :cond_7

    return-void

    .line 79
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_MAIN:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 80
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->URI_HAPTIC:Landroid/net/Uri;

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1b

    goto :goto_1c

    .line 81
    :catchall_1b
    move-exception v0

    :goto_1c
    nop

    .line 82
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .line 71
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 72
    if-eqz v0, :cond_e

    const-string v1, "controlcenter"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return-object v0
.end method

.method private readIntBool(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z
    .registers 7

    .line 86
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_6

    move v2, v0

    goto :goto_7

    :cond_6
    move v2, v1

    :goto_7
    :try_start_7
    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_b
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_b} :catch_10

    if-eqz p1, :cond_e

    goto :goto_f

    :cond_e
    move v0, v1

    :goto_f
    return v0

    .line 87
    :catch_10
    move-exception v0

    .line 88
    nop

    .line 90
    :try_start_12
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_17

    .line 91
    :goto_16
    goto :goto_19

    :catchall_17
    move-exception v0

    goto :goto_16

    .line 92
    :goto_19
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 93
    return p3
.end method

.method private showAppPickerForKind(Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 206
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 207
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 208
    if-eqz v5, :cond_b0

    if-nez v2, :cond_e

    goto/16 :goto_b0

    .line 209
    :cond_e
    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 210
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 211
    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 212
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 214
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 215
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 216
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_31
    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_67

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/ResolveInfo;

    .line 217
    iget-object v9, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v9, :cond_43

    goto :goto_31

    .line 218
    :cond_43
    iget-object v9, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 219
    if-eqz v9, :cond_31

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_50

    goto :goto_31

    .line 220
    :cond_50
    invoke-virtual {v7, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    .line 221
    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/String;

    if-eqz v7, :cond_5e

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5f

    :cond_5e
    move-object v7, v9

    :goto_5f
    aput-object v7, v10, v3

    aput-object v9, v10, v8

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    goto :goto_31

    .line 223
    :cond_67
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$5;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$5;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 230
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v8

    new-array v7, v0, [Ljava/lang/CharSequence;

    .line 231
    const-string v0, "System Default"

    aput-object v0, v7, v3

    .line 232
    move v0, v3

    :goto_7b
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_8f

    .line 233
    add-int/lit8 v1, v0, 0x1

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v3

    aput-object v0, v7, v1

    .line 232
    move v0, v1

    goto :goto_7b

    .line 236
    :cond_8f
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 237
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v8

    new-instance v9, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;

    move-object v0, v9

    move-object v1, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$6;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/util/List;Landroid/content/Context;Ljava/lang/String;)V

    .line 238
    invoke-virtual {v8, v7, v9}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 252
    const/high16 p2, 0x1040000

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 254
    return-void

    .line 208
    :cond_b0
    :goto_b0
    return-void
.end method

.method private showKindSelector()V
    .registers 8

    .line 183
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 184
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 185
    if-eqz v0, :cond_9b

    if-nez v1, :cond_e

    goto/16 :goto_9b

    .line 186
    :cond_e
    sget-object v2, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_KINDS:[Ljava/lang/String;

    array-length v2, v2

    new-array v2, v2, [Ljava/lang/CharSequence;

    .line 187
    const/4 v3, 0x0

    :goto_14
    sget-object v4, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_KINDS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_7c

    .line 188
    sget-object v4, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_KINDS:[Ljava/lang/String;

    aget-object v4, v4, v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "app."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 189
    if-eqz v4, :cond_60

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_60

    .line 190
    sget-object v5, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_LABELS:[Ljava/lang/String;

    aget-object v5, v5, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_77

    .line 191
    :cond_60
    sget-object v4, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->APP_LABELS:[Ljava/lang/String;

    aget-object v4, v4, v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (Default)"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_77
    aput-object v4, v2, v3

    .line 187
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 193
    :cond_7c
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 194
    const-string v0, "Customize Control Shortcuts"

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;

    invoke-direct {v1, p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;)V

    .line 195
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 201
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 202
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 203
    return-void

    .line 185
    :cond_9b
    :goto_9b
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 42
    const-string v0, "ZestControlCenter"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 47
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 52
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 53
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 54
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_control_center_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 59
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 60
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V

    .line 61
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 65
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 66
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 67
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestControlCenterFragment;->bindAll()V

    .line 68
    return-void
.end method
