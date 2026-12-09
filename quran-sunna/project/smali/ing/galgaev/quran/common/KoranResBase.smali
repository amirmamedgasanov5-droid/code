.class public Ling/galgaev/quran/common/KoranResBase;
.super Ljava/lang/Object;
.source "KoranResBase.java"


# instance fields
.field ArabicTXT:[Ljava/lang/String;

.field PerevodTXT:[Ljava/lang/String;

.field TafsirTXT:[Ljava/lang/String;

.field ctx:Landroid/content/Context;

.field numberAYA:I

.field numberSURA:I

.field perevodADR:[I

.field suraADR:[I

.field tafsirADR:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x72

    new-array v1, v0, [I

    .line 140
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/KoranResBase;->perevodADR:[I

    new-array v0, v0, [I

    .line 197
    fill-array-data v0, :array_1

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->suraADR:[I

    const/4 v0, 0x0

    new-array v0, v0, [I

    .line 236
    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->tafsirADR:[I

    .line 17
    iput-object p1, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    return-void

    nop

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
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x72

    new-array v1, v0, [I

    .line 140
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/KoranResBase;->perevodADR:[I

    new-array v0, v0, [I

    .line 197
    fill-array-data v0, :array_1

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->suraADR:[I

    const/4 v0, 0x0

    new-array v0, v0, [I

    .line 236
    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->tafsirADR:[I

    .line 21
    iput-object p1, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    .line 22
    iput p2, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    .line 23
    iput p3, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    .line 24
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResBase;->getKoranResources()V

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
.end method

.method private getKoranResources()V
    .locals 3

    .line 133
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/common/KoranResBase;->suraADR:[I

    iget v2, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ArabicTXT:[Ljava/lang/String;

    .line 134
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/common/KoranResBase;->perevodADR:[I

    iget v2, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->PerevodTXT:[Ljava/lang/String;

    .line 136
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/common/KoranResBase;->tafsirADR:[I

    iget v2, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    .line 137
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->TafsirTXT:[Ljava/lang/String;

    return-void
.end method

.method private getKoranResourcesByNames()V
    .locals 8

    .line 111
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 112
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 114
    iget-object v3, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "ing.galgaev.quran"

    const-string v5, "array"

    invoke-virtual {v3, v2, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 116
    iget-object v3, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 118
    iget-object v3, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 120
    iget-object v3, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "tafsir_key"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v5, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iget-object v3, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ArabicTXT:[Ljava/lang/String;

    .line 124
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->PerevodTXT:[Ljava/lang/String;

    .line 125
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->TafsirTXT:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAyaPos()I
    .locals 1

    .line 76
    iget v0, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    return v0
.end method

.method public getMassArabic()[Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ArabicTXT:[Ljava/lang/String;

    return-object v0
.end method

.method public getMassPerevod()[Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->PerevodTXT:[Ljava/lang/String;

    return-object v0
.end method

.method public getMassTafsir()[Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->TafsirTXT:[Ljava/lang/String;

    return-object v0
.end method

.method public getStringARABIC()Ljava/lang/String;
    .locals 2

    .line 29
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->ArabicTXT:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getStringPEREVOD()Ljava/lang/String;
    .locals 2

    .line 33
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->PerevodTXT:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getStringTAFSIR()Ljava/lang/String;
    .locals 2

    .line 37
    iget-object v0, p0, Ling/galgaev/quran/common/KoranResBase;->TafsirTXT:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getSuraPos()I
    .locals 1

    .line 72
    iget v0, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    return v0
.end method

.method public get_Sura_Aya_ChapterNames()Ljava/lang/String;
    .locals 5

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " : \u0430\u044f\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 99
    iget-object v1, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f033369

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 101
    iget-object v2, p0, Ling/galgaev/quran/common/KoranResBase;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f033368

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 104
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    add-int/lit8 v4, v4, -0x1

    aget-object v1, v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    add-int/lit8 v1, v1, -0x1

    aget-object v1, v2, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setAyaPos(I)V
    .locals 0

    .line 60
    iput p1, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    return-void
.end method

.method public setSuraPos(I)V
    .locals 0

    .line 55
    iput p1, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    .line 56
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResBase;->getKoranResources()V

    return-void
.end method

.method public setSura_AyaPos(II)V
    .locals 0

    .line 64
    iput p1, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    .line 65
    iput p2, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    .line 66
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResBase;->getKoranResources()V

    return-void
.end method

.method public str_suraNum_z_ayaNum(Ljava/lang/String;)V
    .locals 2

    const-string v0, ","

    .line 83
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 86
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/common/KoranResBase;->numberSURA:I

    add-int/lit8 v0, v0, 0x1

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 87
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/KoranResBase;->numberAYA:I

    .line 90
    invoke-direct {p0}, Ling/galgaev/quran/common/KoranResBase;->getKoranResources()V

    return-void
.end method
