.class public Ling/galgaev/quran/common/UtilsQPage;
.super Ljava/lang/Object;
.source "UtilsQPage.java"


# static fields
.field public static final ARRAY:Ljava/lang/String; = "array"

.field public static final AYAH_IN_PAGES_RES_NAME:Ljava/lang/String; = "stranica_cont"

.field public static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field public static final PAGE_RUB:[I


# instance fields
.field private final allResNames:[Ljava/lang/String;

.field firstSurAyaNumInPage:[Ljava/lang/String;

.field res:Landroid/content/res/Resources;

.field private final sursTitleNames:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x25c

    new-array v0, v0, [I

    .line 226
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/common/UtilsQPage;->PAGE_RUB:[I

    return-void

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        0x1
        -0x1
        0x2
        -0x1
        0x3
        -0x1
        0x4
        -0x1
        -0x1
        0x5
        -0x1
        -0x1
        0x6
        -0x1
        0x7
        -0x1
        -0x1
        0x8
        -0x1
        0x9
        -0x1
        -0x1
        0xa
        -0x1
        0xb
        -0x1
        -0x1
        0xc
        -0x1
        0xd
        -0x1
        -0x1
        0xe
        -0x1
        0xf
        -0x1
        -0x1
        0x10
        -0x1
        0x11
        -0x1
        0x12
        -0x1
        -0x1
        0x13
        -0x1
        0x14
        -0x1
        -0x1
        0x15
        -0x1
        0x16
        -0x1
        -0x1
        0x17
        -0x1
        -0x1
        0x18
        -0x1
        0x19
        -0x1
        -0x1
        0x1a
        -0x1
        0x1b
        -0x1
        -0x1
        0x1c
        -0x1
        0x1d
        -0x1
        -0x1
        0x1e
        -0x1
        0x1f
        -0x1
        -0x1
        0x20
        -0x1
        0x21
        -0x1
        -0x1
        0x22
        -0x1
        0x23
        -0x1
        -0x1
        0x24
        -0x1
        0x25
        -0x1
        -0x1
        0x26
        -0x1
        -0x1
        0x27
        -0x1
        0x28
        -0x1
        0x29
        -0x1
        0x2a
        -0x1
        -0x1
        0x2b
        -0x1
        -0x1
        0x2c
        -0x1
        0x2d
        -0x1
        -0x1
        0x2e
        -0x1
        0x2f
        -0x1
        0x30
        -0x1
        -0x1
        0x31
        -0x1
        0x32
        -0x1
        -0x1
        0x33
        -0x1
        -0x1
        0x34
        -0x1
        0x35
        -0x1
        -0x1
        0x36
        -0x1
        -0x1
        0x37
        -0x1
        0x38
        -0x1
        0x39
        -0x1
        0x3a
        -0x1
        0x3b
        -0x1
        -0x1
        0x3c
        -0x1
        -0x1
        0x3d
        -0x1
        0x3e
        -0x1
        0x3f
        -0x1
        -0x1
        -0x1
        0x40
        -0x1
        0x41
        -0x1
        -0x1
        0x42
        -0x1
        -0x1
        0x43
        -0x1
        -0x1
        0x44
        -0x1
        0x45
        -0x1
        0x46
        -0x1
        0x47
        -0x1
        -0x1
        0x48
        -0x1
        0x49
        -0x1
        -0x1
        0x4a
        -0x1
        0x4b
        -0x1
        -0x1
        0x4c
        -0x1
        0x4d
        -0x1
        0x4e
        -0x1
        -0x1
        0x4f
        -0x1
        0x50
        -0x1
        -0x1
        0x51
        -0x1
        0x52
        -0x1
        -0x1
        0x53
        -0x1
        -0x1
        0x54
        -0x1
        0x55
        -0x1
        -0x1
        0x56
        -0x1
        0x57
        -0x1
        -0x1
        0x58
        -0x1
        0x59
        -0x1
        0x5a
        -0x1
        0x5b
        -0x1
        -0x1
        0x5c
        -0x1
        0x5d
        -0x1
        -0x1
        0x5e
        -0x1
        0x5f
        -0x1
        -0x1
        -0x1
        0x60
        -0x1
        0x61
        -0x1
        -0x1
        0x62
        -0x1
        0x63
        -0x1
        -0x1
        0x64
        -0x1
        0x65
        -0x1
        0x66
        -0x1
        -0x1
        0x67
        -0x1
        -0x1
        0x68
        -0x1
        0x69
        -0x1
        -0x1
        0x6a
        -0x1
        -0x1
        0x6b
        -0x1
        0x6c
        -0x1
        -0x1
        0x6d
        -0x1
        0x6e
        -0x1
        -0x1
        0x6f
        -0x1
        0x70
        -0x1
        0x71
        -0x1
        -0x1
        0x72
        -0x1
        0x73
        -0x1
        -0x1
        0x74
        -0x1
        -0x1
        0x75
        -0x1
        0x76
        -0x1
        0x77
        -0x1
        -0x1
        0x78
        -0x1
        0x79
        -0x1
        0x7a
        -0x1
        -0x1
        0x7b
        -0x1
        -0x1
        0x7c
        -0x1
        -0x1
        0x7d
        -0x1
        0x7e
        -0x1
        0x7f
        -0x1
        -0x1
        0x80
        -0x1
        0x81
        -0x1
        0x82
        -0x1
        -0x1
        0x83
        -0x1
        -0x1
        0x84
        -0x1
        0x85
        -0x1
        0x86
        -0x1
        -0x1
        0x87
        -0x1
        -0x1
        0x88
        -0x1
        0x89
        -0x1
        -0x1
        0x8a
        -0x1
        -0x1
        0x8b
        -0x1
        0x8c
        -0x1
        0x8d
        -0x1
        0x8e
        -0x1
        -0x1
        0x8f
        -0x1
        -0x1
        0x90
        -0x1
        0x91
        -0x1
        -0x1
        0x92
        -0x1
        0x93
        -0x1
        0x94
        -0x1
        -0x1
        0x95
        -0x1
        -0x1
        0x96
        -0x1
        0x97
        -0x1
        -0x1
        0x98
        -0x1
        0x99
        -0x1
        0x9a
        -0x1
        -0x1
        0x9b
        -0x1
        -0x1
        0x9c
        -0x1
        0x9d
        -0x1
        0x9e
        -0x1
        -0x1
        0x9f
        -0x1
        -0x1
        0xa0
        -0x1
        0xa1
        -0x1
        -0x1
        0xa2
        -0x1
        -0x1
        0xa3
        -0x1
        -0x1
        0xa4
        -0x1
        0xa5
        -0x1
        -0x1
        0xa6
        -0x1
        0xa7
        -0x1
        0xa8
        -0x1
        -0x1
        0xa9
        0xaa
        -0x1
        -0x1
        0xab
        -0x1
        0xac
        -0x1
        0xad
        -0x1
        -0x1
        0xae
        -0x1
        -0x1
        0xaf
        -0x1
        -0x1
        0xb0
        -0x1
        0xb1
        -0x1
        0xb2
        -0x1
        -0x1
        0xb3
        -0x1
        0xb4
        -0x1
        -0x1
        0xb5
        -0x1
        0xb6
        -0x1
        -0x1
        0xb7
        -0x1
        -0x1
        0xb8
        -0x1
        0xb9
        -0x1
        -0x1
        0xba
        -0x1
        0xbb
        -0x1
        -0x1
        0xbc
        -0x1
        0xbd
        -0x1
        -0x1
        0xbe
        -0x1
        0xbf
        -0x1
        -0x1
        0xc0
        -0x1
        0xc1
        -0x1
        0xc2
        -0x1
        0xc3
        -0x1
        -0x1
        0xc4
        -0x1
        0xc5
        -0x1
        -0x1
        0xc6
        -0x1
        -0x1
        0xc7
        -0x1
        -0x1
        0xc8
        -0x1
        -0x1
        0xc9
        -0x1
        0xca
        -0x1
        -0x1
        0xcb
        -0x1
        -0x1
        0xcc
        -0x1
        0xcd
        -0x1
        0xce
        -0x1
        0xcf
        -0x1
        -0x1
        0xd0
        -0x1
        0xd1
        -0x1
        0xd2
        -0x1
        -0x1
        0xd3
        -0x1
        0xd4
        -0x1
        -0x1
        0xd5
        -0x1
        0xd6
        -0x1
        -0x1
        0xd7
        -0x1
        -0x1
        0xd8
        -0x1
        0xd9
        -0x1
        -0x1
        0xda
        -0x1
        -0x1
        0xdb
        -0x1
        -0x1
        0xdc
        0xdd
        -0x1
        -0x1
        -0x1
        0xde
        -0x1
        0xdf
        -0x1
        0xe0
        -0x1
        0xe1
        -0x1
        0xe2
        -0x1
        -0x1
        0xe3
        -0x1
        -0x1
        0xe4
        -0x1
        -0x1
        0xe5
        -0x1
        0xe6
        -0x1
        0xe7
        -0x1
        -0x1
        0xe8
        -0x1
        -0x1
        0xe9
        -0x1
        0xea
        -0x1
        0xeb
        -0x1
        0xec
        -0x1
        -0x1
        0xed
        -0x1
        0xee
        -0x1
        -0x1
        0xef
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    .line 23
    iget-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    const v0, 0x7f033f1c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->allResNames:[Ljava/lang/String;

    .line 24
    iget-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    const v0, 0x7f033368

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->sursTitleNames:[Ljava/lang/String;

    .line 25
    iget-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    const v0, 0x7f033a1c

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/UtilsQPage;->firstSurAyaNumInPage:[Ljava/lang/String;

    return-void
.end method

.method private makeResFromLogs_programm()V
    .locals 16

    move-object/from16 v0, p0

    .line 137
    iget-object v1, v0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    const v2, 0x7f0335e6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x25c

    if-ge v3, v4, :cond_5

    .line 141
    iget-object v4, v0, Ling/galgaev/quran/common/UtilsQPage;->firstSurAyaNumInPage:[Ljava/lang/String;

    aget-object v5, v4, v3

    const/16 v6, 0x25b

    if-eq v3, v6, :cond_0

    add-int/lit8 v6, v3, 0x1

    .line 146
    aget-object v4, v4, v6

    goto :goto_1

    :cond_0
    const-string v4, "115,1"

    .line 152
    :goto_1
    invoke-static {v5}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object v5

    .line 153
    invoke-static {v4}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object v4

    .line 155
    aget v6, v5, v2

    const/4 v7, 0x1

    .line 156
    aget v8, v5, v7

    add-int/lit8 v9, v6, -0x1

    .line 158
    aget v9, v1, v9

    .line 160
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 163
    aget v11, v4, v2

    const-string v12, "</item>"

    const-string v13, ","

    const-string v14, "<item>"

    if-ne v6, v11, :cond_1

    .line 164
    :goto_2
    aget v5, v4, v7

    if-ge v8, v5, :cond_4

    .line 165
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 173
    :cond_1
    aget v11, v4, v2

    sub-int/2addr v11, v6

    add-int/lit8 v15, v11, 0x1

    .line 183
    new-array v15, v15, [I

    .line 192
    aget v5, v5, v7

    sub-int/2addr v9, v5

    add-int/2addr v9, v7

    aput v9, v15, v2

    const/4 v5, 0x1

    :goto_3
    if-ge v5, v11, :cond_2

    add-int/lit8 v9, v5, -0x1

    add-int/2addr v9, v6

    .line 198
    aget v9, v1, v9

    aput v9, v15, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 203
    :cond_2
    aget v4, v4, v7

    sub-int/2addr v4, v7

    aput v4, v15, v11

    const/4 v4, 0x0

    .line 207
    :goto_4
    array-length v5, v15

    if-ge v4, v5, :cond_4

    .line 209
    aget v5, v15, v4

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v5, :cond_3

    .line 213
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int v2, v6, v4

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int v2, v8, v9

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    const/4 v2, 0x0

    goto :goto_5

    :cond_3
    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x0

    const/4 v8, 0x1

    goto :goto_4

    .line 219
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<string-array name=\"stranica_cont"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\">  <item><![CDATA[]]></item>\t "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "</string-array>"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "myLogs"

    .line 219
    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method public static splitSuraAya(Ljava/lang/String;)[I
    .locals 3

    const-string v0, ","

    .line 45
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 46
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 47
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 48
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static string_SurAya_toArrInt(Ljava/lang/String;)[I
    .locals 4

    const-string v0, ","

    .line 55
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 57
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v0, v3

    .line 59
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x2

    new-array v0, v0, [I

    aput v2, v0, v1

    aput p0, v0, v3

    return-object v0
.end method


# virtual methods
.method public getPageNumBySuraAya(II)I
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    const/16 v2, 0x25c

    if-ge v1, v2, :cond_5

    .line 108
    iget-object v3, p0, Ling/galgaev/quran/common/UtilsQPage;->firstSurAyaNumInPage:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v3}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object v3

    const/16 v4, 0x6f

    if-le p1, v4, :cond_0

    return v2

    :cond_0
    const/4 v2, 0x0

    .line 113
    aget v4, v3, v2

    if-le p1, v4, :cond_1

    goto :goto_2

    .line 116
    :cond_1
    aget v4, v3, v2

    if-ne p1, v4, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    aget v3, v3, v0

    sub-int/2addr v3, v0

    if-le p2, v3, :cond_3

    const/4 v2, 0x1

    :cond_3
    and-int/2addr v2, v4

    if-eqz v2, :cond_4

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return v1

    :cond_5
    return v0
.end method

.method public getStartEndAyaOnePage(I)Ljava/lang/String;
    .locals 7

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stranica_cont"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 74
    array-length v0, p1

    const/4 v1, 0x1

    .line 76
    aget-object v2, p1, v1

    sub-int/2addr v0, v1

    .line 77
    aget-object p1, p1, v0

    .line 79
    invoke-static {v2}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object v0

    .line 80
    invoke-static {p1}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object p1

    .line 83
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    .line 85
    aget v4, v0, v3

    aget v5, p1, v3

    const-string v6, "-"

    if-ne v4, v5, :cond_0

    .line 86
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/common/UtilsQPage;->sursTitleNames:[Ljava/lang/String;

    aget v3, v0, v3

    sub-int/2addr v3, v1

    aget-object v3, v5, v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v0, v1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget p1, p1, v1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 89
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/common/UtilsQPage;->sursTitleNames:[Ljava/lang/String;

    aget v0, v0, v3

    sub-int/2addr v0, v1

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->sursTitleNames:[Ljava/lang/String;

    aget p1, p1, v3

    sub-int/2addr p1, v1

    aget-object p1, v0, p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    :goto_0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStartSuraAyaOnPage(I)[I
    .locals 3

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stranica_cont"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/UtilsQPage;->reverseNumPager(I)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 98
    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    .line 100
    aget-object p1, p1, v0

    .line 102
    invoke-static {p1}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object p1

    return-object p1
.end method

.method public getSuraNumFromNumPage(I)[I
    .locals 3

    .line 33
    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stranica_cont"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 34
    iget-object v0, p0, Ling/galgaev/quran/common/UtilsQPage;->res:Landroid/content/res/Resources;

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 36
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    .line 38
    invoke-static {p1}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object p1

    return-object p1
.end method

.method public reverseNumPager(I)I
    .locals 0

    add-int/lit16 p1, p1, -0x25c

    mul-int/lit8 p1, p1, -0x1

    return p1
.end method
