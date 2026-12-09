.class public Ling/galgaev/quran/common/ThemeFontsConfig;
.super Ljava/lang/Object;
.source "ThemeFontsConfig.java"


# static fields
.field public static final DAY_FONT_COLOR:I = -0xcdcdce

.field public static final KEY_NIGHT_MODE:Ljava/lang/String; = "nightRead"

.field public static final NIGH_FONT_COLOR:I = -0x59595a

.field public static final NIGH_FONT_COLOR_PEREVOD:I = -0x666667

.field private static final SKEY_DAY:Ljava/lang/String; = "_day"

.field private static final SKEY_NIGHT:Ljava/lang/String; = "_night"


# instance fields
.field ctx:Landroid/content/Context;

.field isResDrawBack:Z

.field nightRead:Z

.field sp_Menu:Landroid/content/SharedPreferences;

.field private themeZubri_0:[I

.field private themeZubri_1:[I

.field private themeZubri_10:[I

.field private themeZubri_11:[I

.field private themeZubri_12:[I

.field private themeZubri_13:[I

.field private themeZubri_14:[I

.field private themeZubri_15:[I

.field private themeZubri_2:[I

.field private themeZubri_4:[I

.field private themeZubri_5:[I

.field private themeZubri_6:[I

.field private themeZubri_7:[I

.field private themeZubri_8:[I

.field private themeZubri_9:[I

.field private themeZubri_Z:[I

.field private theme_0:[I

.field private theme_1:[I

.field private theme_10:[I

.field private theme_11:[I

.field private theme_12:[I

.field private theme_13:[I

.field private theme_14:[I

.field private theme_15:[I

.field private theme_2:[I

.field private theme_3:[I

.field private theme_4:[I

.field private theme_5:[I

.field private theme_6:[I

.field private theme_7:[I

.field private theme_8:[I

.field private theme_9:[I

.field theme_ArrayLsit:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->isResDrawBack:Z

    const/16 v0, 0x22

    new-array v1, v0, [I

    .line 534
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_0:[I

    new-array v1, v0, [I

    .line 543
    fill-array-data v1, :array_1

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_1:[I

    new-array v1, v0, [I

    .line 553
    fill-array-data v1, :array_2

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_2:[I

    new-array v1, v0, [I

    .line 562
    fill-array-data v1, :array_3

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_3:[I

    new-array v1, v0, [I

    .line 571
    fill-array-data v1, :array_4

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_4:[I

    new-array v1, v0, [I

    .line 581
    fill-array-data v1, :array_5

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_5:[I

    new-array v1, v0, [I

    .line 590
    fill-array-data v1, :array_6

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_6:[I

    new-array v1, v0, [I

    .line 599
    fill-array-data v1, :array_7

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_7:[I

    new-array v1, v0, [I

    .line 612
    fill-array-data v1, :array_8

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_8:[I

    new-array v1, v0, [I

    .line 620
    fill-array-data v1, :array_9

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_9:[I

    new-array v1, v0, [I

    .line 630
    fill-array-data v1, :array_a

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_10:[I

    new-array v1, v0, [I

    .line 640
    fill-array-data v1, :array_b

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_11:[I

    new-array v1, v0, [I

    .line 649
    fill-array-data v1, :array_c

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_12:[I

    new-array v1, v0, [I

    .line 658
    fill-array-data v1, :array_d

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_13:[I

    new-array v1, v0, [I

    .line 666
    fill-array-data v1, :array_e

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_14:[I

    new-array v1, v0, [I

    .line 674
    fill-array-data v1, :array_f

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_15:[I

    .line 682
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    new-array v1, v0, [I

    .line 746
    fill-array-data v1, :array_10

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_Z:[I

    new-array v1, v0, [I

    .line 755
    fill-array-data v1, :array_11

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_0:[I

    new-array v1, v0, [I

    .line 764
    fill-array-data v1, :array_12

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_1:[I

    new-array v1, v0, [I

    .line 774
    fill-array-data v1, :array_13

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_2:[I

    new-array v1, v0, [I

    .line 791
    fill-array-data v1, :array_14

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_4:[I

    new-array v1, v0, [I

    .line 800
    fill-array-data v1, :array_15

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_5:[I

    new-array v1, v0, [I

    .line 809
    fill-array-data v1, :array_16

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_6:[I

    new-array v1, v0, [I

    .line 818
    fill-array-data v1, :array_17

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_7:[I

    new-array v1, v0, [I

    .line 831
    fill-array-data v1, :array_18

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_8:[I

    new-array v1, v0, [I

    .line 839
    fill-array-data v1, :array_19

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_9:[I

    new-array v1, v0, [I

    .line 849
    fill-array-data v1, :array_1a

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_10:[I

    new-array v1, v0, [I

    .line 859
    fill-array-data v1, :array_1b

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_11:[I

    new-array v1, v0, [I

    .line 868
    fill-array-data v1, :array_1c

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_12:[I

    new-array v1, v0, [I

    .line 877
    fill-array-data v1, :array_1d

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_13:[I

    new-array v1, v0, [I

    .line 885
    fill-array-data v1, :array_1e

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_14:[I

    new-array v0, v0, [I

    .line 893
    fill-array-data v0, :array_1f

    iput-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_15:[I

    .line 38
    iput-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    .line 39
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/common/ThemeFontsConfig;->makeThemelist()V

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x0
        0x17
        0xc
        0x7f060070
        0x1
        0x2
        0x1
        -0x1
        0x1
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x3
        0xf
        0x7f06002d
        0x0
        0x0
        0xa
        0x0
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x0
        0x1e
        0xa
        0x7f060081
        0x1
        0x4
        0x0
        -0x1
        0x1
        0x12
        0xa
        0x7f060071
        0x0
        0x1
        0x2
        0x0
        0x14
        0xa
        0x7f060073
        0x0
        0x1
        0xb
        0x1
        0x11
        0x7f060030
        0x2
        0x2
        0x0
        0x1
        0x7f060081
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_2
    .array-data 4
        0xb
        0x0
        0x21
        0x9
        0x7f060072
        0x1
        0x3
        0x0
        0xf
        0x0
        0x18
        0xa
        0x7f060083
        0x1
        0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060072
        0x0
        0x1
        0x15
        0x0
        0x11
        0x7f060072
        0x2
        0x0
        0x1e
        0x9
        0x7f060064
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_3
    .array-data 4
        0x8
        0x0
        0x1e
        0xa
        0x7f060070
        0x1
        0x5
        0x0
        0x17
        0x1
        0x10
        0xc
        0x7f060070
        0x0
        0x1
        0x17
        0x0
        0x10
        0xb
        0x7f060070
        0x0
        0x1
        -0x1
        0x3
        0xd
        0x7f060064
        0x0
        0x0
        0x28
        0x2a
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_4
    .array-data 4
        0x8
        0x0
        0x1c
        0xd
        0x7f060070
        0x1
        0x5
        0x0
        0x1
        0x1
        0xe
        0xc
        0x7f060081
        0x0
        0x2
        -0x1
        0x0
        0x10
        0x9
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x1
        0x0
        0x0
        0x2b
        0x7f0600f4
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_5
    .array-data 4
        0x8
        0x0
        0x1e
        0xa
        0x7f060070
        0x0
        0x8
        0x0
        0x3
        0x1
        0x14
        0x9
        0x7f060081
        0x0
        0x1
        0x6
        0x0
        0x16
        0x8
        0x7f060080
        0x0
        0x1
        0xe
        0x1
        0xf
        0x7f060081
        0x1
        0x1
        0xf
        0x8
        0x7f060079
        0x7f060079
        0x7f060079
        0xa
    .end array-data

    :array_6
    .array-data 4
        0xa
        0x0
        0x28
        0xb
        0x7f06007d
        0x1
        0x3
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f060072
        0x0
        -0x1
        0x12
        0x0
        0x1c
        0xb
        0x7f060072
        0x0
        0x1
        0xf
        0x0
        0x13
        0x7f060074
        0x2
        0x0
        0x0
        0x1e
        0x7f060072
        0x7f0600f4
        0x7f0600f4
        0x3
    .end array-data

    :array_7
    .array-data 4
        0x9
        0x0
        0x17
        0xf
        0x7f060070
        0x1
        0x1
        0x0
        0x12
        0x1
        0x10
        0xc
        0x7f060070
        0x0
        0x1
        0x6
        0x1
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        0xb
        0x3
        0xd
        0x7f06002c
        0x2
        0x0
        0x7
        0x1c
        0x7f0600f4
        0x7f0600f4
        0x7f0600e7
        0x2
    .end array-data

    :array_8
    .array-data 4
        0x4
        0x0
        0x2d
        0xb
        0x7f060081
        0x0
        0x1
        0x0
        0x2
        0x0
        0x18
        0xb
        0x7f06007c
        0x0
        0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        0x1
        0xf
        0x3
        0xf
        0x7f06001b
        0x1
        0x0
        0x0
        0x5
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_9
    .array-data 4
        0x8
        0x0
        0x22
        0xa
        0x7f060077
        0x1
        0x8
        0x0
        0x14
        0x1
        0x20
        0x7
        0x7f060075
        0x0
        0x1
        0x6
        0x0
        0x16
        0xb
        0x7f06007c
        0x0
        0x1
        0x13
        0x3
        0x12
        0x7f060078
        0x2
        0x0
        0x11
        0x3
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_a
    .array-data 4
        0xb
        0x0
        0x1e
        0xa
        0x7f060072
        0x1
        0x2
        0x0
        0x6
        0x1
        0x11
        0xa
        0x7f060080
        0x0
        0x1
        0x3
        0x0
        0x16
        0x9
        0x7f060083
        0x0
        0x1
        0x10
        0x0
        0x14
        0x7f060070
        0x0
        0x0
        0xa
        0xc
        0x7f060070
        0x7f060070
        0x7f060070
        0x0
    .end array-data

    :array_b
    .array-data 4
        0x2
        0x0
        0x19
        0xa
        0x7f060070
        0x1
        0x4
        0x0
        0x11
        0x0
        0x13
        0xb
        0x7f060070
        0x1
        0x1
        -0x1
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        0x15
        0x1
        0x12
        0x7f060070
        0x0
        0x0
        0x3c
        0x6
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_c
    .array-data 4
        0x8
        0x0
        0x17
        0xd
        0x7f0600f9
        0x1
        0x2
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0x2
        0x0
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0xa
        0x3
        0xe
        0x7f06008a
        0x1
        0x1
        0x0
        0x28
        0x7f0600f4
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_d
    .array-data 4
        0xb
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        0x3
        0x1
        0x19
        0x1
        0xe
        0xa
        0x7f060070
        0x0
        0x0
        0x5
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        0x0
        -0x1
        0x0
        0xa
        0x7f060070
        0x1
        0x0
        0x0
        0x12
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_e
    .array-data 4
        0xa
        0x0
        0x1d
        0xb
        0x7f060070
        0x0
        0x3
        0x0
        0x5
        0x1
        0xf
        0xb
        0x7f060070
        0x0
        0x1
        0x5
        0x0
        0xf
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x2
        0x0
        0x5
        0x16
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_f
    .array-data 4
        0xb
        0x0
        0x1e
        0xa
        0x7f060072
        0x0
        0x2
        0x1
        0x1
        0x1
        0x15
        0xc
        0x7f060081
        0x0
        -0x1
        -0x1
        0x0
        0x16
        0xb
        0x7f060070
        0x0
        0x2
        0x4
        0x3
        0x10
        0x7f060070
        0x1
        0x0
        0x0
        0x1b
        0x7f060066
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_10
    .array-data 4
        0x8
        0x0
        0x1a
        0xa
        0x7f060070
        0x1
        0x5
        0x0
        -0x1
        0x1
        0xf
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xb
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x3
        0xf
        0x7f06002d
        0x0
        0x0
        0x0
        0xf
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_11
    .array-data 4
        0x8
        0x0
        0x17
        0xd
        0x7f060070
        0x0
        0x8
        0x1
        -0x1
        0x1
        0xb
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x0
        0xd
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x3
        0xf
        0x7f06002d
        0x0
        0x0
        0x0
        0x0
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_12
    .array-data 4
        0x2
        0x0
        0x1e
        0xa
        0x7f060081
        0x1
        0x8
        0x0
        -0x1
        0x1
        0xc
        0xa
        0x7f060071
        0x0
        0x2
        0x2
        0x0
        0x14
        0xa
        0x7f060073
        0x0
        -0x1
        0xb
        0x1
        0x11
        0x7f060030
        0x2
        0x2
        0x0
        0x1
        0x7f060081
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_13
    .array-data 4
        0xa
        0x0
        0x21
        0xd
        0x7f060072
        0x1
        0x3
        0x0
        0xf
        0x0
        0x18
        0xa
        0x7f060083
        0x1
        -0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060072
        0x0
        -0x1
        0x15
        0x0
        0x11
        0x7f060072
        0x2
        0x0
        0x0
        0x9
        0x7f060064
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_14
    .array-data 4
        0xb
        0x0
        0x18
        0xa
        0x7f060072
        0x0
        0x6
        0x1
        0x1
        0x1
        0xe
        0xc
        0x7f060081
        0x0
        -0x1
        -0x1
        0x0
        0x10
        0x9
        0x7f060070
        0x0
        -0x1
        0x4
        0x3
        0xe
        0x7f060070
        0x1
        0x0
        0x0
        0x9
        0x7f060066
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_15
    .array-data 4
        0x8
        0x0
        0x1c
        0xa
        0x7f060078
        0x0
        0x7
        0x0
        0x3
        0x1
        0x14
        0x9
        0x7f060081
        0x0
        -0x1
        0x6
        0x0
        0x16
        0x8
        0x7f060080
        0x0
        -0x1
        0xe
        0x1
        0xf
        0x7f060081
        0x1
        0x1
        0x0
        0x8
        0x7f060079
        0x7f060079
        0x7f060079
        0xa
    .end array-data

    :array_16
    .array-data 4
        0x3
        0x0
        0x28
        0xb
        0x7f06007d
        0x1
        0x7
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f060072
        0x0
        -0x1
        0x12
        0x0
        0x1c
        0xb
        0x7f060072
        0x0
        -0x1
        0xf
        0x0
        0x13
        0x7f060074
        0x2
        0x0
        0x0
        0x1e
        0x7f060072
        0x7f0600f4
        0x7f0600f4
        0x3
    .end array-data

    :array_17
    .array-data 4
        0xc
        0x0
        0x17
        0xf
        0x7f060070
        0x1
        0x1
        0x0
        0x12
        0x1
        0x10
        0xc
        0x7f060070
        0x0
        -0x1
        0x6
        0x1
        0x10
        0xa
        0x7f060070
        0x0
        -0x1
        0xb
        0x3
        0xd
        0x7f06002c
        0x2
        0x0
        0x0
        0x1c
        0x7f0600f4
        0x7f0600f4
        0x7f0600e7
        0x2
    .end array-data

    :array_18
    .array-data 4
        0x3
        0x0
        0x2d
        0xb
        0x7f060081
        0x0
        0x1
        0x0
        0x2
        0x0
        0x18
        0xb
        0x7f06007c
        0x0
        -0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        -0x1
        0xf
        0x3
        0xf
        0x7f06001b
        0x1
        0x0
        0x0
        0x5
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_19
    .array-data 4
        0x3
        0x0
        0x22
        0xa
        0x7f060077
        0x1
        0x1
        0x0
        0x14
        0x1
        0x20
        0x7
        0x7f060075
        0x0
        -0x1
        0x6
        0x0
        0x16
        0xb
        0x7f06007c
        0x0
        -0x1
        0x13
        0x3
        0x12
        0x7f060078
        0x2
        0x0
        0x0
        0x3
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_1a
    .array-data 4
        0xd
        0x0
        0x1e
        0xa
        0x7f060072
        0x1
        0x2
        0x0
        0x6
        0x1
        0x11
        0xa
        0x7f060080
        0x0
        -0x1
        0x3
        0x0
        0x16
        0x9
        0x7f060083
        0x0
        -0x1
        0x10
        0x0
        0x14
        0x7f060070
        0x0
        0x0
        0x0
        0xc
        0x7f060070
        0x7f060070
        0x7f060070
        0x0
    .end array-data

    :array_1b
    .array-data 4
        0x5
        0x0
        0x19
        0xa
        0x7f060070
        0x0
        0x2
        0x0
        0x11
        0x0
        0x13
        0xb
        0x7f060070
        0x1
        -0x1
        -0x1
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        -0x1
        0x15
        0x1
        0x12
        0x7f060070
        0x0
        0x0
        0x0
        0x6
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1c
    .array-data 4
        0xd
        0x0
        0x17
        0xd
        0x7f0600f9
        0x1
        0x2
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0x2
        0x0
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0xa
        0x3
        0xe
        0x7f06008a
        0x1
        0x1
        0x0
        0x28
        0x7f0600f4
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_1d
    .array-data 4
        0xb
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        0x3
        0x1
        0x19
        0x1
        0xe
        0xa
        0x7f060070
        0x0
        -0x1
        0x5
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x1
        0x0
        0x0
        0x12
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1e
    .array-data 4
        0xa
        0x0
        0x1d
        0xb
        0x7f060070
        0x0
        0x3
        0x0
        0x5
        0x1
        0xf
        0xb
        0x7f060070
        0x0
        -0x1
        0x5
        0x0
        0xf
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x2
        0x0
        0x0
        0x16
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1f
    .array-data 4
        0xb
        0x0
        0x1e
        0xa
        0x7f060072
        0x0
        0x2
        0x1
        0x1
        0x1
        0x15
        0xc
        0x7f060081
        0x0
        -0x1
        -0x1
        0x0
        0x16
        0xb
        0x7f060070
        0x0
        -0x1
        0x4
        0x3
        0x10
        0x7f060070
        0x1
        0x0
        0x0
        0x1b
        0x7f060066
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->isResDrawBack:Z

    const/16 v0, 0x22

    new-array v1, v0, [I

    .line 534
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_0:[I

    new-array v1, v0, [I

    .line 543
    fill-array-data v1, :array_1

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_1:[I

    new-array v1, v0, [I

    .line 553
    fill-array-data v1, :array_2

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_2:[I

    new-array v1, v0, [I

    .line 562
    fill-array-data v1, :array_3

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_3:[I

    new-array v1, v0, [I

    .line 571
    fill-array-data v1, :array_4

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_4:[I

    new-array v1, v0, [I

    .line 581
    fill-array-data v1, :array_5

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_5:[I

    new-array v1, v0, [I

    .line 590
    fill-array-data v1, :array_6

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_6:[I

    new-array v1, v0, [I

    .line 599
    fill-array-data v1, :array_7

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_7:[I

    new-array v1, v0, [I

    .line 612
    fill-array-data v1, :array_8

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_8:[I

    new-array v1, v0, [I

    .line 620
    fill-array-data v1, :array_9

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_9:[I

    new-array v1, v0, [I

    .line 630
    fill-array-data v1, :array_a

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_10:[I

    new-array v1, v0, [I

    .line 640
    fill-array-data v1, :array_b

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_11:[I

    new-array v1, v0, [I

    .line 649
    fill-array-data v1, :array_c

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_12:[I

    new-array v1, v0, [I

    .line 658
    fill-array-data v1, :array_d

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_13:[I

    new-array v1, v0, [I

    .line 666
    fill-array-data v1, :array_e

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_14:[I

    new-array v1, v0, [I

    .line 674
    fill-array-data v1, :array_f

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_15:[I

    .line 682
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    new-array v1, v0, [I

    .line 746
    fill-array-data v1, :array_10

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_Z:[I

    new-array v1, v0, [I

    .line 755
    fill-array-data v1, :array_11

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_0:[I

    new-array v1, v0, [I

    .line 764
    fill-array-data v1, :array_12

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_1:[I

    new-array v1, v0, [I

    .line 774
    fill-array-data v1, :array_13

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_2:[I

    new-array v1, v0, [I

    .line 791
    fill-array-data v1, :array_14

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_4:[I

    new-array v1, v0, [I

    .line 800
    fill-array-data v1, :array_15

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_5:[I

    new-array v1, v0, [I

    .line 809
    fill-array-data v1, :array_16

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_6:[I

    new-array v1, v0, [I

    .line 818
    fill-array-data v1, :array_17

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_7:[I

    new-array v1, v0, [I

    .line 831
    fill-array-data v1, :array_18

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_8:[I

    new-array v1, v0, [I

    .line 839
    fill-array-data v1, :array_19

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_9:[I

    new-array v1, v0, [I

    .line 849
    fill-array-data v1, :array_1a

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_10:[I

    new-array v1, v0, [I

    .line 859
    fill-array-data v1, :array_1b

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_11:[I

    new-array v1, v0, [I

    .line 868
    fill-array-data v1, :array_1c

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_12:[I

    new-array v1, v0, [I

    .line 877
    fill-array-data v1, :array_1d

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_13:[I

    new-array v1, v0, [I

    .line 885
    fill-array-data v1, :array_1e

    iput-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_14:[I

    new-array v0, v0, [I

    .line 893
    fill-array-data v0, :array_1f

    iput-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_15:[I

    .line 44
    iput-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string p1, "pref_Quran_Zubri"

    .line 47
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 48
    invoke-direct {p0}, Ling/galgaev/quran/common/ThemeFontsConfig;->makeThemelist_Zubri()V

    goto :goto_0

    .line 50
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/ThemeFontsConfig;->makeThemelist()V

    :goto_0
    return-void

    :array_0
    .array-data 4
        0x1
        0x0
        0x17
        0xc
        0x7f060070
        0x1
        0x2
        0x1
        -0x1
        0x1
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x3
        0xf
        0x7f06002d
        0x0
        0x0
        0xa
        0x0
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1
    .array-data 4
        0x2
        0x0
        0x1e
        0xa
        0x7f060081
        0x1
        0x4
        0x0
        -0x1
        0x1
        0x12
        0xa
        0x7f060071
        0x0
        0x1
        0x2
        0x0
        0x14
        0xa
        0x7f060073
        0x0
        0x1
        0xb
        0x1
        0x11
        0x7f060030
        0x2
        0x2
        0x0
        0x1
        0x7f060081
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_2
    .array-data 4
        0xb
        0x0
        0x21
        0x9
        0x7f060072
        0x1
        0x3
        0x0
        0xf
        0x0
        0x18
        0xa
        0x7f060083
        0x1
        0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060072
        0x0
        0x1
        0x15
        0x0
        0x11
        0x7f060072
        0x2
        0x0
        0x1e
        0x9
        0x7f060064
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_3
    .array-data 4
        0x8
        0x0
        0x1e
        0xa
        0x7f060070
        0x1
        0x5
        0x0
        0x17
        0x1
        0x10
        0xc
        0x7f060070
        0x0
        0x1
        0x17
        0x0
        0x10
        0xb
        0x7f060070
        0x0
        0x1
        -0x1
        0x3
        0xd
        0x7f060064
        0x0
        0x0
        0x28
        0x2a
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_4
    .array-data 4
        0x8
        0x0
        0x1c
        0xd
        0x7f060070
        0x1
        0x5
        0x0
        0x1
        0x1
        0xe
        0xc
        0x7f060081
        0x0
        0x2
        -0x1
        0x0
        0x10
        0x9
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x1
        0x0
        0x0
        0x2b
        0x7f0600f4
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_5
    .array-data 4
        0x8
        0x0
        0x1e
        0xa
        0x7f060070
        0x0
        0x8
        0x0
        0x3
        0x1
        0x14
        0x9
        0x7f060081
        0x0
        0x1
        0x6
        0x0
        0x16
        0x8
        0x7f060080
        0x0
        0x1
        0xe
        0x1
        0xf
        0x7f060081
        0x1
        0x1
        0xf
        0x8
        0x7f060079
        0x7f060079
        0x7f060079
        0xa
    .end array-data

    :array_6
    .array-data 4
        0xa
        0x0
        0x28
        0xb
        0x7f06007d
        0x1
        0x3
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f060072
        0x0
        -0x1
        0x12
        0x0
        0x1c
        0xb
        0x7f060072
        0x0
        0x1
        0xf
        0x0
        0x13
        0x7f060074
        0x2
        0x0
        0x0
        0x1e
        0x7f060072
        0x7f0600f4
        0x7f0600f4
        0x3
    .end array-data

    :array_7
    .array-data 4
        0x9
        0x0
        0x17
        0xf
        0x7f060070
        0x1
        0x1
        0x0
        0x12
        0x1
        0x10
        0xc
        0x7f060070
        0x0
        0x1
        0x6
        0x1
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        0xb
        0x3
        0xd
        0x7f06002c
        0x2
        0x0
        0x7
        0x1c
        0x7f0600f4
        0x7f0600f4
        0x7f0600e7
        0x2
    .end array-data

    :array_8
    .array-data 4
        0x4
        0x0
        0x2d
        0xb
        0x7f060081
        0x0
        0x1
        0x0
        0x2
        0x0
        0x18
        0xb
        0x7f06007c
        0x0
        0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        0x1
        0xf
        0x3
        0xf
        0x7f06001b
        0x1
        0x0
        0x0
        0x5
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_9
    .array-data 4
        0x8
        0x0
        0x22
        0xa
        0x7f060077
        0x1
        0x8
        0x0
        0x14
        0x1
        0x20
        0x7
        0x7f060075
        0x0
        0x1
        0x6
        0x0
        0x16
        0xb
        0x7f06007c
        0x0
        0x1
        0x13
        0x3
        0x12
        0x7f060078
        0x2
        0x0
        0x11
        0x3
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_a
    .array-data 4
        0xb
        0x0
        0x1e
        0xa
        0x7f060072
        0x1
        0x2
        0x0
        0x6
        0x1
        0x11
        0xa
        0x7f060080
        0x0
        0x1
        0x3
        0x0
        0x16
        0x9
        0x7f060083
        0x0
        0x1
        0x10
        0x0
        0x14
        0x7f060070
        0x0
        0x0
        0xa
        0xc
        0x7f060070
        0x7f060070
        0x7f060070
        0x0
    .end array-data

    :array_b
    .array-data 4
        0x2
        0x0
        0x19
        0xa
        0x7f060070
        0x1
        0x4
        0x0
        0x11
        0x0
        0x13
        0xb
        0x7f060070
        0x1
        0x1
        -0x1
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        0x1
        0x15
        0x1
        0x12
        0x7f060070
        0x0
        0x0
        0x3c
        0x6
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_c
    .array-data 4
        0x8
        0x0
        0x17
        0xd
        0x7f0600f9
        0x1
        0x2
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0x2
        0x0
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0xa
        0x3
        0xe
        0x7f06008a
        0x1
        0x1
        0x0
        0x28
        0x7f0600f4
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_d
    .array-data 4
        0xb
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        0x3
        0x1
        0x19
        0x1
        0xe
        0xa
        0x7f060070
        0x0
        0x0
        0x5
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        0x0
        -0x1
        0x0
        0xa
        0x7f060070
        0x1
        0x0
        0x0
        0x12
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_e
    .array-data 4
        0xa
        0x0
        0x1d
        0xb
        0x7f060070
        0x0
        0x3
        0x0
        0x5
        0x1
        0xf
        0xb
        0x7f060070
        0x0
        0x1
        0x5
        0x0
        0xf
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x2
        0x0
        0x5
        0x16
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_f
    .array-data 4
        0xb
        0x0
        0x1e
        0xa
        0x7f060072
        0x0
        0x2
        0x1
        0x1
        0x1
        0x15
        0xc
        0x7f060081
        0x0
        -0x1
        -0x1
        0x0
        0x16
        0xb
        0x7f060070
        0x0
        0x2
        0x4
        0x3
        0x10
        0x7f060070
        0x1
        0x0
        0x0
        0x1b
        0x7f060066
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_10
    .array-data 4
        0x8
        0x0
        0x1a
        0xa
        0x7f060070
        0x1
        0x5
        0x0
        -0x1
        0x1
        0xf
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xb
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x3
        0xf
        0x7f06002d
        0x0
        0x0
        0x0
        0xf
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_11
    .array-data 4
        0x8
        0x0
        0x17
        0xd
        0x7f060070
        0x0
        0x8
        0x1
        -0x1
        0x1
        0xb
        0xa
        0x7f060070
        0x0
        0x1
        -0x1
        0x0
        0xd
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x3
        0xf
        0x7f06002d
        0x0
        0x0
        0x0
        0x0
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_12
    .array-data 4
        0x2
        0x0
        0x1e
        0xa
        0x7f060081
        0x1
        0x8
        0x0
        -0x1
        0x1
        0xc
        0xa
        0x7f060071
        0x0
        0x2
        0x2
        0x0
        0x14
        0xa
        0x7f060073
        0x0
        -0x1
        0xb
        0x1
        0x11
        0x7f060030
        0x2
        0x2
        0x0
        0x1
        0x7f060081
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_13
    .array-data 4
        0xa
        0x0
        0x21
        0xd
        0x7f060072
        0x1
        0x3
        0x0
        0xf
        0x0
        0x18
        0xa
        0x7f060083
        0x1
        -0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060072
        0x0
        -0x1
        0x15
        0x0
        0x11
        0x7f060072
        0x2
        0x0
        0x0
        0x9
        0x7f060064
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_14
    .array-data 4
        0xb
        0x0
        0x18
        0xa
        0x7f060072
        0x0
        0x6
        0x1
        0x1
        0x1
        0xe
        0xc
        0x7f060081
        0x0
        -0x1
        -0x1
        0x0
        0x10
        0x9
        0x7f060070
        0x0
        -0x1
        0x4
        0x3
        0xe
        0x7f060070
        0x1
        0x0
        0x0
        0x9
        0x7f060066
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_15
    .array-data 4
        0x8
        0x0
        0x1c
        0xa
        0x7f060078
        0x0
        0x7
        0x0
        0x3
        0x1
        0x14
        0x9
        0x7f060081
        0x0
        -0x1
        0x6
        0x0
        0x16
        0x8
        0x7f060080
        0x0
        -0x1
        0xe
        0x1
        0xf
        0x7f060081
        0x1
        0x1
        0x0
        0x8
        0x7f060079
        0x7f060079
        0x7f060079
        0xa
    .end array-data

    :array_16
    .array-data 4
        0x3
        0x0
        0x28
        0xb
        0x7f06007d
        0x1
        0x7
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f060072
        0x0
        -0x1
        0x12
        0x0
        0x1c
        0xb
        0x7f060072
        0x0
        -0x1
        0xf
        0x0
        0x13
        0x7f060074
        0x2
        0x0
        0x0
        0x1e
        0x7f060072
        0x7f0600f4
        0x7f0600f4
        0x3
    .end array-data

    :array_17
    .array-data 4
        0xc
        0x0
        0x17
        0xf
        0x7f060070
        0x1
        0x1
        0x0
        0x12
        0x1
        0x10
        0xc
        0x7f060070
        0x0
        -0x1
        0x6
        0x1
        0x10
        0xa
        0x7f060070
        0x0
        -0x1
        0xb
        0x3
        0xd
        0x7f06002c
        0x2
        0x0
        0x0
        0x1c
        0x7f0600f4
        0x7f0600f4
        0x7f0600e7
        0x2
    .end array-data

    :array_18
    .array-data 4
        0x3
        0x0
        0x2d
        0xb
        0x7f060081
        0x0
        0x1
        0x0
        0x2
        0x0
        0x18
        0xb
        0x7f06007c
        0x0
        -0x1
        0x3
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        -0x1
        0xf
        0x3
        0xf
        0x7f06001b
        0x1
        0x0
        0x0
        0x5
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_19
    .array-data 4
        0x3
        0x0
        0x22
        0xa
        0x7f060077
        0x1
        0x1
        0x0
        0x14
        0x1
        0x20
        0x7
        0x7f060075
        0x0
        -0x1
        0x6
        0x0
        0x16
        0xb
        0x7f06007c
        0x0
        -0x1
        0x13
        0x3
        0x12
        0x7f060078
        0x2
        0x0
        0x0
        0x3
        0x7f060086
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_1a
    .array-data 4
        0xd
        0x0
        0x1e
        0xa
        0x7f060072
        0x1
        0x2
        0x0
        0x6
        0x1
        0x11
        0xa
        0x7f060080
        0x0
        -0x1
        0x3
        0x0
        0x16
        0x9
        0x7f060083
        0x0
        -0x1
        0x10
        0x0
        0x14
        0x7f060070
        0x0
        0x0
        0x0
        0xc
        0x7f060070
        0x7f060070
        0x7f060070
        0x0
    .end array-data

    :array_1b
    .array-data 4
        0x5
        0x0
        0x19
        0xa
        0x7f060070
        0x0
        0x2
        0x0
        0x11
        0x0
        0x13
        0xb
        0x7f060070
        0x1
        -0x1
        -0x1
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        -0x1
        0x15
        0x1
        0x12
        0x7f060070
        0x0
        0x0
        0x0
        0x6
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1c
    .array-data 4
        0xd
        0x0
        0x17
        0xd
        0x7f0600f9
        0x1
        0x2
        0x0
        -0x1
        0x1
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0x2
        0x0
        0x10
        0xa
        0x7f0600f9
        0x0
        -0x1
        0xa
        0x3
        0xe
        0x7f06008a
        0x1
        0x1
        0x0
        0x28
        0x7f0600f4
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data

    :array_1d
    .array-data 4
        0xb
        0x0
        0x18
        0xa
        0x7f060070
        0x0
        0x3
        0x1
        0x19
        0x1
        0xe
        0xa
        0x7f060070
        0x0
        -0x1
        0x5
        0x0
        0x10
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x1
        0x0
        0x0
        0x12
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1e
    .array-data 4
        0xa
        0x0
        0x1d
        0xb
        0x7f060070
        0x0
        0x3
        0x0
        0x5
        0x1
        0xf
        0xb
        0x7f060070
        0x0
        -0x1
        0x5
        0x0
        0xf
        0xa
        0x7f060070
        0x0
        -0x1
        -0x1
        0x0
        0xa
        0x7f060070
        0x2
        0x0
        0x0
        0x16
        0x7f060064
        0x7f060063
        0x7f060063
        0x1
    .end array-data

    :array_1f
    .array-data 4
        0xb
        0x0
        0x1e
        0xa
        0x7f060072
        0x0
        0x2
        0x1
        0x1
        0x1
        0x15
        0xc
        0x7f060081
        0x0
        -0x1
        -0x1
        0x0
        0x16
        0xb
        0x7f060070
        0x0
        -0x1
        0x4
        0x3
        0x10
        0x7f060070
        0x1
        0x0
        0x0
        0x1b
        0x7f060066
        0x7f0600f4
        0x7f0600f4
        0x1
    .end array-data
.end method

.method private FontNumerator(I)Ljava/lang/String;
    .locals 4

    const-string v0, ".ttf"

    const/16 v1, 0x64

    if-le p1, v1, :cond_0

    .line 390
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fonts/Quran_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr p1, v1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ge p1, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    and-int/2addr v1, v2

    if-eqz v1, :cond_3

    .line 394
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fonts/Ru_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const-string p1, ""

    return-object p1
.end method

.method private inCentre(Ljava/lang/String;ILandroid/content/SharedPreferences$Editor;)V
    .locals 2

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "Centre"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 364
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "CentreBOOLEAN"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p3, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private makeThemelist()V
    .locals 2

    .line 685
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_0:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 686
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_1:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 687
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_2:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 688
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_3:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 689
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_4:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 690
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_5:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 691
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_6:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 692
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_7:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 693
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_8:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 694
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_9:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 695
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_10:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 696
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_11:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 697
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_12:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 698
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_13:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 699
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_14:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 700
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_15:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private makeThemelist_Zubri()V
    .locals 2

    .line 705
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_Z:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 706
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_0:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 707
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_1:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 708
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_2:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 710
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_4:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 711
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_5:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 712
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_6:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 713
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_7:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 714
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_8:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 715
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_9:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 716
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_10:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 717
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_11:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 718
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_12:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 719
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_13:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 720
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_14:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 721
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->themeZubri_15:[I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private mushafQuran(ILandroid/content/SharedPreferences$Editor;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    const-string v1, "ArabVisibilityChb"

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 410
    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    .line 417
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    if-ne p1, v3, :cond_3

    .line 420
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const/4 v3, 0x3

    if-ne p1, v3, :cond_4

    .line 423
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_4
    const/4 v3, 0x4

    if-ne p1, v3, :cond_5

    .line 426
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_5
    const/4 v3, 0x5

    if-ne p1, v3, :cond_6

    .line 429
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_6
    const/4 v3, 0x6

    if-ne p1, v3, :cond_7

    .line 432
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 433
    iget-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-static {p1, v3, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->setDefWordChtec(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V

    goto :goto_0

    :cond_7
    const/4 v3, 0x7

    if-ne p1, v3, :cond_8

    .line 435
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 436
    iget-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-static {p1, v3, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->setDefWordChtec(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V

    goto :goto_0

    :cond_8
    const/16 v3, 0x8

    if-ne p1, v3, :cond_9

    .line 438
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 439
    iget-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-static {p1, v3, p2}, Ling/galgaev/quran/dialog/DialogMushaf;->setDefWordChtec(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V

    .line 443
    :cond_9
    :goto_0
    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string p1, "Choose_Quran_text"

    .line 444
    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private opredilSysFontRU(I)Ljava/lang/String;
    .locals 2

    if-ltz p1, :cond_0

    .line 379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fonts/Ru_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".ttf"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method private saveFontsFonToBuffer(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    .locals 6

    .line 265
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 266
    iget-object v2, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "colorFont_Perevod"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 267
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v4, "colorFont_Tafsir"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 268
    iget-object v4, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v5, "colorFont_Numerator"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 270
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Buf_colorFont_arab"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Buf_colorFont_Perevod"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Buf_colorFont_Trans"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Buf_colorFont_Numerator"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 275
    iget-boolean v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->isResDrawBack:Z

    const-string v1, "Buf_fon_listmix"

    const-string v2, "fon_listmix"

    if-eqz v0, :cond_0

    .line 276
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "back_0"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 277
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 279
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const/high16 v3, -0x1000000

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 280
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 283
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "dynamicTheme"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Buf_dynamicTheme"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private setBoolean(I)Z
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 4

    .line 207
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v2, 0x50

    const/16 v3, 0x96

    invoke-direct {v0, v1, p1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method private smislPerevod(ILandroid/content/SharedPreferences$Editor;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    const-string v1, "PerevodVisibilityChb"

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 465
    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    .line 471
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    if-ne p1, v3, :cond_3

    .line 474
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const/4 v3, 0x3

    if-ne p1, v3, :cond_4

    .line 477
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 482
    :cond_4
    :goto_0
    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string p1, "Choose_Perevod"

    .line 483
    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method

.method private tafsir(ILandroid/content/SharedPreferences$Editor;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    const-string v1, "TransVisibilityChb"

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 497
    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    return-void

    :cond_1
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    .line 503
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    :cond_2
    const/4 v3, 0x2

    if-ne p1, v3, :cond_3

    .line 505
    sget-object p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 509
    :cond_3
    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string p1, "Choose_Tafsir"

    .line 510
    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method


# virtual methods
.method public chageTheme(I)V
    .locals 7

    .line 293
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->theme_ArrayLsit:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 295
    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "Group_Loading"

    const/4 v3, 0x1

    .line 297
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 298
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v4, 0x0

    const-string v5, "nightRead"

    .line 300
    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 303
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "fonts/Quran_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v0, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ".ttf"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ChooseFont_Arab"

    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 304
    aget v5, v0, v3

    const-string v6, "typeFont_Arab"

    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v5, 0x2

    .line 305
    aget v5, v0, v5

    const-string v6, "sizeFont_arab"

    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v5, 0x3

    .line 306
    aget v5, v0, v5

    const-string v6, "sizeInterval_arab"

    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 307
    iget-object v5, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/4 v6, 0x4

    aget v6, v0, v6

    invoke-static {v5, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    const-string v6, "colorFont_arab"

    invoke-interface {v1, v6, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v5, 0x5

    .line 308
    aget v5, v0, v5

    const-string v6, "Arab"

    invoke-direct {p0, v6, v5, v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->inCentre(Ljava/lang/String;ILandroid/content/SharedPreferences$Editor;)V

    const/4 v5, 0x6

    .line 309
    aget v5, v0, v5

    invoke-direct {p0, v5, v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->mushafQuran(ILandroid/content/SharedPreferences$Editor;)V

    const/4 v5, 0x7

    .line 310
    aget v5, v0, v5

    if-ne v5, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const-string v5, "ArabReshapeChb"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x8

    .line 314
    aget v3, v0, v3

    invoke-direct {p0, v3}, Ling/galgaev/quran/common/ThemeFontsConfig;->opredilSysFontRU(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "ChooseFont_Perevod"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x9

    .line 315
    aget v3, v0, v3

    const-string v5, "typeFont_Perevod"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0xa

    .line 316
    aget v3, v0, v3

    const-string v5, "sizeFont_Perevod"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0xb

    .line 317
    aget v3, v0, v3

    const-string v5, "sizeInterval_Perevod"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 318
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v5, 0xc

    aget v5, v0, v5

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    const-string v5, "colorFont_Perevod"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0xd

    .line 319
    aget v3, v0, v3

    const-string v5, "Perevod"

    invoke-direct {p0, v5, v3, v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->inCentre(Ljava/lang/String;ILandroid/content/SharedPreferences$Editor;)V

    const/16 v3, 0xe

    .line 320
    aget v3, v0, v3

    invoke-direct {p0, v3, v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->smislPerevod(ILandroid/content/SharedPreferences$Editor;)V

    const/16 v3, 0xf

    .line 324
    aget v3, v0, v3

    invoke-direct {p0, v3}, Ling/galgaev/quran/common/ThemeFontsConfig;->opredilSysFontRU(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "ChooseFont_Tafsir"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x10

    .line 325
    aget v3, v0, v3

    const-string v5, "typeFont_Tafsir"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x11

    .line 326
    aget v3, v0, v3

    const-string v5, "sizeFont_Tafsir"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x12

    .line 327
    aget v3, v0, v3

    const-string v5, "sizeInterval_Tafsir"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 328
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v5, 0x13

    aget v5, v0, v5

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    const-string v5, "colorFont_Tafsir"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x14

    .line 329
    aget v3, v0, v3

    const-string v5, "Trans"

    invoke-direct {p0, v5, v3, v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->inCentre(Ljava/lang/String;ILandroid/content/SharedPreferences$Editor;)V

    const/16 v3, 0x15

    .line 330
    aget v3, v0, v3

    invoke-direct {p0, v3, v1}, Ling/galgaev/quran/common/ThemeFontsConfig;->tafsir(ILandroid/content/SharedPreferences$Editor;)V

    .line 334
    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->FONT_KEY_NUMERATOR:Ljava/lang/String;

    const/16 v5, 0x16

    aget v5, v0, v5

    invoke-direct {p0, v5}, Ling/galgaev/quran/common/ThemeFontsConfig;->FontNumerator(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x17

    .line 335
    aget v3, v0, v3

    const-string v5, "typeFont_Numerator"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x18

    .line 336
    aget v3, v0, v3

    const-string v5, "sizeFont_Numerator"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 337
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v5, 0x19

    aget v5, v0, v5

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    const-string v5, "colorFont_Numerator"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x1a

    .line 338
    aget v3, v0, v3

    const-string v5, "NumeratorCentre"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x1b

    .line 339
    aget v3, v0, v3

    invoke-direct {p0, v3}, Ling/galgaev/quran/common/ThemeFontsConfig;->setBoolean(I)Z

    move-result v3

    const-string v5, "Style_Number_Arabic"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x1c

    .line 343
    aget v3, v0, v3

    const-string v5, "indent_text_group"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 344
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "back_"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x1d

    aget v5, v0, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "fon_listmix"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 345
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v5, 0x1e

    aget v5, v0, v5

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    const-string v5, "colorDividerCentr"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 346
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v5, 0x1f

    aget v5, v0, v5

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    const-string v5, "colorDividerLeft"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 347
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const/16 v5, 0x20

    aget v5, v0, v5

    invoke-static {v3, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    const-string v5, "colorDividerRight"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0x21

    .line 348
    aget v0, v0, v3

    const-string v3, "heightDivider"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "number_theme"

    .line 349
    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 351
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 354
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 356
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public dayNightSwitch()V
    .locals 1

    const/4 v0, 0x1

    .line 138
    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch(Z)V

    return-void
.end method

.method public dayNightSwitch(Z)V
    .locals 2

    .line 143
    iput-boolean p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->isResDrawBack:Z

    .line 145
    iget-object p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v0, "nightRead"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->nightRead:Z

    .line 147
    iget-boolean p1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->nightRead:Z

    if-eqz p1, :cond_0

    .line 149
    invoke-virtual {p0}, Ling/galgaev/quran/common/ThemeFontsConfig;->setDAY()V

    goto :goto_0

    .line 151
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/ThemeFontsConfig;->setNIGHT()V

    :goto_0
    return-void
.end method

.method public quranImagesSwitch()V
    .locals 5

    .line 87
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "PNGVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 88
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    if-eqz v0, :cond_0

    .line 91
    invoke-interface {v3, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    .line 92
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->showToast(Ljava/lang/String;)V

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    invoke-static {v4}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "png/70_22.png"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 98
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 99
    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x2

    const-string v4, "openFrag"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 100
    iget-object v1, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 102
    invoke-interface {v3, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v0, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u0412\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    .line 103
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->showToast(Ljava/lang/String;)V

    .line 107
    :goto_0
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setDAY()V
    .locals 11

    .line 219
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "Group_Loading"

    const/4 v2, 0x1

    .line 220
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 221
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v2, 0x0

    const-string v3, "nightRead"

    .line 223
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v3, "_night"

    .line 224
    invoke-direct {p0, v0, v3}, Ling/galgaev/quran/common/ThemeFontsConfig;->saveFontsFonToBuffer(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    .line 226
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v4, "Buf_dynamicTheme_day"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "dynamicTheme"

    .line 227
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 235
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const v4, -0xcdcdce

    const-string v5, "Buf_colorFont_arab_day"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 236
    iget-object v5, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v6, "Buf_colorFont_Perevod_day"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 237
    iget-object v6, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v7, "Buf_colorFont_Trans_day"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 238
    iget-object v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v8, "Buf_colorFont_Numerator_day"

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 241
    iget-boolean v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->isResDrawBack:Z

    const-string v8, "fon_listmix"

    const-string v9, "Buf_fon_listmix_day"

    if-eqz v7, :cond_0

    .line 242
    iget-object v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v10, "back_0"

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 243
    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 245
    :cond_0
    iget-object v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const v10, -0x50506

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 246
    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :goto_0
    const-string v7, "colorFont_arab"

    .line 249
    invoke-interface {v0, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "colorFont_Perevod"

    .line 250
    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "colorFont_Tafsir"

    .line 251
    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "colorFont_Numerator"

    .line 252
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 255
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 257
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 258
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setNIGHT()V
    .locals 11

    .line 163
    iget-object v0, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "Group_Loading"

    .line 164
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 165
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v3, "nightRead"

    .line 168
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    const-string v3, "dynamicTheme"

    .line 169
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v3, "_day"

    .line 171
    invoke-direct {p0, v0, v3}, Ling/galgaev/quran/common/ThemeFontsConfig;->saveFontsFonToBuffer(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    .line 179
    iget-object v3, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const v4, -0x59595a

    const-string v5, "Buf_colorFont_arab_night"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 180
    iget-object v5, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const v6, -0x666667

    const-string v7, "Buf_colorFont_Perevod_night"

    invoke-interface {v5, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 181
    iget-object v6, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v7, "Buf_colorFont_Trans_night"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 182
    iget-object v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v8, "Buf_colorFont_Numerator_night"

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 185
    iget-boolean v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->isResDrawBack:Z

    const-string v8, "fon_listmix"

    const-string v9, "Buf_fon_listmix_night"

    if-eqz v7, :cond_0

    .line 186
    iget-object v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v10, "listmix_back_night"

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 187
    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 189
    :cond_0
    iget-object v7, p0, Ling/galgaev/quran/common/ThemeFontsConfig;->sp_Menu:Landroid/content/SharedPreferences;

    const v10, -0xe8e8e9

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 190
    invoke-interface {v0, v8, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :goto_0
    const-string v7, "colorFont_arab"

    .line 193
    invoke-interface {v0, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "colorFont_Perevod"

    .line 194
    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "colorFont_Tafsir"

    .line 195
    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v3, "colorFont_Numerator"

    .line 196
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 199
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 201
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 202
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
