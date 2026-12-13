.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->onPreferenceClick(Landroidx/preference/Preference;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 269
    if-ltz p2, :cond_35

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    array-length v0, v0

    if-ge p2, v0, :cond_35

    .line 270
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$p:Landroidx/preference/Preference;

    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$labels:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 271
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v0, v0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mreadPrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;

    move-result-object v0

    .line 273
    :try_start_1e
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v1, v1, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object v2, v2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    aget-object p2, v2, p2

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 274
    iget-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;->this$1:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;

    iget-object p2, p2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {p2, v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mwritePrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Lorg/json/JSONObject;)V
    :try_end_32
    .catchall {:try_start_1e .. :try_end_32} :catchall_33

    goto :goto_34

    .line 275
    :catchall_33
    move-exception p2

    :goto_34
    nop

    .line 277
    :cond_35
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 278
    return-void
.end method
