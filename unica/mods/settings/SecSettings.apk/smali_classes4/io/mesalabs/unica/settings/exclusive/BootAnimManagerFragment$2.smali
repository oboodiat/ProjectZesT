.class Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$2;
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

    .line 83
    iput-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 2

    .line 86
    iget-object p1, p0, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment$2;->this$0:Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;

    invoke-static {p1}, Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;->-$$Nest$mresetBootAnim(Lio/mesalabs/unica/settings/exclusive/BootAnimManagerFragment;)V

    .line 87
    const/4 p1, 0x1

    return p1
.end method
