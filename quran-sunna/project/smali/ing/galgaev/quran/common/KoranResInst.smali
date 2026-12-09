.class public Ling/galgaev/quran/common/KoranResInst;
.super Ljava/lang/Object;
.source "KoranResInst.java"


# static fields
.field public static final ARR:Ljava/lang/String; = "array"

.field public static final PACK:Ljava/lang/String; = "ing.galgaev.quran"

.field private static instance:Ling/galgaev/quran/common/KoranResInst;


# instance fields
.field public cacheAllMushafMAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public cacheOneSuraMAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ctx:Landroid/content/Context;

.field dbTexts:Ling/galgaev/quran/database/DB_Local_Text;

.field private indexAYA:I

.field private indexSURA:I

.field private kol_aya_v_surah:[I

.field private kol_aya_v_surah_mushaf6:[I

.field private last_Sura_Index:I

.field private numberSURA:I

.field perevodADR:[I

.field private res:Landroid/content/res/Resources;

.field private sur_names_arab:[Ljava/lang/String;

.field private sur_names_rus:[Ljava/lang/String;

.field private sur_names_transcript:[Ljava/lang/String;

.field suraSimpleADR:[I

.field suraUthman:[I

.field suraUthman_meQuran:[I

.field tahrir:Ling/galgaev/quran/common/TahrirGlobal;

.field private text_array_Arabic:[Ljava/lang/String;

.field private text_array_Perevod:[Ljava/lang/String;

.field private text_array_Tafsir:[Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 24
    iput v0, p0, Ling/galgaev/quran/common/KoranResInst;->last_Sura_Index:I

    const/16 v0, 0x72

    new-array v1, v0, [I

    .line 359
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->perevodADR:[I

    new-array v1, v0, [I

    .line 400
    fill-array-data v1, :array_1

    iput-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->suraSimpleADR:[I

    new-array v1, v0, [I

    .line 439
    fill-array-data v1, :array_2

    iput-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->suraUthman:[I

    new-array v0, v0, [I

    .line 478
    fill-array-data v0, :array_3

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->suraUthman_meQuran:[I

    .line 44
    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    .line 45
    iget-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->res:Landroid/content/res/Resources;

    .line 46
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResInst;->suraNames()V

    .line 48
    new-instance p1, Ling/galgaev/quran/common/TahrirGlobal;

    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Ling/galgaev/quran/common/TahrirGlobal;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->tahrir:Ling/galgaev/quran/common/TahrirGlobal;

    .line 49
    new-instance p1, Ling/galgaev/quran/database/DB_Local_Text;

    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0}, Ling/galgaev/quran/database/DB_Local_Text;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->dbTexts:Ling/galgaev/quran/database/DB_Local_Text;

    .line 51
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->cacheAllMushafMAP:Ljava/util/Map;

    .line 52
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->cacheOneSuraMAP:Ljava/util/Map;

    return-void

    :array_0
    .array-data 4
        0x7f033a98
        0x7f033ab2
        0x7f033abd
        0x7f033ac8
        0x7f033ad3
        0x7f033ade
        0x7f033ae9
        0x7f033af4
        0x7f033aff
        0x7f033a99
        0x7f033aa4
        0x7f033aaa
        0x7f033aab
        0x7f033aac
        0x7f033aad
        0x7f033aae
        0x7f033aaf
        0x7f033ab0
        0x7f033ab1
        0x7f033ab3
        0x7f033ab4
        0x7f033ab5
        0x7f033ab6
        0x7f033ab7
        0x7f033ab8
        0x7f033ab9
        0x7f033aba
        0x7f033abb
        0x7f033abc
        0x7f033abe
        0x7f033abf
        0x7f033ac0
        0x7f033ac1
        0x7f033ac2
        0x7f033ac3
        0x7f033ac4
        0x7f033ac5
        0x7f033ac6
        0x7f033ac7
        0x7f033ac9
        0x7f033aca
        0x7f033acb
        0x7f033acc
        0x7f033acd
        0x7f033ace
        0x7f033acf
        0x7f033ad0
        0x7f033ad1
        0x7f033ad2
        0x7f033ad4
        0x7f033ad5
        0x7f033ad6
        0x7f033ad7
        0x7f033ad8
        0x7f033ad9
        0x7f033ada
        0x7f033adb
        0x7f033adc
        0x7f033add
        0x7f033adf
        0x7f033ae0
        0x7f033ae1
        0x7f033ae2
        0x7f033ae3
        0x7f033ae4
        0x7f033ae5
        0x7f033ae6
        0x7f033ae7
        0x7f033ae8
        0x7f033aea
        0x7f033aeb
        0x7f033aec
        0x7f033aed
        0x7f033aee
        0x7f033aef
        0x7f033af0
        0x7f033af1
        0x7f033af2
        0x7f033af3
        0x7f033af5
        0x7f033af6
        0x7f033af7
        0x7f033af8
        0x7f033af9
        0x7f033afa
        0x7f033afb
        0x7f033afc
        0x7f033afd
        0x7f033afe
        0x7f033b00
        0x7f033b01
        0x7f033b02
        0x7f033b03
        0x7f033b04
        0x7f033b05
        0x7f033b06
        0x7f033b07
        0x7f033b08
        0x7f033b09
        0x7f033a9a
        0x7f033a9b
        0x7f033a9c
        0x7f033a9d
        0x7f033a9e
        0x7f033a9f
        0x7f033aa0
        0x7f033aa1
        0x7f033aa2
        0x7f033aa3
        0x7f033aa5
        0x7f033aa6
        0x7f033aa7
        0x7f033aa8
        0x7f033aa9
    .end array-data

    :array_1
    .array-data 4
        0x7f03312d
        0x7f033147
        0x7f033152
        0x7f03315d
        0x7f033168
        0x7f033173
        0x7f03317e
        0x7f033189
        0x7f033194
        0x7f03312e
        0x7f033139
        0x7f03313f
        0x7f033140
        0x7f033141
        0x7f033142
        0x7f033143
        0x7f033144
        0x7f033145
        0x7f033146
        0x7f033148
        0x7f033149
        0x7f03314a
        0x7f03314b
        0x7f03314c
        0x7f03314d
        0x7f03314e
        0x7f03314f
        0x7f033150
        0x7f033151
        0x7f033153
        0x7f033154
        0x7f033155
        0x7f033156
        0x7f033157
        0x7f033158
        0x7f033159
        0x7f03315a
        0x7f03315b
        0x7f03315c
        0x7f03315e
        0x7f03315f
        0x7f033160
        0x7f033161
        0x7f033162
        0x7f033163
        0x7f033164
        0x7f033165
        0x7f033166
        0x7f033167
        0x7f033169
        0x7f03316a
        0x7f03316b
        0x7f03316c
        0x7f03316d
        0x7f03316e
        0x7f03316f
        0x7f033170
        0x7f033171
        0x7f033172
        0x7f033174
        0x7f033175
        0x7f033176
        0x7f033177
        0x7f033178
        0x7f033179
        0x7f03317a
        0x7f03317b
        0x7f03317c
        0x7f03317d
        0x7f03317f
        0x7f033180
        0x7f033181
        0x7f033182
        0x7f033183
        0x7f033184
        0x7f033185
        0x7f033186
        0x7f033187
        0x7f033188
        0x7f03318a
        0x7f03318b
        0x7f03318c
        0x7f03318d
        0x7f03318e
        0x7f03318f
        0x7f033190
        0x7f033191
        0x7f033192
        0x7f033193
        0x7f033195
        0x7f033196
        0x7f033197
        0x7f033198
        0x7f033199
        0x7f03319a
        0x7f03319b
        0x7f03319c
        0x7f03319d
        0x7f03319e
        0x7f03312f
        0x7f033130
        0x7f033131
        0x7f033132
        0x7f033133
        0x7f033134
        0x7f033135
        0x7f033136
        0x7f033137
        0x7f033138
        0x7f03313a
        0x7f03313b
        0x7f03313c
        0x7f03313d
        0x7f03313e
    .end array-data

    :array_2
    .array-data 4
        0x7f033211
        0x7f03322b
        0x7f033236
        0x7f033241
        0x7f03324c
        0x7f033257
        0x7f033262
        0x7f03326d
        0x7f033278
        0x7f033212
        0x7f03321d
        0x7f033223
        0x7f033224
        0x7f033225
        0x7f033226
        0x7f033227
        0x7f033228
        0x7f033229
        0x7f03322a
        0x7f03322c
        0x7f03322d
        0x7f03322e
        0x7f03322f
        0x7f033230
        0x7f033231
        0x7f033232
        0x7f033233
        0x7f033234
        0x7f033235
        0x7f033237
        0x7f033238
        0x7f033239
        0x7f03323a
        0x7f03323b
        0x7f03323c
        0x7f03323d
        0x7f03323e
        0x7f03323f
        0x7f033240
        0x7f033242
        0x7f033243
        0x7f033244
        0x7f033245
        0x7f033246
        0x7f033247
        0x7f033248
        0x7f033249
        0x7f03324a
        0x7f03324b    # 1.7439E38f
        0x7f03324d
        0x7f03324e
        0x7f03324f
        0x7f033250
        0x7f033251
        0x7f033252
        0x7f033253
        0x7f033254
        0x7f033255
        0x7f033256
        0x7f033258
        0x7f033259
        0x7f03325a
        0x7f03325b
        0x7f03325c
        0x7f03325d
        0x7f03325e
        0x7f03325f
        0x7f033260
        0x7f033261
        0x7f033263
        0x7f033264
        0x7f033265
        0x7f033266
        0x7f033267
        0x7f033268
        0x7f033269
        0x7f03326a
        0x7f03326b
        0x7f03326c
        0x7f03326e
        0x7f03326f
        0x7f033270
        0x7f033271
        0x7f033272
        0x7f033273
        0x7f033274
        0x7f033275
        0x7f033276
        0x7f033277
        0x7f033279
        0x7f03327a
        0x7f03327b
        0x7f03327c
        0x7f03327d
        0x7f03327e
        0x7f03327f
        0x7f033280
        0x7f033281
        0x7f033282
        0x7f033213
        0x7f033214
        0x7f033215
        0x7f033216
        0x7f033217
        0x7f033218
        0x7f033219
        0x7f03321a
        0x7f03321b
        0x7f03321c
        0x7f03321e
        0x7f03321f
        0x7f033220
        0x7f033221
        0x7f033222
    .end array-data

    :array_3
    .array-data 4
        0x7f033283
        0x7f03329d
        0x7f0332a8
        0x7f0332b3
        0x7f0332be
        0x7f0332c9
        0x7f0332d4
        0x7f0332df
        0x7f0332ea
        0x7f033284
        0x7f03328f
        0x7f033295
        0x7f033296
        0x7f033297
        0x7f033298
        0x7f033299
        0x7f03329a
        0x7f03329b
        0x7f03329c
        0x7f03329e
        0x7f03329f
        0x7f0332a0
        0x7f0332a1
        0x7f0332a2
        0x7f0332a3
        0x7f0332a4
        0x7f0332a5
        0x7f0332a6
        0x7f0332a7
        0x7f0332a9
        0x7f0332aa
        0x7f0332ab
        0x7f0332ac
        0x7f0332ad
        0x7f0332ae
        0x7f0332af
        0x7f0332b0
        0x7f0332b1
        0x7f0332b2
        0x7f0332b4
        0x7f0332b5
        0x7f0332b6
        0x7f0332b7
        0x7f0332b8
        0x7f0332b9
        0x7f0332ba
        0x7f0332bb
        0x7f0332bc
        0x7f0332bd
        0x7f0332bf
        0x7f0332c0
        0x7f0332c1
        0x7f0332c2
        0x7f0332c3
        0x7f0332c4
        0x7f0332c5
        0x7f0332c6
        0x7f0332c7
        0x7f0332c8
        0x7f0332ca
        0x7f0332cb
        0x7f0332cc
        0x7f0332cd
        0x7f0332ce
        0x7f0332cf
        0x7f0332d0
        0x7f0332d1
        0x7f0332d2
        0x7f0332d3
        0x7f0332d5
        0x7f0332d6
        0x7f0332d7
        0x7f0332d8
        0x7f0332d9
        0x7f0332da
        0x7f0332db
        0x7f0332dc
        0x7f0332dd
        0x7f0332de
        0x7f0332e0
        0x7f0332e1
        0x7f0332e2
        0x7f0332e3
        0x7f0332e4
        0x7f0332e5
        0x7f0332e6
        0x7f0332e7
        0x7f0332e8
        0x7f0332e9
        0x7f0332eb
        0x7f0332ec
        0x7f0332ed
        0x7f0332ee
        0x7f0332ef
        0x7f0332f0
        0x7f0332f1
        0x7f0332f2
        0x7f0332f3
        0x7f0332f4
        0x7f033285
        0x7f033286
        0x7f033287
        0x7f033288
        0x7f033289
        0x7f03328a
        0x7f03328b
        0x7f03328c
        0x7f03328d
        0x7f03328e
        0x7f033290
        0x7f033291
        0x7f033292
        0x7f033293
        0x7f033294
    .end array-data
.end method

.method public static convertPixelToSp(Landroid/content/Context;I)I
    .locals 0

    int-to-float p1, p1

    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static convertSpToPixels(Landroid/content/Context;I)I
    .locals 1

    int-to-float p1, p1

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;
    .locals 2

    const-class v0, Ling/galgaev/quran/common/KoranResInst;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Ling/galgaev/quran/common/KoranResInst;->instance:Ling/galgaev/quran/common/KoranResInst;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/KoranResInst;-><init>(Landroid/content/Context;)V

    sput-object v1, Ling/galgaev/quran/common/KoranResInst;->instance:Ling/galgaev/quran/common/KoranResInst;

    const-string p0, "myLogs"

    const-string v1, "\u0421\u043e\u0437\u0434\u0430\u043d \u041d\u043e\u0432\u044b\u0439 \u043e\u0431\u044a\u0435\u043a\u0442 KoranResInst"

    .line 35
    invoke-static {p0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p0, "myLogs"

    const-string v1, "\u0412\u0435\u0440\u043d\u0443\u043b\u0438 \u0441\u0443\u0449\u0435\u0441\u0442\u0432\u0443\u044e\u0449\u0438\u0439 \u043e\u0431\u044a\u0435\u043a\u0442 - KoranResInst"

    .line 37
    invoke-static {p0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    :goto_0
    sget-object p0, Ling/galgaev/quran/common/KoranResInst;->instance:Ling/galgaev/quran/common/KoranResInst;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private getKoranResources()V
    .locals 1

    const/4 v0, 0x1

    .line 342
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/KoranResInst;->getKoranResources(Z)V

    return-void
.end method

.method private getKoranResources(Z)V
    .locals 3

    .line 347
    iget v0, p0, Ling/galgaev/quran/common/KoranResInst;->last_Sura_Index:I

    iget v1, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    if-eq v0, v1, :cond_1

    .line 349
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->res:Landroid/content/res/Resources;

    iget-object v2, p0, Ling/galgaev/quran/common/KoranResInst;->suraUthman_meQuran:[I

    aget v1, v2, v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Arabic:[Ljava/lang/String;

    .line 350
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->res:Landroid/content/res/Resources;

    iget-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->perevodADR:[I

    iget v2, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Perevod:[Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 353
    iget p1, p0, Ling/galgaev/quran/common/KoranResInst;->numberSURA:I

    const-string v0, "asaaditaf.ha"

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/common/KoranResInst;->getOneSuraFromDB(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Tafsir:[Ljava/lang/String;

    .line 355
    :cond_0
    iget p1, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->last_Sura_Index:I

    :cond_1
    return-void
.end method

.method public static isLongAlifFont(Ljava/lang/String;)Z
    .locals 1

    .line 216
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static replaceHarf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "\u0631\u064e\u0670"

    const-string v1, "\u0631\u064e\u200c\u0670"

    .line 151
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0632\u064e\u0670"

    const-string v1, "\u0632\u064e\u200c\u0670"

    .line 152
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u062f\u064e\u0670"

    const-string v1, "\u062f\u064e\u200c\u0670"

    .line 153
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0630\u064e\u0670"

    const-string v1, "\u0630\u064e\u200c\u0670"

    .line 154
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0648\u064e\u0670"

    const-string v1, "\u0648\u064e\u200c\u0670"

    .line 155
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0631\u0651\u064e\u0670"

    const-string v1, "\u0631\u0651\u064e\u200b\u0670"

    .line 156
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0632\u0651\u064e\u0670"

    const-string v1, "\u0632\u0651\u064e\u200b\u0670"

    .line 157
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u062f\u0651\u064e\u0670"

    const-string v1, "\u062f\u0651\u064e\u200b\u0670"

    .line 158
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0630\u0651\u064e\u0670"

    const-string v1, "\u0630\u0651\u064e\u200b\u0670"

    .line 159
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0648\u0651\u064e\u0670"

    const-string v1, "\u0648\u0651\u064e\u200b\u0670"

    .line 160
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u064e\u0670"

    const-string v1, "\u064e\u0640\u0670"

    .line 161
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private setAyaN(I)V
    .locals 0

    add-int/lit8 p1, p1, -0x1

    .line 311
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    return-void
.end method

.method private setAyaN(Ljava/lang/String;)V
    .locals 0

    .line 306
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/KoranResInst;->setAyaN(I)V

    return-void
.end method

.method private setSuraN(I)V
    .locals 0

    .line 299
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->numberSURA:I

    add-int/lit8 p1, p1, -0x1

    .line 300
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    return-void
.end method

.method private setSuraN(Ljava/lang/String;)V
    .locals 0

    .line 294
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/KoranResInst;->setSuraN(I)V

    return-void
.end method

.method private suraNames()V
    .locals 2

    .line 141
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033367

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_arab:[Ljava/lang/String;

    .line 142
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033369

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_transcript:[Ljava/lang/String;

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033368

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_rus:[Ljava/lang/String;

    .line 144
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335e6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->kol_aya_v_surah:[I

    .line 145
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335e7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->kol_aya_v_surah_mushaf6:[I

    return-void
.end method


# virtual methods
.method public clearCache()V
    .locals 1

    .line 134
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->cacheOneSuraMAP:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 135
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->cacheAllMushafMAP:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public getAllMushafFromDB(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 128
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->cacheAllMushafMAP:Ljava/util/Map;

    iget-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->dbTexts:Ling/galgaev/quran/database/DB_Local_Text;

    invoke-virtual {v1, p1}, Ling/galgaev/quran/database/DB_Local_Text;->getMushafAllStringByNameDB(Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->cacheAllMushafMAP:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Ljava/lang/String;

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    return-object p1
.end method

.method public getAyaIndex()I
    .locals 1

    .line 271
    iget v0, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    return v0
.end method

.method public getAyaNum()I
    .locals 1

    .line 267
    iget v0, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getKol_aya_v_surah()[I
    .locals 1

    .line 207
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->kol_aya_v_surah:[I

    return-object v0
.end method

.method public getKol_aya_v_surah_mushaf6()[I
    .locals 1

    .line 211
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->kol_aya_v_surah_mushaf6:[I

    return-object v0
.end method

.method public getOneSuraFromDB(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 96
    iget-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->cacheOneSuraMAP:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 97
    iget-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->cacheOneSuraMAP:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1

    .line 99
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/KoranResInst;->dbTexts:Ling/galgaev/quran/database/DB_Local_Text;

    invoke-virtual {v1, p1, p2}, Ling/galgaev/quran/database/DB_Local_Text;->getSuraArStringByNameDB(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 100
    iget-object p2, p0, Ling/galgaev/quran/common/KoranResInst;->cacheOneSuraMAP:Ljava/util/Map;

    invoke-interface {p2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public getOneSuraTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 84
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isTextFromRes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "array"

    const-string v1, "ing.galgaev.quran"

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 86
    :cond_0
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/KoranResInst;->getOneSuraFromDB(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStringARABIC(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 226
    iget-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Arabic:[Ljava/lang/String;

    iget v0, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    aget-object p1, p1, v0

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->replaceHarf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 228
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Arabic:[Ljava/lang/String;

    iget v0, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    aget-object p1, p1, v0

    return-object p1
.end method

.method public getStringPEREVOD()Ljava/lang/String;
    .locals 2

    .line 232
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Perevod:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getStringTAFSIR()Ljava/lang/String;
    .locals 2

    .line 236
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->text_array_Tafsir:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getSurTitleOne_Arabic(I)Ljava/lang/String;
    .locals 1

    .line 186
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_arab:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getSurTitleOne_Perevod(I)Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_rus:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getSurTitleOne_Transliteration(I)Ljava/lang/String;
    .locals 1

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_transcript:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getSuraPos()I
    .locals 1

    .line 263
    iget v0, p0, Ling/galgaev/quran/common/KoranResInst;->numberSURA:I

    return v0
.end method

.method public getSursTitles_Arabic()[Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_arab:[Ljava/lang/String;

    return-object v0
.end method

.method public getSursTitles_Perevod()[Ljava/lang/String;
    .locals 1

    .line 190
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_rus:[Ljava/lang/String;

    return-object v0
.end method

.method public getSursTitles_Transliteration()[Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_transcript:[Ljava/lang/String;

    return-object v0
.end method

.method public getTahrirFontID(Ljava/lang/String;)I
    .locals 1

    .line 58
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->tahrir:Ling/galgaev/quran/common/TahrirGlobal;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/common/TahrirGlobal;->getFontIDbyName(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 114
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf;->isTextFromRes(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "array"

    const-string v1, "ing.galgaev.quran"

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 119
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->cacheAllMushafMAP:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 120
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResInst;->cacheAllMushafMAP:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[Ljava/lang/String;

    add-int/lit8 p2, p2, -0x1

    aget-object p1, p1, p2

    return-object p1

    .line 122
    :cond_1
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/KoranResInst;->getAllMushafFromDB(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get_Sura_Aya_ChapterNames()Ljava/lang/String;
    .locals 4

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " : \u0430\u044f\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_transcript:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_rus:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public get_Сomments_Sura_Aya_ChapterNames()Ljava/lang/String;
    .locals 4

    .line 318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " : \u0430\u044f\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 322
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<![CDATA[<font color=\"#914951\">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_transcript:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/KoranResInst;->sur_names_rus:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</i></font></small></small>]]>"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setAyaIndex(I)V
    .locals 0

    .line 249
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    return-void
.end method

.method public setSuraPos(I)V
    .locals 0

    .line 242
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->numberSURA:I

    add-int/lit8 p1, p1, -0x1

    .line 243
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    .line 245
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResInst;->getKoranResources()V

    return-void
.end method

.method public setSura_AyaPos(II)V
    .locals 0

    .line 253
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->numberSURA:I

    add-int/lit8 p1, p1, -0x1

    .line 254
    iput p1, p0, Ling/galgaev/quran/common/KoranResInst;->indexSURA:I

    .line 256
    iput p2, p0, Ling/galgaev/quran/common/KoranResInst;->indexAYA:I

    .line 258
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResInst;->getKoranResources()V

    return-void
.end method

.method public str_numSURA_z_numAYA(Ljava/lang/String;)V
    .locals 3

    const-string v0, ","

    .line 280
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 283
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Ling/galgaev/quran/common/KoranResInst;->setSuraN(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    .line 284
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/KoranResInst;->setAyaN(Ljava/lang/String;)V

    .line 287
    invoke-direct {p0, v1}, Ling/galgaev/quran/common/KoranResInst;->getKoranResources(Z)V

    return-void
.end method
