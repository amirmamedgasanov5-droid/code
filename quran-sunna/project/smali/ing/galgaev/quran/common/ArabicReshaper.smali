.class public Ling/galgaev/quran/common/ArabicReshaper;
.super Ljava/lang/Object;
.source "ArabicReshaper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;
    }
.end annotation


# static fields
.field public static ARABIC_GLPHIES:[[C = null

.field public static DEFINED_CHARACTERS_ORGINAL_ALF:C = '\u0627'

.field public static DEFINED_CHARACTERS_ORGINAL_ALF_LOWER_HAMAZA:C = '\u0625'

.field public static DEFINED_CHARACTERS_ORGINAL_ALF_UPPER_HAMAZA:C = '\u0623'

.field public static DEFINED_CHARACTERS_ORGINAL_ALF_UPPER_MDD:C = '\u0622'

.field public static DEFINED_CHARACTERS_ORGINAL_LAM:C = '\u0644'

.field public static HARAKATE:[C

.field public static LAM_ALEF_GLPHIES:[[C


# instance fields
.field private _returnString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v0, 0x4

    new-array v1, v0, [[C

    const/4 v2, 0x3

    new-array v3, v2, [C

    .line 59
    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [C

    fill-array-data v3, :array_1

    const/4 v5, 0x1

    aput-object v3, v1, v5

    new-array v3, v2, [C

    fill-array-data v3, :array_2

    const/4 v6, 0x2

    aput-object v3, v1, v6

    new-array v3, v2, [C

    fill-array-data v3, :array_3

    aput-object v3, v1, v2

    sput-object v1, Ling/galgaev/quran/common/ArabicReshaper;->LAM_ALEF_GLPHIES:[[C

    const/16 v1, 0x78

    new-array v1, v1, [C

    .line 66
    fill-array-data v1, :array_4

    sput-object v1, Ling/galgaev/quran/common/ArabicReshaper;->HARAKATE:[C

    const/16 v1, 0x29

    new-array v1, v1, [[C

    const/4 v3, 0x6

    new-array v7, v3, [C

    .line 83
    fill-array-data v7, :array_5

    aput-object v7, v1, v4

    new-array v4, v3, [C

    fill-array-data v4, :array_6

    aput-object v4, v1, v5

    new-array v4, v3, [C

    fill-array-data v4, :array_7

    aput-object v4, v1, v6

    new-array v4, v3, [C

    fill-array-data v4, :array_8

    aput-object v4, v1, v2

    new-array v2, v3, [C

    fill-array-data v2, :array_9

    aput-object v2, v1, v0

    new-array v0, v3, [C

    fill-array-data v0, :array_a

    const/4 v2, 0x5

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_b

    aput-object v0, v1, v3

    new-array v0, v3, [C

    fill-array-data v0, :array_c

    const/4 v2, 0x7

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_d

    const/16 v2, 0x8

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_e

    const/16 v2, 0x9

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_f

    const/16 v2, 0xa

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_10

    const/16 v2, 0xb

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_11

    const/16 v2, 0xc

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_12

    const/16 v2, 0xd

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_13

    const/16 v2, 0xe

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_14

    const/16 v2, 0xf

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_15

    const/16 v2, 0x10

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_16

    const/16 v2, 0x11

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_17

    const/16 v2, 0x12

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_18

    const/16 v2, 0x13

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_19

    const/16 v2, 0x14

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_1a

    const/16 v2, 0x15

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_1b

    const/16 v2, 0x16

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_1c

    const/16 v2, 0x17

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_1d

    const/16 v2, 0x18

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_1e

    const/16 v2, 0x19

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_1f

    const/16 v2, 0x1a

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_20

    const/16 v2, 0x1b

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_21

    const/16 v2, 0x1c

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_22

    const/16 v2, 0x1d

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_23

    const/16 v2, 0x1e

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_24

    const/16 v2, 0x1f

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_25

    const/16 v2, 0x20

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_26

    const/16 v2, 0x21

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_27

    const/16 v2, 0x22

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_28

    const/16 v2, 0x23

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_29

    const/16 v2, 0x24

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_2a

    const/16 v2, 0x25

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_2b

    const/16 v2, 0x26

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_2c

    const/16 v2, 0x27

    aput-object v0, v1, v2

    new-array v0, v3, [C

    fill-array-data v0, :array_2d

    const/16 v2, 0x28

    aput-object v0, v1, v2

    sput-object v1, Ling/galgaev/quran/common/ArabicReshaper;->ARABIC_GLPHIES:[[C

    return-void

    nop

    :array_0
    .array-data 2
        0x3ba6s
        -0x10as
        -0x10bs
    .end array-data

    nop

    :array_1
    .array-data 2
        0x3ba7s
        -0x108s
        -0x109s
    .end array-data

    nop

    :array_2
    .array-data 2
        0x627s
        -0x104s
        -0x105s
    .end array-data

    nop

    :array_3
    .array-data 2
        0x625s
        -0x106s
        -0x107s
    .end array-data

    nop

    :array_4
    .array-data 2
        0x600s
        0x601s
        0x602s
        0x603s
        0x606s
        0x607s
        0x608s
        0x609s
        0x60as
        0x60bs
        0x60ds
        0x60es
        0x610s
        0x611s
        0x612s
        0x613s
        0x614s
        0x615s
        0x616s
        0x617s
        0x618s
        0x619s
        0x61as
        0x61bs
        0x61es
        0x61fs
        0x621s
        0x63bs
        0x63cs
        0x63ds
        0x63es
        0x63fs
        0x640s
        0x64bs
        0x64cs
        0x64ds
        0x64es
        0x64fs
        0x650s
        0x651s
        0x652s
        0x653s
        0x654s
        0x655s
        0x656s
        0x657s
        0x658s
        0x659s
        0x65as
        0x65bs
        0x65cs
        0x65ds
        0x65es
        0x660s
        0x66as
        0x66bs
        0x66cs
        0x66fs
        0x670s
        0x672s
        0x6d4s
        0x6d5s
        0x6d6s
        0x6d7s
        0x6d8s
        0x6d9s
        0x6das
        0x6dbs
        0x6dcs
        0x6dfs
        0x6e0s
        0x6e1s
        0x6e2s
        0x6e3s
        0x6e4s
        0x6e5s
        0x6e6s
        0x6e7s
        0x6e8s
        0x6e9s
        0x6eas
        0x6ebs
        0x6ecs
        0x6eds
        0x6ees
        0x6efs
        0x6d6s
        0x6d7s
        0x6d8s
        0x6d9s
        0x6das
        0x6dbs
        0x6dcs
        0x6dds
        0x6des
        0x6dfs
        0x6f0s
        0x6fds
        -0x190s
        -0x18fs
        -0x18es
        -0x18ds
        -0x18cs
        -0x18bs
        -0x18as
        -0x189s
        -0x188s
        -0x187s
        -0x186s
        -0x185s
        -0x184s
        -0x183s
        -0x182s
        -0x181s
        -0x3a2s
        -0x3a1s
        -0x3a0s
        -0x39fs
        -0x39es
        -0x39ds
    .end array-data

    :array_5
    .array-data 2
        0x622s
        -0x17fs
        -0x17fs
        -0x17es
        -0x17es
        0x2s
    .end array-data

    :array_6
    .array-data 2
        0x623s
        -0x17ds
        -0x17ds
        -0x17cs
        -0x17cs
        0x2s
    .end array-data

    :array_7
    .array-data 2
        0x624s
        -0x17bs
        -0x17bs
        -0x17as
        -0x17as
        0x2s
    .end array-data

    :array_8
    .array-data 2
        0x625s
        -0x179s
        -0x179s
        -0x178s
        -0x178s
        0x2s
    .end array-data

    :array_9
    .array-data 2
        0x626s
        -0x177s
        -0x175s
        -0x174s
        -0x176s
        0x4s
    .end array-data

    :array_a
    .array-data 2
        0x627s
        0x627s
        0x627s
        -0x172s
        -0x172s
        0x2s
    .end array-data

    :array_b
    .array-data 2
        0x628s
        -0x171s
        -0x16fs
        -0x16es
        -0x170s
        0x4s
    .end array-data

    :array_c
    .array-data 2
        0x629s
        -0x16ds
        -0x16ds
        -0x16cs
        -0x16cs
        0x2s
    .end array-data

    :array_d
    .array-data 2
        0x62as
        -0x16bs
        -0x169s
        -0x168s
        -0x16as
        0x4s
    .end array-data

    :array_e
    .array-data 2
        0x62bs
        -0x167s
        -0x165s
        -0x164s
        -0x166s
        0x4s
    .end array-data

    :array_f
    .array-data 2
        0x62cs
        -0x163s
        -0x161s
        -0x160s
        -0x162s
        0x4s
    .end array-data

    :array_10
    .array-data 2
        0x62ds
        -0x15fs
        -0x15ds
        -0x15cs
        -0x15es
        0x4s
    .end array-data

    :array_11
    .array-data 2
        0x62es
        -0x15bs
        -0x159s
        -0x158s
        -0x15as
        0x4s
    .end array-data

    :array_12
    .array-data 2
        0x62fs
        -0x157s
        -0x157s
        -0x156s
        -0x156s
        0x2s
    .end array-data

    :array_13
    .array-data 2
        0x630s
        -0x155s
        -0x155s
        -0x154s
        -0x154s
        0x2s
    .end array-data

    :array_14
    .array-data 2
        0x631s
        -0x153s
        -0x153s
        -0x152s
        -0x152s
        0x2s
    .end array-data

    :array_15
    .array-data 2
        0x632s
        -0x151s
        -0x151s
        -0x150s
        -0x150s
        0x2s
    .end array-data

    :array_16
    .array-data 2
        0x633s
        -0x14fs
        -0x14ds
        -0x14cs
        -0x14es
        0x4s
    .end array-data

    :array_17
    .array-data 2
        0x634s
        -0x14bs
        -0x149s
        -0x148s
        -0x14as
        0x4s
    .end array-data

    :array_18
    .array-data 2
        0x635s
        -0x147s
        -0x145s
        -0x144s
        -0x146s
        0x4s
    .end array-data

    :array_19
    .array-data 2
        0x636s
        -0x143s
        -0x141s
        -0x140s
        -0x142s
        0x4s
    .end array-data

    :array_1a
    .array-data 2
        0x637s
        -0x13fs
        -0x13ds
        -0x13cs
        -0x13es
        0x4s
    .end array-data

    :array_1b
    .array-data 2
        0x638s
        -0x13bs
        -0x139s
        -0x138s
        -0x13as
        0x4s
    .end array-data

    :array_1c
    .array-data 2
        0x639s
        -0x137s
        -0x135s
        -0x134s
        -0x136s
        0x4s
    .end array-data

    :array_1d
    .array-data 2
        0x63as
        -0x133s
        -0x131s
        -0x130s
        -0x132s
        0x4s
    .end array-data

    :array_1e
    .array-data 2
        0x641s
        -0x12fs
        -0x12ds
        -0x12cs
        -0x12es
        0x4s
    .end array-data

    :array_1f
    .array-data 2
        0x642s
        -0x12bs
        -0x129s
        -0x128s
        -0x12as
        0x4s
    .end array-data

    :array_20
    .array-data 2
        0x643s
        -0x127s
        -0x125s
        -0x124s
        -0x126s
        0x4s
    .end array-data

    :array_21
    .array-data 2
        0x644s
        -0x123s
        -0x121s
        -0x120s
        -0x122s
        0x4s
    .end array-data

    :array_22
    .array-data 2
        0x645s
        -0x11fs
        -0x11ds
        -0x11cs
        -0x11es
        0x4s
    .end array-data

    :array_23
    .array-data 2
        0x646s
        -0x11bs
        -0x119s
        -0x118s
        -0x11as
        0x4s
    .end array-data

    :array_24
    .array-data 2
        0x647s
        -0x117s
        -0x115s
        -0x114s
        -0x116s
        0x4s
    .end array-data

    :array_25
    .array-data 2
        0x648s
        -0x113s
        -0x113s
        -0x112s
        -0x112s
        0x2s
    .end array-data

    :array_26
    .array-data 2
        0x649s
        -0x111s
        -0x111s
        -0x110s
        -0x110s
        0x2s
    .end array-data

    :array_27
    .array-data 2
        0x671s
        0x671s
        0x671s
        -0x4afs
        -0x4afs
        0x2s
    .end array-data

    :array_28
    .array-data 2
        0x64as
        -0x10fs
        -0x10ds
        -0x10cs
        -0x10es
        0x4s
    .end array-data

    :array_29
    .array-data 2
        0x66es
        -0x41cs
        -0x418s
        -0x417s
        -0x41bs
        0x4s
    .end array-data

    :array_2a
    .array-data 2
        0x671s
        0x671s
        0x671s
        -0x4afs
        -0x4afs
        0x2s
    .end array-data

    :array_2b
    .array-data 2
        0x6aas
        -0x472s
        -0x470s
        -0x46fs
        -0x471s
        0x4s
    .end array-data

    :array_2c
    .array-data 2
        0x6c1s
        -0x45as
        -0x458s
        -0x457s
        -0x459s
        0x4s
    .end array-data

    :array_2d
    .array-data 2
        0x6e4s
        0x6e4s
        0x6e4s
        0x6e4s
        -0x112s
        0x2s
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 29
    iput-object v0, p0, Ling/galgaev/quran/common/ArabicReshaper;->_returnString:Ljava/lang/String;

    .line 271
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/ArabicReshaper;->replaceLamAlef(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 272
    new-instance v0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;-><init>(Ling/galgaev/quran/common/ArabicReshaper;Ljava/lang/String;)V

    .line 273
    iget-object p1, v0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedRegularLetters:[C

    array-length p1, p1

    if-lez p1, :cond_0

    .line 274
    new-instance p1, Ljava/lang/String;

    iget-object v1, v0, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->stripedRegularLetters:[C

    invoke-direct {p1, v1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/ArabicReshaper;->reshapeIt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/ArabicReshaper;->_returnString:Ljava/lang/String;

    .line 276
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/ArabicReshaper;->_returnString:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/common/ArabicReshaper$DecomposedWord;->reconstructWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/ArabicReshaper;->_returnString:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/ArabicReshaper;C)Z
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/ArabicReshaper;->isHaraka(C)Z

    move-result p0

    return p0
.end method

.method private getGlphyType(C)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 156
    :goto_0
    sget-object v2, Ling/galgaev/quran/common/ArabicReshaper;->ARABIC_GLPHIES:[[C

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 159
    aget-object v3, v2, v1

    aget-char v3, v3, v0

    if-ne v3, p1, :cond_0

    .line 161
    aget-object p1, v2, v1

    const/4 v0, 0x5

    aget-char p1, p1, v0

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    return p1
.end method

.method private getLamAlef(CCZ)C
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p3, :cond_0

    const/4 p3, 0x2

    goto :goto_0

    :cond_0
    const/4 p3, 0x1

    .line 242
    :goto_0
    sget-char v2, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_LAM:C

    const/4 v3, 0x0

    if-ne v2, p2, :cond_4

    .line 245
    sget-char p2, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_ALF_UPPER_MDD:C

    if-ne p1, p2, :cond_1

    .line 246
    sget-object p2, Ling/galgaev/quran/common/ArabicReshaper;->LAM_ALEF_GLPHIES:[[C

    aget-object p2, p2, v3

    aget-char v3, p2, p3

    .line 249
    :cond_1
    sget-char p2, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_ALF_UPPER_HAMAZA:C

    if-ne p1, p2, :cond_2

    .line 250
    sget-object p2, Ling/galgaev/quran/common/ArabicReshaper;->LAM_ALEF_GLPHIES:[[C

    aget-object p2, p2, v1

    aget-char v3, p2, p3

    .line 253
    :cond_2
    sget-char p2, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_ALF_LOWER_HAMAZA:C

    if-ne p1, p2, :cond_3

    .line 254
    sget-object p2, Ling/galgaev/quran/common/ArabicReshaper;->LAM_ALEF_GLPHIES:[[C

    const/4 v1, 0x3

    aget-object p2, p2, v1

    aget-char p2, p2, p3

    move v3, p2

    .line 257
    :cond_3
    sget-char p2, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_ALF:C

    if-ne p1, p2, :cond_4

    .line 258
    sget-object p1, Ling/galgaev/quran/common/ArabicReshaper;->LAM_ALEF_GLPHIES:[[C

    aget-object p1, p1, v0

    aget-char v3, p1, p3

    :cond_4
    return v3
.end method

.method private getReshapedGlphy(CI)C
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 136
    :goto_0
    sget-object v2, Ling/galgaev/quran/common/ArabicReshaper;->ARABIC_GLPHIES:[[C

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 139
    aget-object v3, v2, v1

    aget-char v3, v3, v0

    if-ne v3, p1, :cond_0

    .line 142
    aget-object p1, v2, v1

    aget-char p1, p1, p2

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return p1
.end method

.method private isHaraka(C)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 175
    :goto_0
    sget-object v2, Ling/galgaev/quran/common/ArabicReshaper;->HARAKATE:[C

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 178
    aget-char v2, v2, v1

    if-ne v2, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private replaceLamAlef(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 186
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 187
    new-array v1, v0, [C

    const/4 v2, 0x0

    .line 188
    invoke-virtual {p1, v2, v0, v1, v2}, Ljava/lang/String;->getChars(II[CI)V

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 190
    :goto_0
    array-length v3, v1

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ge p1, v3, :cond_4

    .line 191
    aget-char v3, v1, p1

    invoke-direct {p0, v3}, Ling/galgaev/quran/common/ArabicReshaper;->isHaraka(C)Z

    move-result v3

    if-nez v3, :cond_0

    sget-char v3, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_LAM:C

    aget-char v5, v1, p1

    if-eq v3, v5, :cond_0

    .line 192
    aget-char v0, v1, p1

    .line 194
    :cond_0
    sget-char v3, Ling/galgaev/quran/common/ArabicReshaper;->DEFINED_CHARACTERS_ORGINAL_LAM:C

    aget-char v5, v1, p1

    if-ne v3, v5, :cond_3

    .line 195
    aget-char v3, v1, p1

    add-int/lit8 v5, p1, 0x1

    .line 199
    :goto_1
    array-length v6, v1

    if-ge v5, v6, :cond_1

    aget-char v6, v1, v5

    invoke-direct {p0, v6}, Ling/galgaev/quran/common/ArabicReshaper;->isHaraka(C)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 202
    :cond_1
    array-length v6, v1

    if-ge v5, v6, :cond_3

    if-lez p1, :cond_2

    .line 204
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/ArabicReshaper;->getGlphyType(C)I

    move-result v6

    const/4 v7, 0x2

    if-le v6, v7, :cond_2

    .line 205
    aget-char v4, v1, v5

    invoke-direct {p0, v4, v3, v2}, Ling/galgaev/quran/common/ArabicReshaper;->getLamAlef(CCZ)C

    move-result v3

    goto :goto_2

    .line 207
    :cond_2
    aget-char v6, v1, v5

    invoke-direct {p0, v6, v3, v4}, Ling/galgaev/quran/common/ArabicReshaper;->getLamAlef(CCZ)C

    move-result v3

    :goto_2
    if-eqz v3, :cond_3

    .line 210
    aput-char v3, v1, p1

    const/16 v3, 0x20

    .line 211
    aput-char v3, v1, v5

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 217
    :cond_4
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/lang/String;-><init>([C)V

    const-string v0, " "

    const-string v1, ""

    .line 218
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getReshapedWord()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/common/ArabicReshaper;->_returnString:Ljava/lang/String;

    return-object v0
.end method

.method public reshapeIt(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 355
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 356
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 359
    new-array v2, v1, [C

    const/4 v3, 0x0

    .line 362
    invoke-virtual {p1, v3, v1, v2, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 366
    aget-char p1, v2, v3

    const/4 v3, 0x2

    invoke-direct {p0, p1, v3}, Ling/galgaev/quran/common/ArabicReshaper;->getReshapedGlphy(CI)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    const/4 v4, 0x1

    :goto_0
    add-int/lit8 v5, v1, -0x1

    if-ge v4, v5, :cond_1

    add-int/lit8 v5, v4, -0x1

    .line 373
    aget-char v5, v2, v5

    invoke-direct {p0, v5}, Ling/galgaev/quran/common/ArabicReshaper;->getGlphyType(C)I

    move-result v5

    if-ne v5, v3, :cond_0

    .line 375
    aget-char v5, v2, v4

    invoke-direct {p0, v5, v3}, Ling/galgaev/quran/common/ArabicReshaper;->getReshapedGlphy(CI)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 378
    :cond_0
    aget-char v5, v2, v4

    const/4 v6, 0x3

    invoke-direct {p0, v5, v6}, Ling/galgaev/quran/common/ArabicReshaper;->getReshapedGlphy(CI)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-lt v1, v3, :cond_3

    sub-int/2addr v1, v3

    .line 384
    aget-char v1, v2, v1

    invoke-direct {p0, v1}, Ling/galgaev/quran/common/ArabicReshaper;->getGlphyType(C)I

    move-result v1

    if-ne v1, v3, :cond_2

    .line 386
    aget-char v1, v2, v5

    invoke-direct {p0, v1, p1}, Ling/galgaev/quran/common/ArabicReshaper;->getReshapedGlphy(CI)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 389
    :cond_2
    aget-char p1, v2, v5

    const/4 v1, 0x4

    invoke-direct {p0, p1, v1}, Ling/galgaev/quran/common/ArabicReshaper;->getReshapedGlphy(CI)C

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 393
    :cond_3
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
