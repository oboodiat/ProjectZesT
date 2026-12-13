.class Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;
.super Ljava/lang/Object;
.source "GoogleAutoPif.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->fetchLatest()Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$apiKey:Ljava/lang/String;

.field final synthetic val$dev:[Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;->val$dev:[Ljava/lang/String;

    iput-object p2, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;->val$apiKey:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;
    .registers 5

    .line 216
    :try_start_0
    iget-object v0, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;->val$dev:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;->val$apiKey:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://content-flashstation-pa.googleapis.com/v1/builds?product="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "&key="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 218
    const-string v1, "https://flash.android.com"

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->-$$Nest$smdownload(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 219
    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;->val$dev:[Ljava/lang/String;

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->-$$Nest$smlatestCanaryForDevice(Ljava/lang/String;[Ljava/lang/String;)Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;

    move-result-object v0
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_30} :catch_31

    return-object v0

    .line 220
    :catch_31
    move-exception v0

    .line 221
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 212
    invoke-virtual {p0}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;->call()Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;

    move-result-object v0

    return-object v0
.end method
