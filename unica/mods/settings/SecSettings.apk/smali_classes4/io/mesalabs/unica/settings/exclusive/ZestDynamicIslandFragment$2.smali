.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindBool(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 4

    .line 203
    instance-of p1, p2, Ljava/lang/Boolean;

    if-eqz p1, :cond_19

    .line 204
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mreadPrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;

    move-result-object p1

    .line 206
    :try_start_a
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;->val$key:Ljava/lang/String;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 207
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {p2, p1}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mwritePrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Lorg/json/JSONObject;)V
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_17

    goto :goto_18

    .line 208
    :catchall_17
    move-exception p1

    :goto_18
    nop

    .line 210
    :cond_19
    const/4 p1, 0x1

    return p1
.end method
