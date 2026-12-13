.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindMaster()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 180
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 6

    .line 183
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-virtual {p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 184
    const/4 v0, 0x1

    if-eqz p1, :cond_30

    instance-of v1, p2, Ljava/lang/Boolean;

    if-eqz v1, :cond_30

    .line 186
    :try_start_d
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "unica_dynamic_island"

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1d

    move p2, v0

    goto :goto_1e

    :cond_1d
    const/4 p2, 0x0

    :goto_1e
    invoke-static {v1, v2, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 187
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$sfgetURI_CHANGED()Landroid/net/Uri;

    move-result-object p2

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_2d
    .catchall {:try_start_d .. :try_end_2d} :catchall_2e

    goto :goto_2f

    .line 188
    :catchall_2e
    move-exception p1

    :goto_2f
    nop

    .line 190
    :cond_30
    return v0
.end method
