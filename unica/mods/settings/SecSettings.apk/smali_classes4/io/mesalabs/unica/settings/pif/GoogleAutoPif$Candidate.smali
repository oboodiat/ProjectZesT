.class final Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;
.super Ljava/lang/Object;
.source "GoogleAutoPif.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/mesalabs/unica/settings/pif/GoogleAutoPif;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation


# instance fields
.field final build:Lorg/json/JSONObject;

.field final buildId:J

.field final device:[Ljava/lang/String;

.field final previewId:Ljava/lang/String;

.field final rcName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;[Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .registers 7

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->build:Lorg/json/JSONObject;

    .line 63
    iput-object p2, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->device:[Ljava/lang/String;

    .line 64
    iput-object p3, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->previewId:Ljava/lang/String;

    .line 65
    iput-wide p4, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->buildId:J

    .line 66
    iput-object p6, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->rcName:Ljava/lang/String;

    .line 67
    return-void
.end method


# virtual methods
.method isNewerThan(Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;)Z
    .registers 9

    .line 70
    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    .line 71
    :cond_4
    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->previewId:Ljava/lang/String;

    iget-object v2, p1, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->previewId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    .line 72
    const/4 v2, 0x0

    if-eqz v1, :cond_14

    if-lez v1, :cond_12

    goto :goto_13

    :cond_12
    move v0, v2

    :goto_13
    return v0

    .line 73
    :cond_14
    iget-wide v3, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->buildId:J

    iget-wide v5, p1, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->buildId:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_27

    iget-wide v3, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->buildId:J

    iget-wide v5, p1, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->buildId:J

    cmp-long p1, v3, v5

    if-lez p1, :cond_25

    goto :goto_26

    :cond_25
    move v0, v2

    :goto_26
    return v0

    .line 74
    :cond_27
    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->rcName:Ljava/lang/String;

    iget-object p1, p1, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->rcName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_32

    goto :goto_33

    :cond_32
    move v0, v2

    :goto_33
    return v0
.end method
