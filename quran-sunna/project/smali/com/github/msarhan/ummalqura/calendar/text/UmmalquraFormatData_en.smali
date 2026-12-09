.class public Lcom/github/msarhan/ummalqura/calendar/text/UmmalquraFormatData_en;
.super Ljava/util/ListResourceBundle;
.source "UmmalquraFormatData_en.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/util/ListResourceBundle;-><init>()V

    return-void
.end method


# virtual methods
.method protected getContents()[[Ljava/lang/Object;
    .locals 17

    const/4 v0, 0x2

    new-array v1, v0, [[Ljava/lang/Object;

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "MonthNames"

    aput-object v4, v2, v3

    const/16 v4, 0xc

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "Muharram"

    aput-object v6, v5, v3

    const/4 v6, 0x1

    const-string v7, "Safar"

    aput-object v7, v5, v6

    const-string v7, "Rabi\' al-Awwal"

    aput-object v7, v5, v0

    const/4 v7, 0x3

    const-string v8, "Rabi\' al-Thani"

    aput-object v8, v5, v7

    const/4 v8, 0x4

    const-string v9, "Jumada al-Ula"

    aput-object v9, v5, v8

    const/4 v9, 0x5

    const-string v10, "Jumada al-Akhirah"

    aput-object v10, v5, v9

    const/4 v10, 0x6

    const-string v11, "Rajab"

    aput-object v11, v5, v10

    const/4 v11, 0x7

    const-string v12, "Sha\'ban"

    aput-object v12, v5, v11

    const/16 v12, 0x8

    const-string v13, "Ramadhan"

    aput-object v13, v5, v12

    const/16 v13, 0x9

    const-string v14, "Shawwal"

    aput-object v14, v5, v13

    const/16 v14, 0xa

    const-string v15, "Thul-Qi\'dah"

    aput-object v15, v5, v14

    const/16 v15, 0xb

    const-string v16, "Thul-Hijjah"

    aput-object v16, v5, v15

    aput-object v5, v2, v6

    aput-object v2, v1, v3

    new-array v2, v0, [Ljava/lang/Object;

    const-string v5, "MonthAbbreviations"

    aput-object v5, v2, v3

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "Muh"

    aput-object v5, v4, v3

    const-string v3, "Saf"

    aput-object v3, v4, v6

    const-string v3, "Rab-I"

    aput-object v3, v4, v0

    const-string v0, "Rab-II"

    aput-object v0, v4, v7

    const-string v0, "Jum-I"

    aput-object v0, v4, v8

    const-string v0, "Jum-II"

    aput-object v0, v4, v9

    const-string v0, "Raj"

    aput-object v0, v4, v10

    const-string v0, "Sha"

    aput-object v0, v4, v11

    const-string v0, "Ram"

    aput-object v0, v4, v12

    const-string v0, "Shw"

    aput-object v0, v4, v13

    const-string v0, "Thul-Q"

    aput-object v0, v4, v14

    const-string v0, "Thul-H"

    aput-object v0, v4, v15

    aput-object v4, v2, v6

    aput-object v2, v1, v6

    return-object v1
.end method
