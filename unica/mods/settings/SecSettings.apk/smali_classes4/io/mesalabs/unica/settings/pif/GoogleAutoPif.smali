.class public final Lio/mesalabs/unica/settings/pif/GoogleAutoPif;
.super Ljava/lang/Object;
.source "GoogleAutoPif.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;
    }
.end annotation


# static fields
.field private static final API_KEY_PATTERN:Ljava/util/regex/Pattern;

.field private static final BUILD_DATE_PATTERN:Ljava/util/regex/Pattern;

.field private static final CONFIG_PATTERN:Ljava/util/regex/Pattern;

.field private static final DATE_PATTERN:Ljava/util/regex/Pattern;

.field private static final DEVICES:[[Ljava/lang/String;

.field private static final ROW_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static bridge synthetic -$$Nest$smdownload(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smlatestCanaryForDevice(Ljava/lang/String;[Ljava/lang/String;)Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;
    .registers 2

    invoke-static {p0, p1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->latestCanaryForDevice(Ljava/lang/String;[Ljava/lang/String;)Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 22

    .line 22
    nop

    .line 23
    const-string v0, "data-client-config=[\"\']([^\"\']*)[\"\']"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->CONFIG_PATTERN:Ljava/util/regex/Pattern;

    .line 24
    nop

    .line 25
    const-string v0, "AIza[\\w-]{20,}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->API_KEY_PATTERN:Ljava/util/regex/Pattern;

    .line 26
    nop

    .line 27
    const-string v0, "<tr\\b[^>]*>(.*?)</tr>"

    const/16 v1, 0x22

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->ROW_PATTERN:Ljava/util/regex/Pattern;

    .line 28
    nop

    .line 29
    const-string v0, "<td\\b[^>]*>\\s*([0-9]{4}-[0-9]{2}-[0-9]{2})\\s*</td>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->DATE_PATTERN:Ljava/util/regex/Pattern;

    .line 30
    nop

    .line 31
    const-string v0, "\\.(\\d{6})\\."

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->BUILD_DATE_PATTERN:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "rango_beta"

    const-string v1, "rango"

    const-string v2, "Pixel 10 Pro Fold"

    const-string v3, "36"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "mustang"

    const-string v1, "Pixel 10 Pro XL"

    const-string v2, "mustang_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "blazer"

    const-string v1, "Pixel 10 Pro"

    const-string v2, "blazer_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "frankel"

    const-string v1, "Pixel 10"

    const-string v2, "frankel_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "Pixel 9a"

    const-string v1, "35"

    const-string v2, "tegu_beta"

    const-string v3, "tegu"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "comet_beta"

    const-string v1, "comet"

    const-string v2, "Pixel 9 Pro Fold"

    const-string v3, "34"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "komodo"

    const-string v1, "Pixel 9 Pro XL"

    const-string v2, "komodo_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "caiman"

    const-string v1, "Pixel 9 Pro"

    const-string v2, "caiman_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "tokay"

    const-string v1, "Pixel 9"

    const-string v2, "tokay_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "akita"

    const-string v1, "Pixel 8a"

    const-string v2, "akita_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "husky"

    const-string v1, "Pixel 8 Pro"

    const-string v2, "husky_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "shiba"

    const-string v1, "Pixel 8"

    const-string v2, "shiba_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "felix_beta"

    const-string v1, "felix"

    const-string v2, "Pixel Fold"

    const-string v3, "33"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "tangorpro"

    const-string v1, "Pixel Tablet"

    const-string v2, "tangorpro_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "lynx"

    const-string v1, "Pixel 7a"

    const-string v2, "lynx_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "cheetah"

    const-string v1, "Pixel 7 Pro"

    const-string v2, "cheetah_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "panther"

    const-string v1, "Pixel 7"

    const-string v2, "panther_beta"

    filled-new-array {v2, v0, v1, v3}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "Pixel 6a"

    const-string v1, "32"

    const-string v2, "bluejay_beta"

    const-string v3, "bluejay"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v21

    filled-new-array/range {v4 .. v21}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->DEVICES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildProfile(Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;)Lorg/json/JSONObject;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 156
    iget-object v0, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->build:Lorg/json/JSONObject;

    .line 157
    iget-object v1, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->device:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 158
    iget-object v2, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->device:[Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    .line 159
    iget-object v4, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->device:[Ljava/lang/String;

    const/4 v5, 0x2

    aget-object v4, v4, v5

    .line 160
    iget-object p0, p0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->device:[Ljava/lang/String;

    const/4 v5, 0x3

    aget-object p0, p0, v5

    .line 162
    const-string v5, "releaseCandidateName"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 163
    const-string v6, "buildId"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 164
    const-string v7, "previewMetadata"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "id"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 165
    const/4 v7, 0x7

    const/16 v8, 0xb

    invoke-virtual {v0, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0xd

    invoke-virtual {v0, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {v0}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->findSecurityPatch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    const-string v7, ""

    invoke-virtual {v0, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 169
    sget-object v8, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->BUILD_DATE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 170
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_86

    .line 171
    invoke-virtual {v8, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "20"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-virtual {v3, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_86

    .line 173
    move-object v7, v3

    .line 177
    :cond_86
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "google/"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "/"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, ":CANARY/"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, ":user/release-keys"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 178
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 179
    const-string v9, "FINGERPRINT"

    invoke-virtual {v8, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 180
    const-string v3, "VERSION"

    invoke-virtual {v8, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 181
    const-string v3, "PRODUCT"

    invoke-virtual {v8, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    const-string v1, "DEVICE"

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    const-string v1, "MANUFACTURER"

    const-string v2, "Google"

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    const-string v1, "BRAND"

    const-string v2, "google"

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    const-string v1, "MODEL"

    invoke-virtual {v8, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    const-string v1, "RELEASE"

    const-string v2, "CANARY"

    invoke-virtual {v8, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 187
    const-string v1, "INCREMENTAL"

    invoke-virtual {v8, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 188
    const-string v1, "ID"

    invoke-virtual {v8, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    const-string v1, "SECURITY_PATCH"

    invoke-virtual {v8, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    const-string v0, "DEVICE_INITIAL_SDK_INT"

    invoke-virtual {v8, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 191
    return-object v8
.end method

.method private static download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 82
    const/16 v0, 0x2710

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 83
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 84
    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    if-eqz p1, :cond_21

    .line 86
    const-string v0, "Referer"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    :cond_21
    :try_start_21
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_59

    .line 89
    :try_start_25
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 90
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 92
    :goto_2e
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3a

    .line 93
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2e

    .line 95
    :cond_3a
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_44
    .catchall {:try_start_25 .. :try_end_44} :catchall_4d

    .line 96
    if-eqz p1, :cond_49

    :try_start_46
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_59

    .line 97
    :cond_49
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 95
    return-object v0

    .line 88
    :catchall_4d
    move-exception v0

    if-eqz p1, :cond_58

    :try_start_50
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_58

    :catchall_54
    move-exception p1

    :try_start_55
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_58
    :goto_58
    throw v0
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_59

    .line 97
    :catchall_59
    move-exception p1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 98
    throw p1
.end method

.method public static fetchLatest()Lorg/json/JSONObject;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 196
    const-string v0, "https://flash.android.com"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 197
    sget-object v2, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->CONFIG_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_96

    .line 201
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "&quot;"

    const-string v3, "\""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 202
    sget-object v2, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->API_KEY_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_8e

    .line 206
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    .line 208
    const/4 v2, 0x6

    invoke-static {v2}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    .line 209
    new-instance v3, Ljava/util/ArrayList;

    sget-object v4, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->DEVICES:[[Ljava/lang/String;

    array-length v4, v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 211
    :try_start_3d
    sget-object v4, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->DEVICES:[[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_41
    if-ge v6, v5, :cond_54

    aget-object v7, v4, v6

    .line 212
    new-instance v8, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;

    invoke-direct {v8, v7, v0}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$1;-><init>([Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    add-int/lit8 v6, v6, 0x1

    goto :goto_41

    .line 226
    :cond_54
    nop

    .line 227
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_59
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Future;
    :try_end_65
    .catchall {:try_start_3d .. :try_end_65} :catchall_89

    .line 229
    :try_start_65
    invoke-interface {v3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;

    .line 230
    if-eqz v3, :cond_74

    invoke-virtual {v3, v1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->isNewerThan(Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;)Z

    move-result v4
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_71} :catch_75
    .catchall {:try_start_65 .. :try_end_71} :catchall_89

    if-eqz v4, :cond_74

    .line 231
    move-object v1, v3

    .line 234
    :cond_74
    goto :goto_76

    .line 233
    :catch_75
    move-exception v3

    .line 235
    :goto_76
    goto :goto_59

    .line 236
    :cond_77
    if-eqz v1, :cond_81

    .line 239
    :try_start_79
    invoke-static {v1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->buildProfile(Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_7d
    .catchall {:try_start_79 .. :try_end_7d} :catchall_89

    .line 241
    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 239
    return-object v0

    .line 237
    :cond_81
    :try_start_81
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No Google Canary build available"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_89
    .catchall {:try_start_81 .. :try_end_89} :catchall_89

    .line 241
    :catchall_89
    move-exception v0

    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 242
    throw v0

    .line 204
    :cond_8e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Google Flash Tool API key unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 199
    :cond_96
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Google Flash Tool config unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static findSecurityPatch(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 103
    :try_start_0
    const-string v0, "https://source.android.com/docs/security/bulletin/pixel?hl=en"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->download(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 104
    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/pixel/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 105
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 106
    sget-object v4, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->ROW_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 107
    :goto_43
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_70

    .line 108
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    .line 109
    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6f

    .line 110
    sget-object v0, Lio/mesalabs/unica/settings/pif/GoogleAutoPif;->DATE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 111
    nop

    .line 112
    :goto_5b
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_66

    .line 113
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b

    .line 115
    :cond_66
    if-eqz v1, :cond_70

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6c} :catch_71

    if-eqz v0, :cond_70

    .line 116
    return-object v1

    .line 120
    :cond_6f
    goto :goto_43

    .line 122
    :cond_70
    goto :goto_72

    .line 121
    :catch_71
    move-exception v0

    .line 123
    :goto_72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "-05"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static latestCanaryForDevice(Ljava/lang/String;[Ljava/lang/String;)Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;
    .registers 16

    .line 128
    const-string v1, ""

    const/4 v2, 0x0

    :try_start_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "flashstationBuild"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 129
    nop

    .line 130
    const/4 v3, 0x0

    aget-object v4, p1, v3

    .line 131
    move-object v6, v2

    move v5, v3

    :goto_14
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v5, v0, :cond_6d

    .line 132
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 133
    const-string v0, "product"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    move-object v9, p1

    goto :goto_69

    .line 134
    :cond_2c
    const-string v0, "previewMetadata"

    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 135
    if-eqz v0, :cond_68

    const-string v7, "canary"

    invoke-virtual {v0, v7, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_3e

    move-object v9, p1

    goto :goto_69

    .line 136
    :cond_3e
    const-string v7, "id"

    invoke-virtual {v0, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 137
    const-string v0, "releaseCandidateName"

    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_4a} :catch_6e

    .line 140
    :try_start_4a
    const-string v0, "buildId"

    const-string v7, "0"

    invoke-virtual {v8, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11
    :try_end_56
    .catch Ljava/lang/NumberFormatException; {:try_start_4a .. :try_end_56} :catch_65
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_56} :catch_6e

    .line 143
    nop

    .line 144
    :try_start_57
    new-instance v7, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;

    move-object v9, p1

    invoke-direct/range {v7 .. v13}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 145
    invoke-virtual {v7, v6}, Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;->isNewerThan(Lio/mesalabs/unica/settings/pif/GoogleAutoPif$Candidate;)Z

    move-result p1
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_61} :catch_6e

    if-eqz p1, :cond_69

    .line 146
    move-object v6, v7

    goto :goto_69

    .line 141
    :catch_65
    move-exception v0

    move-object v9, p1

    .line 142
    goto :goto_69

    .line 135
    :cond_68
    move-object v9, p1

    .line 131
    :cond_69
    :goto_69
    add-int/lit8 v5, v5, 0x1

    move-object p1, v9

    goto :goto_14

    .line 149
    :cond_6d
    return-object v6

    .line 150
    :catch_6e
    move-exception v0

    .line 151
    return-object v2
.end method
