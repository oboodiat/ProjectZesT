.class Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$1;
.super Ljava/lang/Object;
.source "BootAnimManagerFragment.java"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->bindAll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;


# direct methods
.method constructor <init>(Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 65
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 66
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 67
    const-string v0, "application/zip"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 69
    const/16 v0, 0x1339

    :try_start_13
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;

    invoke-virtual {v1, p1, v0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_19

    .line 76
    goto :goto_2e

    .line 70
    :catchall_19
    move-exception p1

    .line 71
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 72
    const-string v1, "*/*"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 74
    :try_start_26
    iget-object v1, p0, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$1;->this$0:Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;

    invoke-virtual {v1, p1, v0}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2b
    .catchall {:try_start_26 .. :try_end_2b} :catchall_2c

    goto :goto_2d

    .line 75
    :catchall_2c
    move-exception p1

    :goto_2d
    nop

    .line 77
    :goto_2e
    const/4 p1, 0x1

    return p1
.end method
