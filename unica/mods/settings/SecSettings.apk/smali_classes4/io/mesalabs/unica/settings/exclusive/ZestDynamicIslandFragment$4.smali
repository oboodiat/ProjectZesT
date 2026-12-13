.class Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;
.super Ljava/lang/Object;
.source "ZestDynamicIslandFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->bindChoice(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

.field final synthetic val$defVal:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$labels:[Ljava/lang/String;

.field final synthetic val$p:Landroidx/preference/Preference;

.field final synthetic val$values:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Landroidx/preference/Preference;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    iput-object p2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$defVal:Ljava/lang/String;

    iput-object p4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    iput-object p5, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$labels:[Ljava/lang/String;

    iput-object p6, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$p:Landroidx/preference/Preference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 7

    .line 257
    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-virtual {v0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 258
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 259
    :cond_a
    iget-object v2, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->this$0:Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;

    invoke-static {v2}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;->-$$Nest$mreadPrefs(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$key:Ljava/lang/String;

    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$defVal:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 260
    nop

    .line 261
    move v3, v1

    :goto_1a
    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_2e

    .line 262
    iget-object v4, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$values:[Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    move v1, v3

    goto :goto_2e

    .line 261
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 264
    :cond_2e
    :goto_2e
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 265
    invoke-virtual {p1}, Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;->val$labels:[Ljava/lang/String;

    new-instance v2, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;

    invoke-direct {v2, p0}, Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4$1;-><init>(Lio/mesalabs/unica/settings/exclusive/ZestDynamicIslandFragment$4;)V

    .line 266
    invoke-virtual {p1, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 280
    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 281
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 282
    const/4 p1, 0x1

    return p1
.end method
