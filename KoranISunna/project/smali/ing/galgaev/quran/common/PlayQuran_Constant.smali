.class public Ling/galgaev/quran/common/PlayQuran_Constant;
.super Ljava/lang/Object;
.source "PlayQuran_Constant.java"


# static fields
.field public static final BEZINT_ADD_MORE_CHTECI_INX:I = 0x16

.field public static final BEZINT_ADD_MORE_CHTECI_NOT_FULLSET_BEGIN_INX:I = 0x1a

.field public static CHTECposReconverted:[I = null

.field public static final SIMPLE_ADR:Ljava/lang/String; = "SIMPLE"

.field static adrJuzAr:[I


# instance fields
.field public chteci_DB_names:[Ljava/lang/String;

.field public chteci_random:[Ljava/lang/String;

.field public chteci_values:[Ljava/lang/String;

.field public chteci_values_bezinterval:[Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field public ru_new_timings_Names_massive:[Ljava/lang/String;

.field public ru_tafsir_new_timings_Names_massive:[Ljava/lang/String;

.field public ru_tafsir_timings_Names_massive:[Ljava/lang/String;

.field public ru_timings_Names_massive:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    new-array v0, v0, [I

    .line 34
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/common/PlayQuran_Constant;->CHTECposReconverted:[I

    const/16 v0, 0x1e

    new-array v0, v0, [I

    .line 103
    fill-array-data v0, :array_1

    sput-object v0, Ling/galgaev/quran/common/PlayQuran_Constant;->adrJuzAr:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x4
        0x7
        0x8
        0x9
        0xb
        0xd
        0x13
        0x15
        0x16
        0x17
        0x19
        0x1b
        0x1c
        0x1e
        0x1f
        0x21
        0x22
        0x23
        0x24
        0x27
        0x28
        0x2e
        0x31
        0x32
        0x34
        0x38
        0x3d
        0x42
        0x43
        0x45
        0x46
        0x47
    .end array-data

    :array_1
    .array-data 4
        0x7f0335bd
        0x7f0335c8
        0x7f0335d3
        0x7f0335d5
        0x7f0335d6
        0x7f0335d7
        0x7f0335d8
        0x7f0335d9
        0x7f0335da
        0x7f0335be
        0x7f0335bf
        0x7f0335c0
        0x7f0335c1
        0x7f0335c2
        0x7f0335c3
        0x7f0335c4
        0x7f0335c5
        0x7f0335c6
        0x7f0335c7
        0x7f0335c9
        0x7f0335ca
        0x7f0335cb
        0x7f0335cc
        0x7f0335cd
        0x7f0335ce
        0x7f0335cf
        0x7f0335d0
        0x7f0335d1
        0x7f0335d2
        0x7f0335d4
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    .line 117
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Constant;->loadChteciStringArrays()V

    return-void
.end method

.method public static getDefaultPlayerIcon(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    .line 123
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 125
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0801fe

    invoke-static {p0, v1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private loadChteciStringArrays()V
    .locals 2

    .line 133
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334a9

    .line 135
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_DB_names:[Ljava/lang/String;

    const v1, 0x7f0334ad

    .line 137
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_random:[Ljava/lang/String;

    const v1, 0x7f033822

    .line 139
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_timings_Names_massive:[Ljava/lang/String;

    const v1, 0x7f033895

    .line 141
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_new_timings_Names_massive:[Ljava/lang/String;

    const v1, 0x7f033fa0

    .line 143
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_tafsir_timings_Names_massive:[Ljava/lang/String;

    const v1, 0x7f03400b

    .line 145
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_tafsir_new_timings_Names_massive:[Ljava/lang/String;

    const v1, 0x7f0334b2

    .line 147
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values_bezinterval:[Ljava/lang/String;

    const v1, 0x7f0334b1

    .line 149
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values:[Ljava/lang/String;

    return-void
.end method

.method private perechitatAyaTime()V
    .locals 5

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033821

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 207
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 209
    aget v2, v0, v1

    const v3, 0x7f9ee

    sub-int/2addr v2, v3

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<item>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</item>"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TimesLog"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static tafsir_NEW_File_number(II)Ljava/lang/String;
    .locals 16

    move/from16 v0, p0

    move/from16 v1, p1

    const/16 v2, 0x1b

    const/16 v3, 0xb

    const/16 v4, 0x70

    const/4 v5, 0x2

    if-ne v0, v5, :cond_1a

    if-ge v1, v3, :cond_0

    const-string v0, "002_1-10"

    return-object v0

    :cond_0
    if-ge v1, v2, :cond_1

    const-string v0, "002_11-26"

    return-object v0

    :cond_1
    const/16 v5, 0x25

    if-ge v1, v5, :cond_2

    const-string v0, "002_27-36"

    return-object v0

    :cond_2
    const/16 v5, 0x33

    if-ge v1, v5, :cond_3

    const-string v0, "002_37-50"

    return-object v0

    :cond_3
    const/16 v5, 0x51

    if-ge v1, v5, :cond_4

    const-string v0, "002_51-80"

    return-object v0

    :cond_4
    const/16 v5, 0x5d

    if-ge v1, v5, :cond_5

    const-string v0, "002_81-92"

    return-object v0

    :cond_5
    if-ge v1, v4, :cond_6

    const-string v0, "002_93-111"

    return-object v0

    :cond_6
    const/16 v5, 0x82

    if-ge v1, v5, :cond_7

    const-string v0, "002_112-129"

    return-object v0

    :cond_7
    const/16 v5, 0x8b

    if-ge v1, v5, :cond_8

    const-string v0, "002_130-138"

    return-object v0

    :cond_8
    const/16 v5, 0x90

    if-ge v1, v5, :cond_9

    const-string v0, "002_139-143"

    return-object v0

    :cond_9
    const/16 v5, 0x97

    if-ge v1, v5, :cond_a

    const-string v0, "002_144-150"

    return-object v0

    :cond_a
    const/16 v5, 0xa0

    if-ge v1, v5, :cond_b

    const-string v0, "002_151-159"

    return-object v0

    :cond_b
    const/16 v5, 0xa5

    if-ge v1, v5, :cond_c

    const-string v0, "002_160-164"

    return-object v0

    :cond_c
    const/16 v5, 0xaf

    if-ge v1, v5, :cond_d

    const-string v0, "002_165-174"

    return-object v0

    :cond_d
    const/16 v5, 0xb5

    if-ge v1, v5, :cond_e

    const-string v0, "002_175-180"

    return-object v0

    :cond_e
    const/16 v5, 0xbd

    if-ge v1, v5, :cond_f

    const-string v0, "002_181-188"

    return-object v0

    :cond_f
    const/16 v5, 0xc5

    if-ge v1, v5, :cond_10

    const-string v0, "002_189-196"

    return-object v0

    :cond_10
    const/16 v5, 0xcd

    if-ge v1, v5, :cond_11

    const-string v0, "002_197-204"

    return-object v0

    :cond_11
    const/16 v5, 0xd7

    if-ge v1, v5, :cond_12

    const-string v0, "002_205-214"

    return-object v0

    :cond_12
    const/16 v5, 0xdd

    if-ge v1, v5, :cond_13

    const-string v0, "002_215-220"

    return-object v0

    :cond_13
    const/16 v5, 0xe5

    if-ge v1, v5, :cond_14

    const-string v0, "002_221-228"

    return-object v0

    :cond_14
    const/16 v5, 0xeb

    if-ge v1, v5, :cond_15

    const-string v0, "002_229-234"

    return-object v0

    :cond_15
    const/16 v5, 0xfb

    if-ge v1, v5, :cond_16

    const-string v0, "002_235-250"

    return-object v0

    :cond_16
    const/16 v5, 0x103

    if-ge v1, v5, :cond_17

    const-string v0, "002_251-258"

    return-object v0

    :cond_17
    const/16 v5, 0x10b

    if-ge v1, v5, :cond_18

    const-string v0, "002_259-266"

    return-object v0

    :cond_18
    const/16 v5, 0x118

    if-ge v1, v5, :cond_19

    const-string v0, "002_267-279"

    return-object v0

    :cond_19
    const/16 v5, 0x11f

    if-ge v1, v5, :cond_1a

    const-string v0, "002_280-286"

    return-object v0

    :cond_1a
    const/4 v5, 0x3

    const/16 v6, 0x12

    const/16 v7, 0x24

    if-ne v0, v5, :cond_26

    if-ge v1, v6, :cond_1b

    const-string v0, "003_1-17"

    return-object v0

    :cond_1b
    if-ge v1, v7, :cond_1c

    const-string v0, "003_18-35"

    return-object v0

    :cond_1c
    const/16 v5, 0x47

    if-ge v1, v5, :cond_1d

    const-string v0, "003_36-70"

    return-object v0

    :cond_1d
    const/16 v5, 0x52

    if-ge v1, v5, :cond_1e

    const-string v0, "003_71-81"

    return-object v0

    :cond_1e
    const/16 v5, 0x6b

    if-ge v1, v5, :cond_1f

    const-string v0, "003_82-106"

    return-object v0

    :cond_1f
    const/16 v5, 0x80

    if-ge v1, v5, :cond_20

    const-string v0, "003_107-127"

    return-object v0

    :cond_20
    const/16 v5, 0x8c

    if-ge v1, v5, :cond_21

    const-string v0, "003_128-139"

    return-object v0

    :cond_21
    const/16 v5, 0x9a

    if-ge v1, v5, :cond_22

    const-string v0, "003_140-153"

    return-object v0

    :cond_22
    const/16 v5, 0xa5

    if-ge v1, v5, :cond_23

    const-string v0, "003_154-164"

    return-object v0

    :cond_23
    const/16 v5, 0xb0

    if-ge v1, v5, :cond_24

    const-string v0, "003_165-175"

    return-object v0

    :cond_24
    const/16 v5, 0xbb

    if-ge v1, v5, :cond_25

    const-string v0, "003_176-186"

    return-object v0

    :cond_25
    const/16 v5, 0xc9

    if-ge v1, v5, :cond_26

    const-string v0, "003_187-200"

    return-object v0

    :cond_26
    const/4 v5, 0x4

    const/16 v8, 0x2c

    const/16 v9, 0x19

    const/16 v10, 0x23

    if-ne v0, v5, :cond_39

    if-ge v1, v3, :cond_27

    const-string v0, "004_1-10"

    return-object v0

    :cond_27
    const/16 v5, 0xd

    if-ge v1, v5, :cond_28

    const-string v0, "004_11-12"

    return-object v0

    :cond_28
    if-ge v1, v6, :cond_29

    const-string v0, "004_13-17"

    return-object v0

    :cond_29
    if-ge v1, v9, :cond_2a

    const-string v0, "004_18-24"

    return-object v0

    :cond_2a
    if-ge v1, v10, :cond_2b

    const-string v0, "004_25-34"

    return-object v0

    :cond_2b
    if-ge v1, v8, :cond_2c

    const-string v0, "004_35-43"

    return-object v0

    :cond_2c
    const/16 v5, 0x37

    if-ge v1, v5, :cond_2d

    const-string v0, "004_44-54"

    return-object v0

    :cond_2d
    const/16 v5, 0x46

    if-ge v1, v5, :cond_2e

    const-string v0, "004_55-69"

    return-object v0

    :cond_2e
    const/16 v5, 0x4f

    if-ge v1, v5, :cond_2f

    const-string v0, "004_70-78"

    return-object v0

    :cond_2f
    const/16 v5, 0x5a

    if-ge v1, v5, :cond_30

    const-string v0, "004_79-89"

    return-object v0

    :cond_30
    const/16 v5, 0x5e

    if-ge v1, v5, :cond_31

    const-string v0, "004_90-93"

    return-object v0

    :cond_31
    const/16 v5, 0x65

    if-ge v1, v5, :cond_32

    const-string v0, "004_94-100"

    return-object v0

    :cond_32
    const/16 v5, 0x6d

    if-ge v1, v5, :cond_33

    const-string v0, "004_101-108"

    return-object v0

    :cond_33
    const/16 v5, 0x75

    if-ge v1, v5, :cond_34

    const-string v0, "004_109-116"

    return-object v0

    :cond_34
    const/16 v5, 0x80

    if-ge v1, v5, :cond_35

    const-string v0, "004_117-127"

    return-object v0

    :cond_35
    const/16 v5, 0x88

    if-ge v1, v5, :cond_36

    const-string v0, "004_128-135"

    return-object v0

    :cond_36
    const/16 v5, 0x93

    if-ge v1, v5, :cond_37

    const-string v0, "004_136-146"

    return-object v0

    :cond_37
    const/16 v5, 0xa3

    if-ge v1, v5, :cond_38

    const-string v0, "004_147-162"

    return-object v0

    :cond_38
    const/16 v5, 0xb1

    if-ge v1, v5, :cond_39

    const-string v0, "004_163-176"

    return-object v0

    :cond_39
    const/4 v5, 0x5

    const/16 v11, 0x27

    if-ne v0, v5, :cond_42

    const/4 v5, 0x4

    if-ge v1, v5, :cond_3a

    const-string v0, "005_1-3"

    return-object v0

    :cond_3a
    const/4 v5, 0x7

    if-ge v1, v5, :cond_3b

    const-string v0, "005_4-6"

    return-object v0

    :cond_3b
    if-ge v1, v6, :cond_3c

    const-string v0, "005_7-17"

    return-object v0

    :cond_3c
    if-ge v1, v11, :cond_3d

    const-string v0, "005_18-38"

    return-object v0

    :cond_3d
    const/16 v5, 0x30

    if-ge v1, v5, :cond_3e

    const-string v0, "005_39-47"

    return-object v0

    :cond_3e
    const/16 v5, 0x39

    if-ge v1, v5, :cond_3f

    const-string v0, "005_48-56"

    return-object v0

    :cond_3f
    const/16 v5, 0x4b

    if-ge v1, v5, :cond_40

    const-string v0, "005_57-74"

    return-object v0

    :cond_40
    const/16 v5, 0x61

    if-ge v1, v5, :cond_41

    const-string v0, "005_75-96"

    return-object v0

    :cond_41
    const/16 v5, 0x79

    if-ge v1, v5, :cond_42

    const-string v0, "005_97-120"

    return-object v0

    :cond_42
    const/4 v5, 0x6

    const/16 v12, 0x28

    const/16 v13, 0x13

    if-ne v0, v5, :cond_4d

    if-ge v1, v13, :cond_43

    const-string v0, "006_1-18"

    return-object v0

    :cond_43
    if-ge v1, v12, :cond_44

    const-string v0, "006_19-39"

    return-object v0

    :cond_44
    const/16 v5, 0x3a

    if-ge v1, v5, :cond_45

    const-string v0, "006_40-57"

    return-object v0

    :cond_45
    const/16 v5, 0x48

    if-ge v1, v5, :cond_46

    const-string v0, "006_58-71"

    return-object v0

    :cond_46
    const/16 v5, 0x5b

    if-ge v1, v5, :cond_47

    const-string v0, "006_72-90"

    return-object v0

    :cond_47
    const/16 v5, 0x64

    if-ge v1, v5, :cond_48

    const-string v0, "006_91-99"

    return-object v0

    :cond_48
    const/16 v5, 0x72

    if-ge v1, v5, :cond_49

    const-string v0, "006_100-113"

    return-object v0

    :cond_49
    const/16 v5, 0x7d

    if-ge v1, v5, :cond_4a

    const-string v0, "006_114-124"

    return-object v0

    :cond_4a
    const/16 v5, 0x8a

    if-ge v1, v5, :cond_4b

    const-string v0, "006_125-137"

    return-object v0

    :cond_4b
    const/16 v5, 0x93

    if-ge v1, v5, :cond_4c

    const-string v0, "006_138-146"

    return-object v0

    :cond_4c
    const/16 v5, 0xa6

    if-ge v1, v5, :cond_4d

    const-string v0, "006_147-165"

    return-object v0

    :cond_4d
    const/4 v5, 0x7

    if-ne v0, v5, :cond_59

    const/16 v5, 0x1f

    if-ge v1, v5, :cond_4e

    const-string v0, "007_1-30"

    return-object v0

    :cond_4e
    if-ge v1, v8, :cond_4f

    const-string v0, "007_31-43"

    return-object v0

    :cond_4f
    const/16 v5, 0x39

    if-ge v1, v5, :cond_50

    const-string v0, "007_44-56"

    return-object v0

    :cond_50
    const/16 v5, 0x4a

    if-ge v1, v5, :cond_51

    const-string v0, "007_57-73"

    return-object v0

    :cond_51
    const/16 v5, 0x5a

    if-ge v1, v5, :cond_52

    const-string v0, "007_74-89"

    return-object v0

    :cond_52
    const/16 v5, 0x73

    if-ge v1, v5, :cond_53

    const-string v0, "007_90-114"

    return-object v0

    :cond_53
    const/16 v5, 0x8a

    if-ge v1, v5, :cond_54

    const-string v0, "007_115-137"

    return-object v0

    :cond_54
    const/16 v5, 0x99

    if-ge v1, v5, :cond_55

    const-string v0, "007_138-152"

    return-object v0

    :cond_55
    const/16 v5, 0xa4

    if-ge v1, v5, :cond_56

    const-string v0, "007_153-163"

    return-object v0

    :cond_56
    const/16 v5, 0xb4

    if-ge v1, v5, :cond_57

    const-string v0, "007_164-179"

    return-object v0

    :cond_57
    const/16 v5, 0xc5

    if-ge v1, v5, :cond_58

    const-string v0, "007_180-196"

    return-object v0

    :cond_58
    const/16 v5, 0xcf

    if-ge v1, v5, :cond_59

    const-string v0, "007_197-206"

    return-object v0

    :cond_59
    const/16 v5, 0x8

    const/16 v14, 0x26

    const/16 v15, 0x14

    if-ne v0, v5, :cond_5d

    if-ge v1, v15, :cond_5a

    const-string v0, "008_1-19"

    return-object v0

    :cond_5a
    if-ge v1, v14, :cond_5b

    const-string v0, "008_20-37"

    return-object v0

    :cond_5b
    const/16 v5, 0x35

    if-ge v1, v5, :cond_5c

    const-string v0, "008_38-52"

    return-object v0

    :cond_5c
    const/16 v5, 0x4c

    if-ge v1, v5, :cond_5d

    const-string v0, "008_53-75"

    return-object v0

    :cond_5d
    const/16 v5, 0x9

    if-ne v0, v5, :cond_66

    if-ge v1, v13, :cond_5e

    const-string v0, "009_1-18"

    return-object v0

    :cond_5e
    const/16 v5, 0x21

    if-ge v1, v5, :cond_5f

    const-string v0, "009_19-32"

    return-object v0

    :cond_5f
    const/16 v5, 0x2a

    if-ge v1, v5, :cond_60

    const-string v0, "009_33-41"

    return-object v0

    :cond_60
    const/16 v5, 0x3c

    if-ge v1, v5, :cond_61

    const-string v0, "009_42-59"

    return-object v0

    :cond_61
    const/16 v5, 0x47

    if-ge v1, v5, :cond_62

    const-string v0, "009_60-70"

    return-object v0

    :cond_62
    const/16 v5, 0x54

    if-ge v1, v5, :cond_63

    const-string v0, "009_71-83"

    return-object v0

    :cond_63
    const/16 v5, 0x65

    if-ge v1, v5, :cond_64

    const-string v0, "009_84-100"

    return-object v0

    :cond_64
    if-ge v1, v4, :cond_65

    const-string v0, "009_101-111"

    return-object v0

    :cond_65
    const/16 v5, 0x82

    if-ge v1, v5, :cond_66

    const-string v0, "009_112-129"

    return-object v0

    :cond_66
    const/16 v5, 0xa

    if-ne v0, v5, :cond_6a

    const/16 v5, 0x18

    if-ge v1, v5, :cond_67

    const-string v0, "010_1-23"

    return-object v0

    :cond_67
    const/16 v5, 0x3b

    if-ge v1, v5, :cond_68

    const-string v0, "010_24-58"

    return-object v0

    :cond_68
    const/16 v5, 0x5d

    if-ge v1, v5, :cond_69

    const-string v0, "010_59-92"

    return-object v0

    :cond_69
    const/16 v5, 0x6e

    if-ge v1, v5, :cond_6a

    const-string v0, "010_93-109"

    return-object v0

    :cond_6a
    if-ne v0, v3, :cond_70

    if-ge v1, v6, :cond_6b

    const-string v0, "011_1-17"

    return-object v0

    :cond_6b
    if-ge v1, v7, :cond_6c

    const-string v0, "011_18-35"

    return-object v0

    :cond_6c
    const/16 v5, 0x3d

    if-ge v1, v5, :cond_6d

    const-string v0, "011_36-60"

    return-object v0

    :cond_6d
    const/16 v5, 0x57

    if-ge v1, v5, :cond_6e

    const-string v0, "011_61-86"

    return-object v0

    :cond_6e
    const/16 v5, 0x69

    if-ge v1, v5, :cond_6f

    const-string v0, "011_87-104"

    return-object v0

    :cond_6f
    const/16 v5, 0x7c

    if-ge v1, v5, :cond_70

    const-string v0, "011_105-123"

    return-object v0

    :cond_70
    const/16 v5, 0xc

    if-ne v0, v5, :cond_75

    const/16 v5, 0x16

    if-ge v1, v5, :cond_71

    const-string v0, "012_1-21"

    return-object v0

    :cond_71
    const/16 v5, 0x2a

    if-ge v1, v5, :cond_72

    const-string v0, "012_22-41"

    return-object v0

    :cond_72
    const/16 v5, 0x3a

    if-ge v1, v5, :cond_73

    const-string v0, "012_42-57"

    return-object v0

    :cond_73
    const/16 v5, 0x65

    if-ge v1, v5, :cond_74

    const-string v0, "012_58-100"

    return-object v0

    :cond_74
    if-ge v1, v4, :cond_75

    const-string v0, "012_101-111"

    return-object v0

    :cond_75
    const/16 v5, 0xd

    const/16 v3, 0x1e

    const/16 v12, 0x11

    if-ne v0, v5, :cond_78

    if-ge v1, v12, :cond_76

    const-string v0, "013_1-16"

    return-object v0

    :cond_76
    if-ge v1, v3, :cond_77

    const-string v0, "013_17-29"

    return-object v0

    :cond_77
    if-ge v1, v8, :cond_78

    const-string v0, "013_30-43"

    return-object v0

    :cond_78
    const/16 v5, 0xe

    if-ne v0, v5, :cond_7b

    if-ge v1, v15, :cond_79

    const-string v0, "014_1-19"

    return-object v0

    :cond_79
    if-ge v1, v10, :cond_7a

    const-string v0, "014_20-34"

    return-object v0

    :cond_7a
    const/16 v5, 0x35

    if-ge v1, v5, :cond_7b

    const-string v0, "014_35-52"

    return-object v0

    :cond_7b
    const/16 v5, 0xf

    if-ne v0, v5, :cond_7d

    if-ge v1, v11, :cond_7c

    const-string v0, "015_1-38"

    return-object v0

    :cond_7c
    const/16 v5, 0x64

    if-ge v1, v5, :cond_7d

    const-string v0, "015_39-99"

    return-object v0

    :cond_7d
    const/16 v5, 0x10

    if-ne v0, v5, :cond_83

    const/16 v5, 0x1c

    if-ge v1, v5, :cond_7e

    const-string v0, "016_1-27"

    return-object v0

    :cond_7e
    const/16 v5, 0x2d

    if-ge v1, v5, :cond_7f

    const-string v0, "016_28-44"

    return-object v0

    :cond_7f
    const/16 v5, 0x43

    if-ge v1, v5, :cond_80

    const-string v0, "016_45-66"

    return-object v0

    :cond_80
    const/16 v5, 0x54

    if-ge v1, v5, :cond_81

    const-string v0, "016_67-83"

    return-object v0

    :cond_81
    const/16 v5, 0x62

    if-ge v1, v5, :cond_82

    const-string v0, "016_84-97"

    return-object v0

    :cond_82
    const/16 v5, 0x81

    if-ge v1, v5, :cond_83

    const-string v0, "016_98-128"

    return-object v0

    :cond_83
    if-ne v0, v12, :cond_88

    const/16 v5, 0x1a

    if-ge v1, v5, :cond_84

    const-string v0, "017_1-25"

    return-object v0

    :cond_84
    const/16 v5, 0x2d

    if-ge v1, v5, :cond_85

    const-string v0, "017_26-44"

    return-object v0

    :cond_85
    const/16 v5, 0x3c

    if-ge v1, v5, :cond_86

    const-string v0, "017_45-59"

    return-object v0

    :cond_86
    const/16 v5, 0x4e

    if-ge v1, v5, :cond_87

    const-string v0, "017_60-77"

    return-object v0

    :cond_87
    if-ge v1, v4, :cond_88

    const-string v0, "017_78-111"

    return-object v0

    :cond_88
    if-ne v0, v6, :cond_8d

    const/16 v5, 0x15

    if-ge v1, v5, :cond_89

    const-string v0, "018_1-20"

    return-object v0

    :cond_89
    if-ge v1, v10, :cond_8a

    const-string v0, "018_21-34"

    return-object v0

    :cond_8a
    const/16 v5, 0x3c

    if-ge v1, v5, :cond_8b

    const-string v0, "018_35-59"

    return-object v0

    :cond_8b
    const/16 v5, 0x53

    if-ge v1, v5, :cond_8c

    const-string v0, "018_60-82"

    return-object v0

    :cond_8c
    const/16 v5, 0x6f

    if-ge v1, v5, :cond_8d

    const-string v0, "018_83-110"

    return-object v0

    :cond_8d
    if-ne v0, v13, :cond_91

    if-ge v1, v2, :cond_8e

    const-string v0, "019_1-26"

    return-object v0

    :cond_8e
    const/16 v5, 0x30

    if-ge v1, v5, :cond_8f

    const-string v0, "019_27-47"

    return-object v0

    :cond_8f
    const/16 v5, 0x44

    if-ge v1, v5, :cond_90

    const-string v0, "019_48-67"

    return-object v0

    :cond_90
    const/16 v5, 0x63

    if-ge v1, v5, :cond_91

    const-string v0, "019_68-98"

    return-object v0

    :cond_91
    if-ne v0, v15, :cond_96

    if-ge v1, v7, :cond_92

    const-string v0, "020_1-35"

    return-object v0

    :cond_92
    const/16 v5, 0x38

    if-ge v1, v5, :cond_93

    const-string v0, "020_36-55"

    return-object v0

    :cond_93
    const/16 v5, 0x50

    if-ge v1, v5, :cond_94

    const-string v0, "020_56-79"

    return-object v0

    :cond_94
    const/16 v5, 0x73

    if-ge v1, v5, :cond_95

    const-string v0, "020_80-114"

    return-object v0

    :cond_95
    const/16 v5, 0x88

    if-ge v1, v5, :cond_96

    const-string v0, "020_115-135"

    return-object v0

    :cond_96
    const/16 v5, 0x15

    if-ne v0, v5, :cond_9a

    const/16 v5, 0x17

    if-ge v1, v5, :cond_97

    const-string v0, "021_1-22"

    return-object v0

    :cond_97
    const/16 v5, 0x33

    if-ge v1, v5, :cond_98

    const-string v0, "021_23-50"

    return-object v0

    :cond_98
    const/16 v5, 0x51

    if-ge v1, v5, :cond_99

    const-string v0, "021_51-80"

    return-object v0

    :cond_99
    const/16 v5, 0x71

    if-ge v1, v5, :cond_9a

    const-string v0, "021_81-112"

    return-object v0

    :cond_9a
    const/16 v5, 0x16

    if-ne v0, v5, :cond_9f

    if-ge v1, v12, :cond_9b

    const-string v0, "022_1-16"

    return-object v0

    :cond_9b
    if-ge v1, v14, :cond_9c

    const-string v0, "022_17-37"

    return-object v0

    :cond_9c
    const/16 v5, 0x34

    if-ge v1, v5, :cond_9d

    const-string v0, "022_38-51"

    return-object v0

    :cond_9d
    const/16 v5, 0x41

    if-ge v1, v5, :cond_9e

    const-string v0, "022_52-64"

    return-object v0

    :cond_9e
    const/16 v5, 0x4f

    if-ge v1, v5, :cond_9f

    const-string v0, "022_65-78"

    return-object v0

    :cond_9f
    const/16 v5, 0x17

    if-ne v0, v5, :cond_a3

    if-ge v1, v3, :cond_a0

    const-string v0, "023_1-29"

    return-object v0

    :cond_a0
    const/16 v5, 0x3f

    if-ge v1, v5, :cond_a1

    const-string v0, "023_30-62"

    return-object v0

    :cond_a1
    const/16 v5, 0x54

    if-ge v1, v5, :cond_a2

    const-string v0, "023_63-83"

    return-object v0

    :cond_a2
    const/16 v5, 0x77

    if-ge v1, v5, :cond_a3

    const-string v0, "023_84-118"

    return-object v0

    :cond_a3
    const/16 v5, 0x18

    if-ne v0, v5, :cond_a8

    if-ge v1, v15, :cond_a4

    const-string v0, "024_1-19"

    return-object v0

    :cond_a4
    const/16 v5, 0x20

    if-ge v1, v5, :cond_a5

    const-string v0, "024_20-31"

    return-object v0

    :cond_a5
    if-ge v1, v14, :cond_a6

    const-string v0, "024_32-37"

    return-object v0

    :cond_a6
    const/16 v5, 0x35

    if-ge v1, v5, :cond_a7

    const-string v0, "024_38-52"

    return-object v0

    :cond_a7
    const/16 v5, 0x41

    if-ge v1, v5, :cond_a8

    const-string v0, "024_53-64"

    return-object v0

    :cond_a8
    if-ne v0, v9, :cond_ac

    if-ge v1, v12, :cond_a9

    const-string v0, "025_1-16"

    return-object v0

    :cond_a9
    if-ge v1, v10, :cond_aa

    const-string v0, "025_17-34"

    return-object v0

    :cond_aa
    const/16 v5, 0x3f

    if-ge v1, v5, :cond_ab

    const-string v0, "025_35-62"

    return-object v0

    :cond_ab
    const/16 v5, 0x4e

    if-ge v1, v5, :cond_ac

    const-string v0, "025_63-77"

    return-object v0

    :cond_ac
    const/16 v5, 0x1a

    if-ne v0, v5, :cond_b0

    const/16 v5, 0x34

    if-ge v1, v5, :cond_ad

    const-string v0, "026_1-51"

    return-object v0

    :cond_ad
    const/16 v5, 0x7b

    if-ge v1, v5, :cond_ae

    const-string v0, "026_52-122"

    return-object v0

    :cond_ae
    const/16 v5, 0xca

    if-ge v1, v5, :cond_af

    const-string v0, "026_123-201"

    return-object v0

    :cond_af
    const/16 v5, 0xe4

    if-ge v1, v5, :cond_b0

    const-string v0, "026_202-227"

    return-object v0

    :cond_b0
    if-ne v0, v2, :cond_b4

    if-ge v1, v15, :cond_b1

    const-string v0, "027_1-19"

    return-object v0

    :cond_b1
    const/16 v5, 0x2d

    if-ge v1, v5, :cond_b2

    const-string v0, "027_20-44"

    return-object v0

    :cond_b2
    const/16 v5, 0x41

    if-ge v1, v5, :cond_b3

    const-string v0, "027_45-64"

    return-object v0

    :cond_b3
    const/16 v5, 0x5e

    if-ge v1, v5, :cond_b4

    const-string v0, "027_65-93"

    return-object v0

    :cond_b4
    const/16 v5, 0x1c

    if-ne v0, v5, :cond_b9

    const/16 v5, 0x1d

    if-ge v1, v5, :cond_b5

    const-string v0, "028_1-28"

    return-object v0

    :cond_b5
    const/16 v5, 0x30

    if-ge v1, v5, :cond_b6

    const-string v0, "028_29-47"

    return-object v0

    :cond_b6
    const/16 v5, 0x38

    if-ge v1, v5, :cond_b7

    const-string v0, "028_48-55"

    return-object v0

    :cond_b7
    const/16 v5, 0x4c

    if-ge v1, v5, :cond_b8

    const-string v0, "028_56-75"

    return-object v0

    :cond_b8
    const/16 v5, 0x59

    if-ge v1, v5, :cond_b9

    const-string v0, "028_76-88"

    return-object v0

    :cond_b9
    const/16 v5, 0x1d

    if-ne v0, v5, :cond_bc

    const/16 v5, 0x1f

    if-ge v1, v5, :cond_ba

    const-string v0, "029_1-30"

    return-object v0

    :cond_ba
    const/16 v5, 0x32

    if-ge v1, v5, :cond_bb

    const-string v0, "029_31-49"

    return-object v0

    :cond_bb
    const/16 v5, 0x46

    if-ge v1, v5, :cond_bc

    const-string v0, "029_50-69"

    return-object v0

    :cond_bc
    if-ne v0, v3, :cond_bf

    if-ge v1, v9, :cond_bd

    const-string v0, "030_1-24"

    return-object v0

    :cond_bd
    const/16 v5, 0x28

    if-ge v1, v5, :cond_be

    const-string v0, "030_25-39"

    return-object v0

    :cond_be
    const/16 v5, 0x3d

    if-ge v1, v5, :cond_bf

    const-string v0, "030_40-60"

    return-object v0

    :cond_bf
    const/16 v5, 0x1f

    if-ne v0, v5, :cond_c1

    if-ge v1, v15, :cond_c0

    const-string v0, "031_1-19"

    return-object v0

    :cond_c0
    if-ge v1, v10, :cond_c1

    const-string v0, "031_20-34"

    return-object v0

    :cond_c1
    const/16 v5, 0x21

    if-ne v0, v5, :cond_c6

    const/16 v5, 0xe

    if-ge v1, v5, :cond_c2

    const-string v0, "033_1-13"

    return-object v0

    :cond_c2
    const/16 v5, 0x20

    if-ge v1, v5, :cond_c3

    const-string v0, "033_14-31"

    return-object v0

    :cond_c3
    const/16 v5, 0x28

    if-ge v1, v5, :cond_c4

    const-string v0, "033_32-39"

    return-object v0

    :cond_c4
    const/16 v5, 0x36

    if-ge v1, v5, :cond_c5

    const-string v0, "033_40-53"

    return-object v0

    :cond_c5
    const/16 v5, 0x4a

    if-ge v1, v5, :cond_c6

    const-string v0, "033_54-73"

    return-object v0

    :cond_c6
    const/16 v5, 0x22

    if-ne v0, v5, :cond_c9

    if-ge v1, v15, :cond_c7

    const-string v0, "034_1-19"

    return-object v0

    :cond_c7
    const/16 v5, 0x22

    if-ge v1, v5, :cond_c8

    const-string v0, "034_20-33"

    return-object v0

    :cond_c8
    const/16 v5, 0x37

    if-ge v1, v5, :cond_c9

    const-string v0, "034_34-54"

    return-object v0

    :cond_c9
    if-ne v0, v10, :cond_cb

    if-ge v1, v2, :cond_ca

    const-string v0, "035_1-26"

    return-object v0

    :cond_ca
    const/16 v2, 0x2e

    if-ge v1, v2, :cond_cb

    const-string v0, "035_27-45"

    return-object v0

    :cond_cb
    if-ne v0, v7, :cond_ce

    if-ge v1, v7, :cond_cc

    const-string v0, "036_1-35"

    return-object v0

    :cond_cc
    const/16 v2, 0x3e

    if-ge v1, v2, :cond_cd

    const-string v0, "036_36-61"

    return-object v0

    :cond_cd
    const/16 v2, 0x54

    if-ge v1, v2, :cond_ce

    const-string v0, "036_62-83"

    return-object v0

    :cond_ce
    const/16 v2, 0x25

    if-ne v0, v2, :cond_d1

    const/16 v2, 0x37

    if-ge v1, v2, :cond_cf

    const-string v0, "037_1-54"

    return-object v0

    :cond_cf
    if-ge v1, v4, :cond_d0

    const-string v0, "037_55-111"

    return-object v0

    :cond_d0
    const/16 v2, 0xb7

    if-ge v1, v2, :cond_d1

    const-string v0, "037_112-182"

    return-object v0

    :cond_d1
    if-ne v0, v14, :cond_d4

    if-ge v1, v3, :cond_d2

    const-string v0, "038_1-29"

    return-object v0

    :cond_d2
    if-ge v1, v8, :cond_d3

    const-string v0, "038_30-43"

    return-object v0

    :cond_d3
    const/16 v2, 0x59

    if-ge v1, v2, :cond_d4

    const-string v0, "038_44-88"

    return-object v0

    :cond_d4
    if-ne v0, v11, :cond_da

    const/16 v2, 0x9

    if-ge v1, v2, :cond_d5

    const-string v0, "039_1-8"

    return-object v0

    :cond_d5
    const/16 v2, 0x17

    if-ge v1, v2, :cond_d6

    const-string v0, "039_9-22"

    return-object v0

    :cond_d6
    if-ge v1, v7, :cond_d7

    const-string v0, "039_23-35"

    return-object v0

    :cond_d7
    const/16 v2, 0x31

    if-ge v1, v2, :cond_d8

    const-string v0, "039_36-48"

    return-object v0

    :cond_d8
    const/16 v2, 0x42

    if-ge v1, v2, :cond_d9

    const-string v0, "039_49-65"

    return-object v0

    :cond_d9
    const/16 v2, 0x4c

    if-ge v1, v2, :cond_da

    const-string v0, "039_66-75"

    return-object v0

    :cond_da
    const/16 v2, 0x28

    if-ne v0, v2, :cond_de

    const/16 v2, 0xf

    if-ge v1, v2, :cond_db

    const-string v0, "040_1-14"

    return-object v0

    :cond_db
    const/16 v2, 0x2f

    if-ge v1, v2, :cond_dc

    const-string v0, "040_15-46"

    return-object v0

    :cond_dc
    const/16 v2, 0x3f

    if-ge v1, v2, :cond_dd

    const-string v0, "040_47-62"

    return-object v0

    :cond_dd
    const/16 v2, 0x56

    if-ge v1, v2, :cond_de

    const-string v0, "040_63-85"

    return-object v0

    :cond_de
    const/16 v2, 0x29

    if-ne v0, v2, :cond_e0

    const/16 v2, 0x20

    if-ge v1, v2, :cond_df

    const-string v0, "041_1-31"

    return-object v0

    :cond_df
    const/16 v2, 0x37

    if-ge v1, v2, :cond_e0

    const-string v0, "041_32-54"

    return-object v0

    :cond_e0
    const/16 v2, 0x2a

    if-ne v0, v2, :cond_e3

    if-ge v1, v13, :cond_e1

    const-string v0, "042_1-18"

    return-object v0

    :cond_e1
    if-ge v1, v14, :cond_e2

    const-string v0, "042_19-37"

    return-object v0

    :cond_e2
    const/16 v2, 0x36

    if-ge v1, v2, :cond_e3

    const-string v0, "042_38-53"

    return-object v0

    :cond_e3
    const/16 v2, 0x2b

    if-ne v0, v2, :cond_e6

    const/16 v2, 0x21

    if-ge v1, v2, :cond_e4

    const-string v0, "043_1-32"

    return-object v0

    :cond_e4
    const/16 v2, 0x3c

    if-ge v1, v2, :cond_e5

    const-string v0, "043_33-59"

    return-object v0

    :cond_e5
    const/16 v2, 0x5a

    if-ge v1, v2, :cond_e6

    const-string v0, "043_60-89"

    return-object v0

    :cond_e6
    const/16 v2, 0x2e

    if-ne v0, v2, :cond_e8

    if-ge v1, v12, :cond_e7

    const-string v0, "046_1-16"

    return-object v0

    :cond_e7
    if-ge v1, v7, :cond_e8

    const-string v0, "046_17-35"

    return-object v0

    :cond_e8
    const/16 v2, 0x2f

    if-ne v0, v2, :cond_ea

    if-ge v1, v15, :cond_e9

    const-string v0, "047_1-19"

    return-object v0

    :cond_e9
    if-ge v1, v11, :cond_ea

    const-string v0, "047_20-38"

    return-object v0

    :cond_ea
    const/16 v2, 0x30

    if-ne v0, v2, :cond_ec

    const/16 v2, 0x1a

    if-ge v1, v2, :cond_eb

    const-string v0, "048_1-25"

    return-object v0

    :cond_eb
    if-ge v1, v3, :cond_ec

    const-string v0, "048_26-29"

    return-object v0

    :cond_ec
    const/16 v2, 0x33

    if-ne v0, v2, :cond_ee

    if-ge v1, v14, :cond_ed

    const-string v0, "051_1-37"

    return-object v0

    :cond_ed
    const/16 v2, 0x3d

    if-ge v1, v2, :cond_ee

    const-string v0, "051_38-60"

    return-object v0

    :cond_ee
    const/16 v2, 0x39

    if-ne v0, v2, :cond_f0

    if-ge v1, v12, :cond_ef

    const-string v0, "057_1-16"

    return-object v0

    :cond_ef
    if-ge v1, v3, :cond_f0

    const-string v0, "057_17-29"

    return-object v0

    :cond_f0
    const/16 v2, 0x3b

    if-ne v0, v2, :cond_f2

    const/16 v0, 0xb

    if-ge v1, v0, :cond_f1

    const-string v0, "059_1-10"

    return-object v0

    :cond_f1
    if-ge v1, v9, :cond_f2

    const-string v0, "059_11-24"

    return-object v0

    :cond_f2
    const-string v0, "myLogs"

    const-string v1, " TAFSIR_NEW NAME SIMPLE!!!!!!!!!!!!!!!!!!!!!! "

    .line 1683
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SIMPLE"

    return-object v0
.end method


# virtual methods
.method deleteBadFiles(Ljava/io/File;)V
    .locals 5

    .line 58
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 59
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 60
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 61
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ling/galgaev/quran/common/PlayQuran_Constant;->getSampleRate(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x7d00

    if-ge v3, v4, :cond_0

    .line 63
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public findBadSampleRate()V
    .locals 5

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 41
    :goto_0
    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Constant;->CHTECposReconverted:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 42
    aget v2, v2, v1

    .line 43
    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0334b1

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 44
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, -0x1

    aget-object v2, v3, v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 47
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 48
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 49
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0415\u0441\u0442\u044c \u043f\u0430\u043f\u043a\u0430 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "myLogs"

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0, v3}, Ling/galgaev/quran/common/PlayQuran_Constant;->deleteBadFiles(Ljava/io/File;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getChtecIndex(ZLjava/lang/String;)I
    .locals 7

    if-eqz p1, :cond_0

    .line 163
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values_bezinterval:[Ljava/lang/String;

    goto :goto_0

    .line 165
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values:[Ljava/lang/String;

    .line 168
    :goto_0
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0418\u0429\u0423  \u0447\u0442\u0435\u0446\u0430 \u0441\u0440\u0435\u0434\u0438 \u043a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_1
    if-ge v1, v0, :cond_2

    aget-object v3, p1, v1

    .line 170
    sget-object v4, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " \u0447\u0442\u0435\u0446 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u043d\u0443\u0436\u0435\u043d "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 174
    sget-object p2, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u0410\u0428\u0415\u041b \u0422\u0430\u043a\u043e\u0433\u043e \u0447\u0442\u0435\u0446\u0430"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 180
    :cond_2
    :goto_2
    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    if-le v2, p1, :cond_3

    const/4 p1, -0x1

    return p1

    :cond_3
    return v2
.end method

.method public getImyaChteca(ZI)Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const-string p1, ""

    return-object p1

    .line 191
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p1, :cond_1

    const p1, 0x7f0334ae

    goto :goto_0

    :cond_1
    const p1, 0x7f0334af

    :goto_0
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 192
    aget-object p1, p1, p2

    return-object p1
.end method

.method getSampleRate(Ljava/lang/String;)I
    .locals 3

    .line 78
    new-instance v0, Landroid/media/MediaExtractor;

    invoke-direct {v0}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v1, 0x0

    .line 81
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 84
    invoke-virtual {v0, v1}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v0

    const-string v2, "bitrate"

    .line 86
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    const-string v2, "sample-rate"

    .line 87
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0427\u0430\u0441\u0442\u043e\u0442\u0430 \u0434\u0438\u0441\u043a\u0440\u0435\u0442\u0438\u0437\u0430\u0446\u0438\u0438 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "myLogs"

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :catch_0
    move-exception p1

    .line 93
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v1

    :catch_1
    move-exception p1

    .line 90
    invoke-virtual {p1}, Ljava/lang/NullPointerException;->printStackTrace()V

    return v1
.end method

.method public juze_number(II)I
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x1d

    if-ge v1, v2, :cond_12

    const/16 v2, 0x4d

    if-le p1, v2, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_c

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v2, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    const/16 v5, 0xfc

    if-le p2, v5, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    and-int/2addr v4, v5

    if-eqz v4, :cond_3

    const/4 v0, 0x3

    goto/16 :goto_c

    :cond_3
    const/4 v4, 0x4

    if-ne p1, v4, :cond_4

    const/4 v4, 0x1

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    :goto_3
    const/16 v5, 0x93

    if-le p2, v5, :cond_5

    const/4 v5, 0x1

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    :goto_4
    and-int/2addr v4, v5

    if-eqz v4, :cond_6

    const/4 v0, 0x6

    goto/16 :goto_c

    .line 261
    :cond_6
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Constant;->oshiblis_mp3_Juze(II)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_7

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u0435\u043f\u0440\u0430\u0432\u0438\u043b\u044c\u043d\u043e \u041d\u0430\u0440\u0435\u0437\u0430\u043b\u0438 \u041c\u041f3 \u0424\u0430\u0439\u043b \u043d\u0435 \u0442\u043e\u0442 \u0434\u0436\u0443\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v4

    goto :goto_c

    .line 269
    :cond_7
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget-object v5, Ling/galgaev/quran/common/PlayQuran_Constant;->adrJuzAr:[I

    aget v5, v5, v1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v4

    .line 270
    aget v4, v4, v0

    .line 272
    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Constant;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget-object v6, Ling/galgaev/quran/common/PlayQuran_Constant;->adrJuzAr:[I

    add-int/lit8 v7, v1, 0x1

    aget v6, v6, v7

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v5

    .line 273
    aget v6, v5, v0

    if-le p1, v4, :cond_8

    const/4 v8, 0x1

    goto :goto_5

    :cond_8
    const/4 v8, 0x0

    :goto_5
    if-le p1, v6, :cond_9

    const/4 v9, 0x1

    goto :goto_6

    :cond_9
    const/4 v9, 0x0

    :goto_6
    and-int/2addr v8, v9

    if-eqz v8, :cond_a

    goto :goto_b

    :cond_a
    if-lt p1, v4, :cond_b

    const/4 v8, 0x1

    goto :goto_7

    :cond_b
    const/4 v8, 0x0

    :goto_7
    if-ge p1, v6, :cond_c

    const/4 v9, 0x1

    goto :goto_8

    :cond_c
    const/4 v9, 0x0

    :goto_8
    and-int/2addr v8, v9

    if-eqz v8, :cond_e

    :cond_d
    move v0, v7

    goto :goto_c

    .line 284
    :cond_e
    aget v5, v5, v3

    if-lt p1, v4, :cond_f

    const/4 v4, 0x1

    goto :goto_9

    :cond_f
    const/4 v4, 0x0

    :goto_9
    if-ne p1, v6, :cond_10

    goto :goto_a

    :cond_10
    const/4 v3, 0x0

    :goto_a
    and-int/2addr v3, v4

    if-eqz v3, :cond_11

    if-lt p2, v5, :cond_d

    add-int/lit8 v0, v1, 0x2

    goto :goto_c

    :cond_11
    :goto_b
    move v1, v7

    goto/16 :goto_0

    :cond_12
    :goto_c
    return v0
.end method

.method public oshiblis_mp3_Juze(II)I
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p1, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x5c

    if-ne p2, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    and-int/2addr v2, v3

    if-eqz v2, :cond_2

    const/4 p1, 0x4

    return p1

    :cond_2
    const/4 v2, 0x5

    if-ne p1, v2, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    :goto_2
    const/16 v3, 0x52

    if-ne p2, v3, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    and-int/2addr v2, v3

    if-eqz v2, :cond_5

    const/4 p1, 0x6

    return p1

    :cond_5
    const/16 v2, 0x9

    if-ne p1, v2, :cond_6

    const/4 v2, 0x1

    goto :goto_4

    :cond_6
    const/4 v2, 0x0

    :goto_4
    const/16 v3, 0x5d

    if-ne p2, v3, :cond_7

    const/4 v3, 0x1

    goto :goto_5

    :cond_7
    const/4 v3, 0x0

    :goto_5
    and-int/2addr v2, v3

    if-eqz v2, :cond_8

    const/16 p1, 0xa

    return p1

    :cond_8
    const/16 v2, 0x2d

    if-ne p1, v2, :cond_9

    const/4 p1, 0x1

    goto :goto_6

    :cond_9
    const/4 p1, 0x0

    :goto_6
    const/16 v2, 0x20

    if-le p2, v2, :cond_a

    goto :goto_7

    :cond_a
    const/4 v0, 0x0

    :goto_7
    and-int/2addr p1, v0

    if-eqz p1, :cond_b

    const/16 p1, 0x1a

    return p1

    :cond_b
    const/4 p1, -0x1

    return p1
.end method

.method public tafsirFile_number(II)Ljava/lang/String;
    .locals 16

    move/from16 v0, p1

    move/from16 v1, p2

    const/16 v2, 0x18

    const/4 v3, 0x2

    if-ne v0, v3, :cond_18

    const/16 v3, 0xc

    if-ge v1, v3, :cond_0

    const-string v0, "002_001-011"

    return-object v0

    :cond_0
    if-ge v1, v2, :cond_1

    const-string v0, "002_012-023"

    return-object v0

    :cond_1
    const/16 v3, 0x21

    if-ge v1, v3, :cond_2

    const-string v0, "002_024-032"

    return-object v0

    :cond_2
    const/16 v3, 0x2f

    if-ge v1, v3, :cond_3

    const-string v0, "002_033-046"

    return-object v0

    :cond_3
    const/16 v3, 0x4a

    if-ge v1, v3, :cond_4

    const-string v0, "002_047-073"

    return-object v0

    :cond_4
    const/16 v3, 0x58

    if-ge v1, v3, :cond_5

    const-string v0, "002_074-087"

    return-object v0

    :cond_5
    const/16 v3, 0x69

    if-ge v1, v3, :cond_6

    const-string v0, "002_088-104"

    return-object v0

    :cond_6
    const/16 v3, 0x78

    if-ge v1, v3, :cond_7

    const-string v0, "002_105-119"

    return-object v0

    :cond_7
    const/16 v3, 0x88

    if-ge v1, v3, :cond_8

    const-string v0, "002_120-135"

    return-object v0

    :cond_8
    const/16 v3, 0x8e

    if-ge v1, v3, :cond_9

    const-string v0, "002_136-141"

    return-object v0

    :cond_9
    const/16 v3, 0x94

    if-ge v1, v3, :cond_a

    const-string v0, "002_142-147"

    return-object v0

    :cond_a
    const/16 v3, 0x9d

    if-ge v1, v3, :cond_b

    const-string v0, "002_148-156"

    return-object v0

    :cond_b
    const/16 v3, 0xa5

    if-ge v1, v3, :cond_c

    const-string v0, "002_157-164"

    return-object v0

    :cond_c
    const/16 v3, 0xb0

    if-ge v1, v3, :cond_d

    const-string v0, "002_165-175"

    return-object v0

    :cond_d
    const/16 v3, 0xb7

    if-ge v1, v3, :cond_e

    const-string v0, "002_176-182"

    return-object v0

    :cond_e
    const/16 v3, 0xc3

    if-ge v1, v3, :cond_f

    const-string v0, "002_183-194"

    return-object v0

    :cond_f
    const/16 v3, 0xc8

    if-ge v1, v3, :cond_10

    const-string v0, "002_194-199"

    return-object v0

    :cond_10
    const/16 v3, 0xd5

    if-ge v1, v3, :cond_11

    const-string v0, "002_200-212"

    return-object v0

    :cond_11
    const/16 v3, 0xdc

    if-ge v1, v3, :cond_12

    const-string v0, "002_213-219"

    return-object v0

    :cond_12
    const/16 v3, 0xe5

    if-ge v1, v3, :cond_13

    const-string v0, "002_220-228"

    return-object v0

    :cond_13
    const/16 v3, 0xed

    if-ge v1, v3, :cond_14

    const-string v0, "002_229-236"

    return-object v0

    :cond_14
    const/16 v3, 0xfd

    if-ge v1, v3, :cond_15

    const-string v0, "002_237-252"

    return-object v0

    :cond_15
    const/16 v3, 0x104

    if-ge v1, v3, :cond_16

    const-string v0, "002_253-259"

    return-object v0

    :cond_16
    const/16 v3, 0x112

    if-ge v1, v3, :cond_17

    const-string v0, "002_260-273"

    return-object v0

    :cond_17
    const/16 v3, 0x11f

    if-ge v1, v3, :cond_18

    const-string v0, "002_274-286"

    return-object v0

    :cond_18
    const/4 v3, 0x3

    const/16 v4, 0x1a

    const/16 v5, 0x37

    if-ne v0, v3, :cond_21

    if-ge v1, v4, :cond_19

    const-string v0, "003_001-025"

    return-object v0

    :cond_19
    if-ge v1, v5, :cond_1a

    const-string v0, "003_026-054"

    return-object v0

    :cond_1a
    const/16 v3, 0x53

    if-ge v1, v3, :cond_1b

    const-string v0, "003_055-082"

    return-object v0

    :cond_1b
    const/16 v3, 0x71

    if-ge v1, v3, :cond_1c

    const-string v0, "003_083-112"

    return-object v0

    :cond_1c
    const/16 v3, 0x87

    if-ge v1, v3, :cond_1d

    const-string v0, "003_112-134"

    return-object v0

    :cond_1d
    const/16 v3, 0x99

    if-ge v1, v3, :cond_1e

    const-string v0, "003_134-152"

    return-object v0

    :cond_1e
    const/16 v3, 0xa6

    if-ge v1, v3, :cond_1f

    const-string v0, "003_153-165"

    return-object v0

    :cond_1f
    const/16 v3, 0xb9

    if-ge v1, v3, :cond_20

    const-string v0, "003_166-184"

    return-object v0

    :cond_20
    const/16 v3, 0xc9

    if-ge v1, v3, :cond_21

    const-string v0, "003_185-200"

    return-object v0

    :cond_21
    const/4 v3, 0x4

    const/16 v6, 0x70

    if-ne v0, v3, :cond_30

    const/16 v3, 0xb

    if-ge v1, v3, :cond_22

    const-string v0, "004_001-010"

    return-object v0

    :cond_22
    const/16 v3, 0xd

    if-ge v1, v3, :cond_23

    const-string v0, "004_011-012"

    return-object v0

    :cond_23
    if-ge v1, v2, :cond_24

    const-string v0, "004_013-023"

    return-object v0

    :cond_24
    const/16 v3, 0x23

    if-ge v1, v3, :cond_25

    const-string v0, "004_024-034"

    return-object v0

    :cond_25
    const/16 v3, 0x2d

    if-ge v1, v3, :cond_26

    const-string v0, "004_035-044"

    return-object v0

    :cond_26
    const/16 v3, 0x3f

    if-ge v1, v3, :cond_27

    const-string v0, "004_045-062"

    return-object v0

    :cond_27
    const/16 v3, 0x4c

    if-ge v1, v3, :cond_28

    const-string v0, "004_063-075"

    return-object v0

    :cond_28
    const/16 v3, 0x54

    if-ge v1, v3, :cond_29

    const-string v0, "004_076-083"

    return-object v0

    :cond_29
    const/16 v3, 0x5e

    if-ge v1, v3, :cond_2a

    const-string v0, "004_084-093"

    return-object v0

    :cond_2a
    const/16 v3, 0x66

    if-ge v1, v3, :cond_2b

    const-string v0, "004_094-101"

    return-object v0

    :cond_2b
    if-ge v1, v6, :cond_2c

    const-string v0, "004_102-111"

    return-object v0

    :cond_2c
    const/16 v3, 0x84

    if-ge v1, v3, :cond_2d

    const-string v0, "004_112-132"

    return-object v0

    :cond_2d
    const/16 v3, 0x90

    if-ge v1, v3, :cond_2e

    const-string v0, "004_133-143"

    return-object v0

    :cond_2e
    const/16 v3, 0xa3

    if-ge v1, v3, :cond_2f

    const-string v0, "004_144-162"

    return-object v0

    :cond_2f
    const/16 v3, 0xb1

    if-ge v1, v3, :cond_30

    const-string v0, "004_163-176"

    return-object v0

    :cond_30
    const/4 v3, 0x5

    const/16 v7, 0x20

    if-ne v0, v3, :cond_38

    const/4 v3, 0x5

    if-ge v1, v3, :cond_31

    const-string v0, "005_001-004"

    return-object v0

    :cond_31
    const/16 v3, 0xe

    if-ge v1, v3, :cond_32

    const-string v0, "005_005-013"

    return-object v0

    :cond_32
    if-ge v1, v7, :cond_33

    const-string v0, "005_014-031"

    return-object v0

    :cond_33
    const/16 v3, 0x31

    if-ge v1, v3, :cond_34

    const-string v0, "005_032-048"

    return-object v0

    :cond_34
    const/16 v3, 0x40

    if-ge v1, v3, :cond_35

    const-string v0, "005_049-063"

    return-object v0

    :cond_35
    const/16 v3, 0x55

    if-ge v1, v3, :cond_36

    const-string v0, "005_064-084"

    return-object v0

    :cond_36
    const/16 v3, 0x65

    if-ge v1, v3, :cond_37

    const-string v0, "005_085-100"

    return-object v0

    :cond_37
    const/16 v3, 0x79

    if-ge v1, v3, :cond_38

    const-string v0, "005_101-120"

    return-object v0

    :cond_38
    const/4 v3, 0x6

    const/16 v8, 0x14

    if-ne v0, v3, :cond_42

    if-ge v1, v8, :cond_39

    const-string v0, "006_001-019"

    return-object v0

    :cond_39
    const/16 v3, 0x2a

    if-ge v1, v3, :cond_3a

    const-string v0, "006_020-041"

    return-object v0

    :cond_3a
    const/16 v3, 0x3e

    if-ge v1, v3, :cond_3b

    const-string v0, "006_042-061"

    return-object v0

    :cond_3b
    const/16 v3, 0x52

    if-ge v1, v3, :cond_3c

    const-string v0, "006_062-081"

    return-object v0

    :cond_3c
    const/16 v3, 0x61

    if-ge v1, v3, :cond_3d

    const-string v0, "006_082-096"

    return-object v0

    :cond_3d
    const/16 v3, 0x6e

    if-ge v1, v3, :cond_3e

    const-string v0, "006_097-109"

    return-object v0

    :cond_3e
    const/16 v3, 0x7e

    if-ge v1, v3, :cond_3f

    const-string v0, "006_110-125"

    return-object v0

    :cond_3f
    const/16 v3, 0x8d

    if-ge v1, v3, :cond_40

    const-string v0, "006_126-140"

    return-object v0

    :cond_40
    const/16 v3, 0x97

    if-ge v1, v3, :cond_41

    const-string v0, "006_141-150"

    return-object v0

    :cond_41
    const/16 v3, 0xa6

    if-ge v1, v3, :cond_42

    const-string v0, "006_151-165"

    return-object v0

    :cond_42
    const/4 v3, 0x7

    const/16 v9, 0x2c

    if-ne v0, v3, :cond_4c

    const/16 v3, 0x1c

    if-ge v1, v3, :cond_43

    const-string v0, "007_001-027"

    return-object v0

    :cond_43
    if-ge v1, v9, :cond_44

    const-string v0, "007_028-043"

    return-object v0

    :cond_44
    const/16 v3, 0x3c

    if-ge v1, v3, :cond_45

    const-string v0, "007_044-059"

    return-object v0

    :cond_45
    const/16 v3, 0x50

    if-ge v1, v3, :cond_46

    const-string v0, "007_060-079"

    return-object v0

    :cond_46
    const/16 v3, 0x66

    if-ge v1, v3, :cond_47

    const-string v0, "007_080-101"

    return-object v0

    :cond_47
    const/16 v3, 0x88

    if-ge v1, v3, :cond_48

    const-string v0, "007_102-135"

    return-object v0

    :cond_48
    const/16 v3, 0x9a

    if-ge v1, v3, :cond_49

    const-string v0, "007_136-153"

    return-object v0

    :cond_49
    const/16 v3, 0xa9

    if-ge v1, v3, :cond_4a

    const-string v0, "007_154-168"

    return-object v0

    :cond_4a
    const/16 v3, 0xbc

    if-ge v1, v3, :cond_4b

    const-string v0, "007_169-187"

    return-object v0

    :cond_4b
    const/16 v3, 0xcf

    if-ge v1, v3, :cond_4c

    const-string v0, "007_188-206"

    return-object v0

    :cond_4c
    const/16 v3, 0x8

    const/16 v10, 0x29

    if-ne v0, v3, :cond_50

    if-ge v1, v2, :cond_4d

    const-string v0, "008_01-23"

    return-object v0

    :cond_4d
    if-ge v1, v10, :cond_4e

    const-string v0, "008_24-40"

    return-object v0

    :cond_4e
    const/16 v3, 0x3c

    if-ge v1, v3, :cond_4f

    const-string v0, "008_41-59"

    return-object v0

    :cond_4f
    const/16 v3, 0x4c

    if-ge v1, v3, :cond_50

    const-string v0, "008_60-75"

    return-object v0

    :cond_50
    const/16 v3, 0x9

    const/16 v11, 0x15

    if-ne v0, v3, :cond_58

    if-ge v1, v11, :cond_51

    const-string v0, "009_001-020"

    return-object v0

    :cond_51
    if-ge v1, v7, :cond_52

    const-string v0, "009_021-031"

    return-object v0

    :cond_52
    if-ge v1, v9, :cond_53

    const-string v0, "009_032-043"

    return-object v0

    :cond_53
    const/16 v3, 0x3e

    if-ge v1, v3, :cond_54

    const-string v0, "009_044-061"

    return-object v0

    :cond_54
    const/16 v3, 0x50

    if-ge v1, v3, :cond_55

    const-string v0, "009_062-079"

    return-object v0

    :cond_55
    const/16 v3, 0x64

    if-ge v1, v3, :cond_56

    const-string v0, "009_080-099"

    return-object v0

    :cond_56
    if-ge v1, v6, :cond_57

    const-string v0, "009_100-111"

    return-object v0

    :cond_57
    const/16 v3, 0x82

    if-ge v1, v3, :cond_58

    const-string v0, "009_112-129"

    return-object v0

    :cond_58
    const/16 v3, 0xa

    const/16 v12, 0x22

    if-ne v0, v3, :cond_5d

    const/16 v3, 0x12

    if-ge v1, v3, :cond_59

    const-string v0, "010_001-017"

    return-object v0

    :cond_59
    if-ge v1, v12, :cond_5a

    const-string v0, "010_018-033"

    return-object v0

    :cond_5a
    const/16 v3, 0x3a

    if-ge v1, v3, :cond_5b

    const-string v0, "010_034-057"

    return-object v0

    :cond_5b
    const/16 v3, 0x4f

    if-ge v1, v3, :cond_5c

    const-string v0, "010_058-078"

    return-object v0

    :cond_5c
    const/16 v3, 0x6e

    if-ge v1, v3, :cond_5d

    const-string v0, "010_079-109"

    return-object v0

    :cond_5d
    const/16 v3, 0xb

    if-ne v0, v3, :cond_62

    if-ge v1, v11, :cond_5e

    const-string v0, "011_001-020"

    return-object v0

    :cond_5e
    const/16 v3, 0x31

    if-ge v1, v3, :cond_5f

    const-string v0, "011_021-048"

    return-object v0

    :cond_5f
    const/16 v3, 0x4a

    if-ge v1, v3, :cond_60

    const-string v0, "011_049-073"

    return-object v0

    :cond_60
    const/16 v3, 0x60

    if-ge v1, v3, :cond_61

    const-string v0, "011_074-095"

    return-object v0

    :cond_61
    const/16 v3, 0x7c

    if-ge v1, v3, :cond_62

    const-string v0, "011_096-123"

    return-object v0

    :cond_62
    const/16 v3, 0xc

    if-ne v0, v3, :cond_67

    if-ge v1, v4, :cond_63

    const-string v0, "012_001-025"

    return-object v0

    :cond_63
    const/16 v3, 0x2f

    if-ge v1, v3, :cond_64

    const-string v0, "012_026-046"

    return-object v0

    :cond_64
    const/16 v3, 0x4d

    if-ge v1, v3, :cond_65

    const-string v0, "012_047-076"

    return-object v0

    :cond_65
    const/16 v3, 0x6b

    if-ge v1, v3, :cond_66

    const-string v0, "012_077-106"

    return-object v0

    :cond_66
    if-ge v1, v6, :cond_67

    const-string v0, "012_107-111"

    return-object v0

    :cond_67
    const/16 v3, 0xd

    if-ne v0, v3, :cond_6a

    const/16 v3, 0xf

    if-ge v1, v3, :cond_68

    const-string v0, "013_01-14"

    return-object v0

    :cond_68
    const/16 v3, 0x1f

    if-ge v1, v3, :cond_69

    const-string v0, "013_15-30"

    return-object v0

    :cond_69
    if-ge v1, v9, :cond_6a

    const-string v0, "013_31-43"

    return-object v0

    :cond_6a
    const/16 v3, 0xe

    if-ne v0, v3, :cond_6d

    const/16 v3, 0x10

    if-ge v1, v3, :cond_6b

    const-string v0, "014_01-15"

    return-object v0

    :cond_6b
    if-ge v1, v12, :cond_6c

    const-string v0, "014_16-33"

    return-object v0

    :cond_6c
    const/16 v3, 0x35

    if-ge v1, v3, :cond_6d

    const-string v0, "014_34-52"

    return-object v0

    :cond_6d
    const/16 v3, 0xf

    if-ne v0, v3, :cond_6f

    const/16 v3, 0x27

    if-ge v1, v3, :cond_6e

    const-string v0, "015_1-38"

    return-object v0

    :cond_6e
    const/16 v3, 0x64

    if-ge v1, v3, :cond_6f

    const-string v0, "015_39-99"

    return-object v0

    :cond_6f
    const/16 v3, 0x10

    if-ne v0, v3, :cond_74

    const/16 v3, 0x1c

    if-ge v1, v3, :cond_70

    const-string v0, "016_001-027"

    return-object v0

    :cond_70
    const/16 v3, 0x38

    if-ge v1, v3, :cond_71

    const-string v0, "016_028-055"

    return-object v0

    :cond_71
    const/16 v3, 0x51

    if-ge v1, v3, :cond_72

    const-string v0, "016_056-080"

    return-object v0

    :cond_72
    const/16 v3, 0x62

    if-ge v1, v3, :cond_73

    const-string v0, "016_081-097"

    return-object v0

    :cond_73
    const/16 v3, 0x81

    if-ge v1, v3, :cond_74

    const-string v0, "016_098-128"

    return-object v0

    :cond_74
    const/16 v3, 0x11

    if-ne v0, v3, :cond_79

    if-ge v1, v2, :cond_75

    const-string v0, "017_001-023"

    return-object v0

    :cond_75
    const/16 v3, 0x2d

    if-ge v1, v3, :cond_76

    const-string v0, "017_024-044"

    return-object v0

    :cond_76
    const/16 v3, 0x42

    if-ge v1, v3, :cond_77

    const-string v0, "017_045-065"

    return-object v0

    :cond_77
    const/16 v3, 0x58

    if-ge v1, v3, :cond_78

    const-string v0, "017_066-087"

    return-object v0

    :cond_78
    if-ge v1, v6, :cond_79

    const-string v0, "017_088-111"

    return-object v0

    :cond_79
    const/16 v3, 0x12

    const/16 v6, 0x25

    if-ne v0, v3, :cond_7f

    if-ge v1, v11, :cond_7a

    const-string v0, "018_001-020"

    return-object v0

    :cond_7a
    if-ge v1, v6, :cond_7b

    const-string v0, "018_021-036"

    return-object v0

    :cond_7b
    if-ge v1, v5, :cond_7c

    const-string v0, "018_037-054"

    return-object v0

    :cond_7c
    const/16 v3, 0x52

    if-ge v1, v3, :cond_7d

    const-string v0, "018_055-081"

    return-object v0

    :cond_7d
    const/16 v3, 0x59

    if-ge v1, v3, :cond_7e

    const-string v0, "018_082-088"

    return-object v0

    :cond_7e
    const/16 v3, 0x6f

    if-ge v1, v3, :cond_7f

    const-string v0, "018_089-110"

    return-object v0

    :cond_7f
    const/16 v3, 0x1e

    const/16 v13, 0x13

    if-ne v0, v13, :cond_83

    if-ge v1, v3, :cond_80

    const-string v0, "019_01-29"

    return-object v0

    :cond_80
    const/16 v14, 0x33

    if-ge v1, v14, :cond_81

    const-string v0, "019_30-50"

    return-object v0

    :cond_81
    const/16 v14, 0x45

    if-ge v1, v14, :cond_82

    const-string v0, "019_51-68"

    return-object v0

    :cond_82
    const/16 v14, 0x63

    if-ge v1, v14, :cond_83

    const-string v0, "019_69-98"

    return-object v0

    :cond_83
    if-ne v0, v8, :cond_88

    const/16 v14, 0x21

    if-ge v1, v14, :cond_84

    const-string v0, "020_001-032"

    return-object v0

    :cond_84
    const/16 v14, 0x40

    if-ge v1, v14, :cond_85

    const-string v0, "020_033-063"

    return-object v0

    :cond_85
    const/16 v14, 0x56

    if-ge v1, v14, :cond_86

    const-string v0, "020_064-085"

    return-object v0

    :cond_86
    const/16 v14, 0x73

    if-ge v1, v14, :cond_87

    const-string v0, "020_086-114"

    return-object v0

    :cond_87
    const/16 v14, 0x88

    if-ge v1, v14, :cond_88

    const-string v0, "020_115-135"

    return-object v0

    :cond_88
    const/16 v14, 0x24

    if-ne v0, v11, :cond_8d

    if-ge v1, v11, :cond_89

    const-string v0, "021_001-020"

    return-object v0

    :cond_89
    if-ge v1, v14, :cond_8a

    const-string v0, "021_021-035"

    return-object v0

    :cond_8a
    const/16 v15, 0x34

    if-ge v1, v15, :cond_8b

    const-string v0, "021_036-051"

    return-object v0

    :cond_8b
    const/16 v15, 0x57

    if-ge v1, v15, :cond_8c

    const-string v0, "021_052-086"

    return-object v0

    :cond_8c
    const/16 v15, 0x71

    if-ge v1, v15, :cond_8d

    const-string v0, "021_087-112"

    return-object v0

    :cond_8d
    const/16 v15, 0x16

    if-ne v0, v15, :cond_91

    if-ge v1, v13, :cond_8e

    const-string v0, "022_01-18"

    return-object v0

    :cond_8e
    const/16 v15, 0x28

    if-ge v1, v15, :cond_8f

    const-string v0, "022_19-39"

    return-object v0

    :cond_8f
    const/16 v15, 0x3b

    if-ge v1, v15, :cond_90

    const-string v0, "022_40-58"

    return-object v0

    :cond_90
    const/16 v15, 0x4f

    if-ge v1, v15, :cond_91

    const-string v0, "022_59-78"

    return-object v0

    :cond_91
    const/16 v15, 0x17

    if-ne v0, v15, :cond_95

    const/16 v15, 0x1b

    if-ge v1, v15, :cond_92

    const-string v0, "023_001-026"

    return-object v0

    :cond_92
    const/16 v15, 0x39

    if-ge v1, v15, :cond_93

    const-string v0, "023_027-056"

    return-object v0

    :cond_93
    const/16 v15, 0x54

    if-ge v1, v15, :cond_94

    const-string v0, "023_057-083"

    return-object v0

    :cond_94
    const/16 v15, 0x77

    if-ge v1, v15, :cond_95

    const-string v0, "023_084-118"

    return-object v0

    :cond_95
    const/16 v15, 0x19

    if-ne v0, v2, :cond_99

    if-ge v1, v15, :cond_96

    const-string v0, "024_01-24"

    return-object v0

    :cond_96
    if-ge v1, v14, :cond_97

    const-string v0, "024_25-35"

    return-object v0

    :cond_97
    const/16 v14, 0x35

    if-ge v1, v14, :cond_98

    const-string v0, "024_36-52"

    return-object v0

    :cond_98
    const/16 v14, 0x41

    if-ge v1, v14, :cond_99

    const-string v0, "024_53-64"

    return-object v0

    :cond_99
    if-ne v0, v15, :cond_9d

    if-ge v1, v13, :cond_9a

    const-string v0, "025_01-18"

    return-object v0

    :cond_9a
    if-ge v1, v10, :cond_9b

    const-string v0, "025_19-40"

    return-object v0

    :cond_9b
    const/16 v14, 0x3f

    if-ge v1, v14, :cond_9c

    const-string v0, "025_41-62"

    return-object v0

    :cond_9c
    const/16 v14, 0x4e

    if-ge v1, v14, :cond_9d

    const-string v0, "025_63-77"

    return-object v0

    :cond_9d
    if-ne v0, v4, :cond_a1

    const/16 v14, 0x2b

    if-ge v1, v14, :cond_9e

    const-string v0, "026_001-042"

    return-object v0

    :cond_9e
    const/16 v14, 0x72

    if-ge v1, v14, :cond_9f

    const-string v0, "026_043-113"

    return-object v0

    :cond_9f
    const/16 v14, 0xba

    if-ge v1, v14, :cond_a0

    const-string v0, "026_114-185"

    return-object v0

    :cond_a0
    const/16 v14, 0xe4

    if-ge v1, v14, :cond_a1

    const-string v0, "026_186-227"

    return-object v0

    :cond_a1
    const/16 v14, 0x1b

    if-ne v0, v14, :cond_a5

    if-ge v1, v11, :cond_a2

    const-string v0, "027_01-20"

    return-object v0

    :cond_a2
    if-ge v1, v9, :cond_a3

    const-string v0, "027_21-43"

    return-object v0

    :cond_a3
    const/16 v11, 0x42

    if-ge v1, v11, :cond_a4

    const-string v0, "027_44-65"

    return-object v0

    :cond_a4
    const/16 v11, 0x5e

    if-ge v1, v11, :cond_a5

    const-string v0, "027_66-93"

    return-object v0

    :cond_a5
    const/16 v11, 0x1c

    if-ne v0, v11, :cond_a9

    if-ge v1, v4, :cond_a6

    const-string v0, "028_01-25"

    return-object v0

    :cond_a6
    const/16 v4, 0x33

    if-ge v1, v4, :cond_a7

    const-string v0, "028_26-50"

    return-object v0

    :cond_a7
    const/16 v4, 0x45

    if-ge v1, v4, :cond_a8

    const-string v0, "028_51-68"

    return-object v0

    :cond_a8
    const/16 v4, 0x59

    if-ge v1, v4, :cond_a9

    const-string v0, "028_69-88"

    return-object v0

    :cond_a9
    const/16 v4, 0x1d

    if-ne v0, v4, :cond_ac

    if-ge v1, v2, :cond_aa

    const-string v0, "029_01-23"

    return-object v0

    :cond_aa
    const/16 v4, 0x2e

    if-ge v1, v4, :cond_ab

    const-string v0, "029_24-45"

    return-object v0

    :cond_ab
    const/16 v4, 0x46

    if-ge v1, v4, :cond_ac

    const-string v0, "029_46-69"

    return-object v0

    :cond_ac
    if-ne v0, v3, :cond_ae

    if-ge v1, v7, :cond_ad

    const-string v0, "030_01-31"

    return-object v0

    :cond_ad
    const/16 v4, 0x3d

    if-ge v1, v4, :cond_ae

    const-string v0, "030_32-60"

    return-object v0

    :cond_ae
    const/16 v4, 0x1f

    if-ne v0, v4, :cond_b0

    if-ge v1, v13, :cond_af

    const-string v0, "031_01-18"

    return-object v0

    :cond_af
    const/16 v4, 0x23

    if-ge v1, v4, :cond_b0

    const-string v0, "031_19-34"

    return-object v0

    :cond_b0
    if-ne v0, v7, :cond_b1

    const-string v0, "032"

    return-object v0

    :cond_b1
    const/16 v4, 0x21

    if-ne v0, v4, :cond_b5

    if-ge v1, v13, :cond_b2

    const-string v0, "033_01-18"

    return-object v0

    :cond_b2
    if-ge v1, v6, :cond_b3

    const-string v0, "033_19-36"

    return-object v0

    :cond_b3
    const/16 v4, 0x32

    if-ge v1, v4, :cond_b4

    const-string v0, "033_37-49"

    return-object v0

    :cond_b4
    const/16 v4, 0x4a

    if-ge v1, v4, :cond_b5

    const-string v0, "033_50-73"

    return-object v0

    :cond_b5
    if-ne v0, v12, :cond_b8

    if-ge v1, v8, :cond_b6

    const-string v0, "034_01-19"

    return-object v0

    :cond_b6
    if-ge v1, v6, :cond_b7

    const-string v0, "034_20-36"

    return-object v0

    :cond_b7
    if-ge v1, v5, :cond_b8

    const-string v0, "034_37-54"

    return-object v0

    :cond_b8
    const/16 v4, 0x23

    if-ne v0, v4, :cond_ba

    if-ge v1, v2, :cond_b9

    const-string v0, "035_01-23"

    return-object v0

    :cond_b9
    const/16 v4, 0x2e

    if-ge v1, v4, :cond_ba

    const-string v0, "035_24-45"

    return-object v0

    :cond_ba
    const/16 v4, 0x24

    if-ne v0, v4, :cond_bc

    const/16 v4, 0x28

    if-ge v1, v4, :cond_bb

    const-string v0, "036_01-39"

    return-object v0

    :cond_bb
    const/16 v4, 0x54

    if-ge v1, v4, :cond_bc

    const-string v0, "036_40-83"

    return-object v0

    :cond_bc
    if-ne v0, v6, :cond_bf

    const/16 v4, 0x3d

    if-ge v1, v4, :cond_bd

    const-string v0, "037_001-060"

    return-object v0

    :cond_bd
    const/16 v4, 0x7f

    if-ge v1, v4, :cond_be

    const-string v0, "037_061-126"

    return-object v0

    :cond_be
    const/16 v4, 0xb7

    if-ge v1, v4, :cond_bf

    const-string v0, "037_127-182"

    return-object v0

    :cond_bf
    const/16 v4, 0x26

    if-ne v0, v4, :cond_c1

    if-ge v1, v10, :cond_c0

    const-string v0, "038_01-40"

    return-object v0

    :cond_c0
    const/16 v4, 0x59

    if-ge v1, v4, :cond_c1

    const-string v0, "038_41-88"

    return-object v0

    :cond_c1
    const/16 v4, 0x27

    if-ne v0, v4, :cond_c5

    const/16 v4, 0x11

    if-ge v1, v4, :cond_c2

    const-string v0, "039_01-16"

    return-object v0

    :cond_c2
    const/16 v4, 0x24

    if-ge v1, v4, :cond_c3

    const-string v0, "039_17-35"

    return-object v0

    :cond_c3
    const/16 v4, 0x3b

    if-ge v1, v4, :cond_c4

    const-string v0, "039_36-58"

    return-object v0

    :cond_c4
    const/16 v4, 0x4c

    if-ge v1, v4, :cond_c5

    const-string v0, "039_59-75"

    return-object v0

    :cond_c5
    const/16 v4, 0x28

    if-ne v0, v4, :cond_c9

    const/16 v4, 0x10

    if-ge v1, v4, :cond_c6

    const-string v0, "040_01-15"

    return-object v0

    :cond_c6
    if-ge v1, v12, :cond_c7

    const-string v0, "040_16-33"

    return-object v0

    :cond_c7
    const/16 v4, 0x3d

    if-ge v1, v4, :cond_c8

    const-string v0, "040_34-60"

    return-object v0

    :cond_c8
    const/16 v4, 0x56

    if-ge v1, v4, :cond_c9

    const-string v0, "040_61-85"

    return-object v0

    :cond_c9
    if-ne v0, v10, :cond_cb

    if-ge v1, v7, :cond_ca

    const-string v0, "041_01-31"

    return-object v0

    :cond_ca
    if-ge v1, v5, :cond_cb

    const-string v0, "041_32-54"

    return-object v0

    :cond_cb
    const/16 v4, 0x2a

    if-ne v0, v4, :cond_cd

    if-ge v1, v2, :cond_cc

    const-string v0, "042_01-23"

    return-object v0

    :cond_cc
    const/16 v2, 0x36

    if-ge v1, v2, :cond_cd

    const-string v0, "042_24-53"

    return-object v0

    :cond_cd
    const/16 v2, 0x2b

    if-ne v0, v2, :cond_cf

    const/16 v2, 0x2e

    if-ge v1, v2, :cond_ce

    const-string v0, "043_01-45"

    return-object v0

    :cond_ce
    const/16 v2, 0x5a

    if-ge v1, v2, :cond_cf

    const-string v0, "043_46-89"

    return-object v0

    :cond_cf
    if-ne v0, v9, :cond_d0

    const-string v0, "044"

    return-object v0

    :cond_d0
    const/16 v2, 0x2d

    if-ne v0, v2, :cond_d1

    const-string v0, "045"

    return-object v0

    :cond_d1
    const/16 v2, 0x2e

    if-ne v0, v2, :cond_d3

    const/16 v2, 0x11

    if-ge v1, v2, :cond_d2

    const-string v0, "046_01-16"

    return-object v0

    :cond_d2
    const/16 v2, 0x24

    if-ge v1, v2, :cond_d3

    const-string v0, "046_17-35"

    return-object v0

    :cond_d3
    const/16 v2, 0x2f

    if-ne v0, v2, :cond_d5

    if-ge v1, v8, :cond_d4

    const-string v0, "047_01-19"

    return-object v0

    :cond_d4
    const/16 v2, 0x27

    if-ge v1, v2, :cond_d5

    const-string v0, "047_20-38"

    return-object v0

    :cond_d5
    const/16 v2, 0x30

    if-ne v0, v2, :cond_d7

    if-ge v1, v15, :cond_d6

    const-string v0, "048_01-24"

    return-object v0

    :cond_d6
    if-ge v1, v3, :cond_d7

    const-string v0, "048_25-29"

    return-object v0

    :cond_d7
    const/16 v2, 0x31

    if-ne v0, v2, :cond_d8

    const-string v0, "049"

    return-object v0

    :cond_d8
    const/16 v2, 0x32

    if-ne v0, v2, :cond_d9

    const-string v0, "050"

    return-object v0

    :cond_d9
    const/16 v2, 0x33

    if-ne v0, v2, :cond_db

    if-ge v1, v6, :cond_da

    const-string v0, "051_01-36"

    return-object v0

    :cond_da
    const/16 v2, 0x3d

    if-ge v1, v2, :cond_db

    const-string v0, "051_37-60"

    return-object v0

    :cond_db
    const/16 v2, 0x34

    if-ne v0, v2, :cond_dc

    const-string v0, "052"

    return-object v0

    :cond_dc
    const/16 v2, 0x35

    if-ne v0, v2, :cond_de

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_dd

    const-string v0, "053_01-28"

    return-object v0

    :cond_dd
    const/16 v2, 0x3f

    if-ge v1, v2, :cond_de

    const-string v0, "053_29-62"

    return-object v0

    :cond_de
    const/16 v2, 0x36

    if-ne v0, v2, :cond_df

    const-string v0, "054"

    return-object v0

    :cond_df
    if-ne v0, v5, :cond_e0

    const-string v0, "055"

    return-object v0

    :cond_e0
    const/16 v2, 0x38

    if-ne v0, v2, :cond_e2

    const/16 v2, 0x3e

    if-ge v1, v2, :cond_e1

    const-string v0, "056_01-61"

    return-object v0

    :cond_e1
    const/16 v2, 0x61

    if-ge v1, v2, :cond_e2

    const-string v0, "056_62-96"

    return-object v0

    :cond_e2
    const/16 v2, 0x39

    if-ne v0, v2, :cond_e4

    if-ge v1, v13, :cond_e3

    const-string v0, "057_01-18"

    return-object v0

    :cond_e3
    if-ge v1, v3, :cond_e4

    const-string v0, "057_19-29"

    return-object v0

    :cond_e4
    const/16 v2, 0x3a

    if-ne v0, v2, :cond_e5

    const-string v0, "058"

    return-object v0

    :cond_e5
    const/16 v2, 0x3b

    if-ne v0, v2, :cond_e7

    const/16 v0, 0xb

    if-ge v1, v0, :cond_e6

    const-string v0, "059_01-10"

    return-object v0

    :cond_e6
    if-ge v1, v15, :cond_e7

    const-string v0, "059_11-24"

    return-object v0

    :cond_e7
    const-string v0, "myLogs"

    const-string v1, " TAFSIR NAME SIMPLE!!!!!!!!!!!!!!!!!!!!!! "

    .line 999
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "SIMPLE"

    return-object v0
.end method
