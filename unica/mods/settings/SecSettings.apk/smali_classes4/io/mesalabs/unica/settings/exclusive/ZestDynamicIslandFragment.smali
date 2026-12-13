.class public Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;
.super Lcom/android/settings/dashboard/DashboardFragment;
.source "ZestDynamicIslandFragment.java"


# static fields
.field private static final KEY_MASTER:Ljava/lang/String; = "unica_dynamic_island"

.field private static final KEY_PREFS:Ljava/lang/String; = "unica_dynamicx_prefs"

.field private static final URI_CHANGED:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$mreadPrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;
    .registers 1

    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mwritePrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Lorg/json/JSONObject;)V
    .registers 2

    invoke-direct {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->writePrefs(Lorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetURI_CHANGED()Landroid/net/Uri;
    .registers 1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 18
    const-string v0, "content://io.dynamicx.zoryx.prefs-sync/changed"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/android/settings/dashboard/DashboardFragment;-><init>()V

    return-void
.end method

.method private bindAll()V
    .registers 16

    .line 70
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindMaster()V

    .line 73
    const-string v0, "show_as_notch"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 74
    const-string v0, "hide_in_landscape"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 75
    const-string v0, "keep_position_in_landscape"

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 76
    const-string v0, "hide_when_idle"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 77
    const-string v0, "bubble_ios_behavior"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 78
    const-string v0, "smart_ios_behavior"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 79
    const-string v0, "iphone_18_behavior"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 80
    const-string v0, "triple_island_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 83
    const/4 v7, 0x0

    const-string v8, " dp"

    const-string v4, "island_x"

    const/16 v5, -0x64

    const/16 v6, 0x64

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 84
    const/4 v13, 0x0

    const-string v14, " dp"

    const-string v10, "island_y"

    const/16 v11, -0x28

    const/16 v12, 0x50

    move-object v9, p0

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 85
    const/16 v13, 0x64

    const-string v14, " dp"

    const-string v10, "island_width"

    const/16 v11, 0x3c

    const/16 v12, 0xdc

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 86
    const/16 v13, 0x20

    const-string v14, " dp"

    const-string v10, "island_height"

    const/16 v11, 0x14

    const/16 v12, 0x3c

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 87
    const/16 v13, 0xa0

    const-string v14, " dp"

    const-string v10, "island_compact_width"

    const/16 v11, 0x64

    const/16 v12, 0x104

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 88
    const/16 v13, 0x24

    const-string v14, " dp"

    const-string v10, "island_compact_height"

    const/16 v11, 0x18

    const/16 v12, 0x40

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 89
    const/16 v13, 0x14

    const-string v14, " dp"

    const-string v10, "island_corner_radius"

    const/16 v11, 0x8

    const/16 v12, 0x28

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 90
    const/16 v13, 0x24

    const-string v14, " dp"

    const-string v10, "island_corner_radius_expanded"

    const/16 v11, 0x10

    const/16 v12, 0x38

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 91
    const/16 v13, 0xc

    const-string v14, " dp"

    const-string v10, "island_expanded_margin"

    const/4 v11, 0x4

    const/16 v12, 0x20

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 94
    const-string v0, "island_stroke_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 95
    const-string v0, "island_stroke_in_idle"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 96
    const-string v0, "island_stroke_in_expanded"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 97
    const-string v0, "island_shadow_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 98
    const-string v0, "island_shadow_in_idle"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 99
    const/16 v13, 0x32

    const-string v14, "%"

    const-string v10, "island_shadow_intensity"

    const/4 v11, 0x0

    const/16 v12, 0x64

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 100
    const/16 v13, 0x10

    const-string v14, " dp"

    const-string v10, "island_shadow_depth"

    const/16 v12, 0x32

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 101
    const/16 v13, 0x14

    const-string v14, " dp"

    const-string v10, "island_shadow_softness"

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 102
    const-string v0, "blur_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 103
    const/16 v13, 0x32

    const-string v14, "%"

    const-string v10, "blur_intensity"

    const/16 v12, 0x64

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 106
    const-string v0, "one_tap"

    const-string v3, "long_press"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "One Tap"

    const-string v6, "Long Press"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v7, "expand_mode"

    invoke-direct {p0, v7, v4, v5, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindChoice(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v0, "bubble_direct_expand"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 110
    const-string v0, "double_tap"

    const-string v4, "tap"

    filled-new-array {v4, v0, v3}, [Ljava/lang/String;

    move-result-object v0

    const-string v3, "Tap"

    const-string v5, "Double Tap"

    filled-new-array {v3, v5, v6}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "open_app_mode"

    invoke-direct {p0, v5, v0, v3, v4}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindChoice(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string v0, "open_app_in_compact"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 114
    const-string v0, "suppress_when_app_open"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 115
    const-string v0, "hide_during_system_panels"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 118
    const-string v0, "plugin_media_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 119
    const-string v0, "plugin_notification_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 120
    const-string v0, "plugin_call_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 121
    const-string v0, "plugin_clock_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 122
    const-string v0, "plugin_battery_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 123
    const-string v0, "plugin_bluetooth_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 124
    const-string v0, "plugin_lock_screen_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 125
    const-string v0, "plugin_flashlight_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 126
    const-string v0, "plugin_hotspot_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 127
    const-string v0, "plugin_dnd_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 128
    const-string v0, "plugin_screen_record_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 129
    const-string v0, "plugin_download_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 130
    const-string v0, "plugin_navigation_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 131
    const-string v0, "plugin_transit_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 132
    const-string v0, "plugin_uber_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 133
    const-string v0, "plugin_sports_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 134
    const-string v0, "plugin_custom_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 137
    const-string v0, "dynamic_glow"

    const-string v3, "classic"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v4, "Classic"

    const-string v5, "Dynamic Glow"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "media_background_style"

    invoke-direct {p0, v5, v0, v4, v3}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindChoice(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v0, "media_gradient_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 141
    const-string v0, "media_glow_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 142
    const-string v0, "media_auto_close_enabled"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 143
    const/16 v13, 0xf

    const-string v14, " s"

    const-string v10, "media_auto_close_sec"

    const/4 v11, 0x5

    const/16 v12, 0x3c

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 144
    const/16 v13, 0xa0

    const-string v14, " dp"

    const-string v10, "media_compact_width"

    const/16 v11, 0x64

    const/16 v12, 0x104

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 147
    const-string v0, "notification_foreground"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 148
    const-string v0, "notification_lock_privacy"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 149
    const-string v0, "notification_collapse_long"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 150
    const-string v0, "notification_dock_auto_expand"

    invoke-direct {p0, v0, v1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 151
    const/4 v13, 0x5

    const-string v14, " s"

    const-string v10, "notification_duration_sec"

    const/4 v11, 0x2

    const/16 v12, 0xf

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 154
    const-string v0, "battery_show_charging"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 155
    const-string v0, "battery_show_ringer_normal"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 156
    const-string v0, "battery_show_ringer_vibrate"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 157
    const-string v0, "battery_show_ringer_silent"

    invoke-direct {p0, v0, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V

    .line 158
    const/4 v13, 0x4

    const-string v14, " s"

    const-string v10, "battery_charging_duration_sec"

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 159
    const/4 v13, 0x3

    const-string v14, " s"

    const-string v10, "battery_ringer_duration_sec"

    const/4 v11, 0x1

    const/16 v12, 0xa

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 162
    const-string v0, "face_id"

    const-string v1, "fingerprint"

    const-string v2, "auto"

    const-string v3, "face_id_compact"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "Face ID"

    const-string v3, "Fingerprint"

    const-string v4, "Auto (Fingerprint / Face ID)"

    const-string v5, "Face ID Compact"

    filled-new-array {v4, v5, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    const-string v3, "lock_auth_mode"

    invoke-direct {p0, v3, v0, v1, v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindChoice(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    const/16 v13, 0x7e

    const-string v14, " dp"

    const-string v10, "lock_screen_compact_width"

    const/16 v11, 0x5a

    const/16 v12, 0xb4

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 166
    const/16 v13, 0x1c

    const-string v14, " dp"

    const-string v10, "lock_fingerprint_size_dp"

    const/16 v11, 0x10

    const/16 v12, 0x30

    invoke-direct/range {v9 .. v14}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindSeek(Ljava/lang/String;IIILjava/lang/String;)V

    .line 167
    return-void
.end method

.method private bindBool(Ljava/lang/String;Z)V
    .registers 6

    .line 196
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 197
    instance-of v1, v0, Landroidx/preference/TwoStatePreference;

    if-nez v1, :cond_9

    return-void

    .line 198
    :cond_9
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v1

    .line 199
    move-object v2, v0

    check-cast v2, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {v2, p2}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 200
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;

    invoke-direct {p2, p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 213
    return-void
.end method

.method private bindChoice(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 245
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v6

    .line 246
    if-nez v6, :cond_7

    return-void

    .line 247
    :cond_7
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v0

    .line 248
    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 249
    nop

    .line 250
    const/4 v1, 0x0

    move v2, v1

    :goto_12
    array-length v3, p2

    if-ge v2, v3, :cond_22

    .line 251
    aget-object v3, p2, v2

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    move v1, v2

    goto :goto_22

    .line 250
    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 253
    :cond_22
    :goto_22
    aget-object v0, p3, v1

    invoke-virtual {v6, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 254
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v3, p4

    invoke-direct/range {v0 .. v6}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Landroidx/preference/Preference;)V

    invoke-virtual {v6, v0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 285
    return-void
.end method

.method private bindMaster()V
    .registers 5

    .line 170
    const-string v0, "unica_dynamic_island"

    invoke-virtual {p0, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 171
    instance-of v2, v1, Landroidx/preference/TwoStatePreference;

    if-nez v2, :cond_b

    return-void

    .line 172
    :cond_b
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 173
    nop

    .line 174
    const/4 v3, 0x1

    if-eqz v2, :cond_23

    .line 176
    :try_start_13
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_21

    if-eqz v0, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v0, 0x0

    move v3, v0

    .line 177
    :goto_20
    goto :goto_23

    :catchall_21
    move-exception v0

    goto :goto_20

    .line 179
    :cond_23
    :goto_23
    move-object v0, v1

    check-cast v0, Landroidx/preference/TwoStatePreference;

    invoke-virtual {v0, v3}, Landroidx/preference/TwoStatePreference;->setChecked(Z)V

    .line 180
    new-instance v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;

    invoke-direct {v0, p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)V

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 193
    return-void
.end method

.method private bindSeek(Ljava/lang/String;IIILjava/lang/String;)V
    .registers 8

    .line 216
    invoke-virtual {p0, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 217
    instance-of v1, v0, Landroidx/preference/SeekBarPreference;

    if-nez v1, :cond_9

    return-void

    .line 218
    :cond_9
    check-cast v0, Landroidx/preference/SeekBarPreference;

    .line 219
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->readPrefs()Lorg/json/JSONObject;

    move-result-object v1

    .line 220
    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    .line 221
    if-ge p4, p2, :cond_16

    move p4, p2

    .line 222
    :cond_16
    if-le p4, p3, :cond_19

    move p4, p3

    .line 223
    :cond_19
    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setMin(I)V

    .line 224
    invoke-virtual {v0, p3}, Landroidx/preference/SeekBarPreference;->setMax(I)V

    .line 225
    const/4 p2, 0x1

    invoke-virtual {v0, p4, p2}, Landroidx/preference/SeekBarPreference;->setValueInternal(IZ)V

    .line 226
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 227
    new-instance p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;

    invoke-direct {p2, p0, v0, p5, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$3;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Landroidx/preference/SeekBarPreference;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroidx/preference/SeekBarPreference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    .line 242
    return-void
.end method

.method private readPrefs()Lorg/json/JSONObject;
    .registers 3

    .line 51
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 52
    if-nez v0, :cond_c

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0

    .line 54
    :cond_c
    :try_start_c
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "unica_dynamicx_prefs"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_25

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_24

    return-object v1

    .line 56
    :catchall_24
    move-exception v0

    :cond_25
    nop

    .line 57
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method private writePrefs(Lorg/json/JSONObject;)V
    .registers 5

    .line 61
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 62
    if-nez v0, :cond_7

    return-void

    .line 64
    :cond_7
    :try_start_7
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_dynamicx_prefs"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 65
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->URI_CHANGED:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_1f

    goto :goto_20

    .line 66
    :catchall_1f
    move-exception p1

    :goto_20
    nop

    .line 67
    return-void
.end method


# virtual methods
.method public getLogTag()Ljava/lang/String;
    .registers 2

    .line 22
    const-string v0, "ZestDynamicIslandFragment"

    return-object v0
.end method

.method public getMetricsCategory()I
    .registers 2

    .line 27
    const/4 v0, 0x0

    return v0
.end method

.method public getPreferenceScreenResId()I
    .registers 5

    .line 32
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 33
    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 34
    :cond_8
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "xml"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "zest_dynamic_island_settings"

    invoke-virtual {v1, v3, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 39
    invoke-super {p0, p1}, Lcom/android/settings/dashboard/DashboardFragment;->onCreate(Landroid/os/Bundle;)V

    .line 40
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    .line 41
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 45
    invoke-super {p0}, Lcom/android/settings/dashboard/DashboardFragment;->onResume()V

    .line 46
    invoke-static {p0}, Lio/mesalabs/unica/settings/exclusive/ZestExclusiveSettingsFragment;->applyAccentToScreen(Landroidx/preference/PreferenceFragmentCompat;)V

    .line 47
    invoke-direct {p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindAll()V

    .line 48
    return-void
.end method
