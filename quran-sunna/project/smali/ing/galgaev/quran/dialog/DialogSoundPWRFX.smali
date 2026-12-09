.class public Ling/galgaev/quran/dialog/DialogSoundPWRFX;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "DialogSoundPWRFX.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# static fields
.field public static final COMPRES_PRST_1:[F

.field public static final COMPRES_PRST_2:[F

.field public static final COMPRES_PRST_3:[F

.field public static final COMP_RATIO_VALS:[F

.field public static final DEF_COMPRES:[F

.field public static final DEF_ECHO:[F

.field public static final DEF_EQ3:[F

.field public static final DEF_REVERB:[F

.field public static final ECHO_PRST_1:[F

.field public static final ECHO_PRST_2:[F

.field public static final ECHO_PRST_3:[F

.field private static EQ3_OnKey:Ljava/lang/String; = "EQ3_ON"

.field public static final KEY_TEMPO:Ljava/lang/String; = "slowdownTempo"

.field public static OFF:F = 100.01f

.field public static ON:F = 111.11f

.field private static compAttackSecKey:Ljava/lang/String; = "compAttackSec"

.field private static compHpCutOffHzKey:Ljava/lang/String; = "compHpCutOffHz"

.field private static compInputGainDbKey:Ljava/lang/String; = "compInputGainDb"

.field private static compOnKey:Ljava/lang/String; = "CompON"

.field private static compOutputGainDbKey:Ljava/lang/String; = "compOutputGainDb"

.field private static compRatioKey:Ljava/lang/String; = "compRatio"

.field private static compReleaseSecKey:Ljava/lang/String; = "compReleaseSec"

.field private static compThresholdKey:Ljava/lang/String; = "compThreshold"

.field private static compWetKey:Ljava/lang/String; = "compWet"

.field private static echoBeatsKey:Ljava/lang/String; = "echoBeats"

.field private static echoBmpKey:Ljava/lang/String; = "echoBmp"

.field private static echoDecayKey:Ljava/lang/String; = "echoDecay"

.field private static echoDryKey:Ljava/lang/String; = "echoDry"

.field private static echoOnKey:Ljava/lang/String; = "EchoON"

.field private static echoWetKey:Ljava/lang/String; = "echoWet"

.field private static eqHighKey:Ljava/lang/String; = "eqHigh"

.field private static eqLowKey:Ljava/lang/String; = "eqLow"

.field private static eqMidKey:Ljava/lang/String; = "eqMid"

.field private static reverOnKey:Ljava/lang/String; = "ReverON"

.field private static reverbDampKey:Ljava/lang/String; = "reverbDamp"

.field private static reverbMixKey:Ljava/lang/String; = "reverbMix"

.field private static reverbRoomSizeKey:Ljava/lang/String; = "reverbRoomSize"

.field private static reverbWidthKey:Ljava/lang/String; = "reverbWidth"


# instance fields
.field private final EQ3_PRST_1:[F

.field private final EQ3_PRST_2:[F

.field private final EQ3_PRST_3:[F

.field final LOG_TAG:Ljava/lang/String;

.field PRSTS_1:[[F

.field PRSTS_2:[[F

.field PRSTS_3:[[F

.field PRSTS_ALL:[[[F

.field PRSTS_DEF:[[F

.field private final REVERB_PRST_1:[F

.field private final REVERB_PRST_2:[F

.field private final REVERB_PRST_3:[F

.field private final REVERB_PRST_4:[F

.field private compAttackSec:F

.field private compHpCutOffHz:F

.field private compInputGainDb:F

.field private compOutputGainDb:F

.field private compRatio:F

.field private compReleaseSec:F

.field private compThreshold:F

.field private compWet:F

.field private echoBeats:F

.field private echoBmp:F

.field private echoDecay:F

.field private echoDry:F

.field private echoWet:F

.field private eqHigh:F

.field private eqLow:F

.field private eqMid:F

.field private isCompOn:Z

.field private isEQ3On:Z

.field private isEchoOn:Z

.field isFirstStart:Z

.field private isReverOn:Z

.field private isUserChangesPrefs:Z

.field prishol_Ot:Ljava/lang/String;

.field private reverbDamp:F

.field private reverbMix:F

.field private reverbRoomSize:F

.field private reverbWidth:F

.field sPref:Landroid/content/SharedPreferences;

.field private slowdownTempo:F

.field private spinner:Landroid/widget/Spinner;

.field switchListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/4 v0, 0x6

    new-array v1, v0, [F

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v1, v2

    const/4 v4, 0x1

    const v5, 0x3e3851ec    # 0.18f

    aput v5, v1, v4

    const/4 v5, 0x2

    const/high16 v6, 0x42f00000    # 120.0f

    aput v6, v1, v5

    const/4 v6, 0x3

    const v7, 0x3fcccccd    # 1.6f

    aput v7, v1, v6

    const v7, 0x3f19999a    # 0.6f

    const/4 v8, 0x4

    aput v7, v1, v8

    .line 40
    sget v9, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->OFF:F

    const/4 v10, 0x5

    aput v9, v1, v10

    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    new-array v1, v0, [F

    aput v3, v1, v2

    const v11, 0x3ee147ae    # 0.44f

    aput v11, v1, v4

    const/high16 v11, 0x42fa0000    # 125.0f

    aput v11, v1, v5

    const v11, 0x3f2b851f    # 0.67f

    aput v11, v1, v6

    const v11, 0x3ee66666    # 0.45f

    aput v11, v1, v8

    aput v9, v1, v10

    .line 43
    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ECHO_PRST_1:[F

    new-array v1, v0, [F

    aput v3, v1, v2

    const v11, 0x3f0ccccd    # 0.55f

    aput v11, v1, v4

    const/high16 v11, 0x430c0000    # 140.0f

    aput v11, v1, v5

    const v11, 0x3f35c28f    # 0.71f

    aput v11, v1, v6

    const v11, 0x3ecccccd    # 0.4f

    aput v11, v1, v8

    aput v9, v1, v10

    .line 44
    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ECHO_PRST_2:[F

    new-array v1, v0, [F

    aput v3, v1, v2

    aput v7, v1, v4

    const/high16 v7, 0x42dc0000    # 110.0f

    aput v7, v1, v5

    aput v3, v1, v6

    const v7, 0x3e99999a    # 0.3f

    aput v7, v1, v8

    aput v9, v1, v10

    .line 45
    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ECHO_PRST_3:[F

    new-array v1, v10, [F

    const v9, 0x3d23d70a    # 0.04f

    aput v9, v1, v2

    const v9, 0x3f4ccccd    # 0.8f

    aput v9, v1, v4

    aput v7, v1, v5

    const v9, 0x3f3ae148    # 0.73f

    aput v9, v1, v6

    .line 48
    sget v9, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ON:F

    aput v9, v1, v8

    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    new-array v1, v8, [F

    const v11, 0x3f666666    # 0.9f

    aput v11, v1, v2

    const v11, 0x3f8ccccd    # 1.1f

    aput v11, v1, v4

    aput v3, v1, v5

    aput v9, v1, v6

    .line 58
    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_EQ3:[F

    const/16 v1, 0x9

    new-array v11, v1, [F

    const/4 v12, 0x0

    aput v12, v11, v2

    aput v12, v11, v4

    aput v3, v11, v5

    const v13, 0x3b449ba6    # 0.003f

    aput v13, v11, v6

    aput v7, v11, v8

    const/high16 v13, 0x40400000    # 3.0f

    aput v13, v11, v10

    aput v12, v11, v0

    const/4 v13, 0x7

    aput v12, v11, v13

    const/16 v14, 0x8

    aput v9, v11, v14

    .line 66
    sput-object v11, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    new-array v11, v1, [F

    aput v12, v11, v2

    aput v12, v11, v4

    aput v3, v11, v5

    const v15, 0x3b449ba6    # 0.003f

    aput v15, v11, v6

    aput v7, v11, v8

    const/high16 v7, 0x40a00000    # 5.0f

    aput v7, v11, v10

    const/high16 v15, -0x3ee00000    # -10.0f

    aput v15, v11, v0

    const v15, 0x44898000    # 1100.0f

    aput v15, v11, v13

    aput v9, v11, v14

    .line 69
    sput-object v11, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMPRES_PRST_1:[F

    new-array v11, v1, [F

    const/high16 v15, 0x40000000    # 2.0f

    aput v15, v11, v2

    aput v12, v11, v4

    aput v3, v11, v5

    const v15, 0x3c23d70a    # 0.01f

    aput v15, v11, v6

    const v15, 0x3e4ccccd    # 0.2f

    aput v15, v11, v8

    aput v7, v11, v10

    const/high16 v15, -0x3f200000    # -7.0f

    aput v15, v11, v0

    aput v3, v11, v13

    aput v9, v11, v14

    .line 70
    sput-object v11, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMPRES_PRST_2:[F

    new-array v1, v1, [F

    aput v12, v1, v2

    aput v12, v1, v4

    aput v3, v1, v5

    const v2, 0x3c23d70a    # 0.01f

    aput v2, v1, v6

    const v2, 0x3e4ccccd    # 0.2f

    aput v2, v1, v8

    aput v7, v1, v10

    const/high16 v2, -0x3f200000    # -7.0f

    aput v2, v1, v0

    aput v3, v1, v13

    aput v9, v1, v14

    .line 71
    sput-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMPRES_PRST_3:[F

    new-array v0, v0, [F

    .line 363
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMP_RATIO_VALS:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
        0x40400000    # 3.0f
        0x40800000    # 4.0f
        0x40a00000    # 5.0f
        0x41200000    # 10.0f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 13

    .line 27
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 29
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->LOG_TAG:Ljava/lang/String;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 37
    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->slowdownTempo:F

    const/4 v1, 0x5

    new-array v2, v1, [F

    const/4 v3, 0x0

    const v4, 0x3d8f5c29    # 0.07f

    aput v4, v2, v3

    const v4, 0x3f47ae14    # 0.78f

    const/4 v5, 0x1

    aput v4, v2, v5

    const v6, 0x3df5c28f    # 0.12f

    const/4 v7, 0x2

    aput v6, v2, v7

    const v8, 0x3f59999a    # 0.85f

    const/4 v9, 0x3

    aput v8, v2, v9

    .line 51
    sget v10, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ON:F

    const/4 v11, 0x4

    aput v10, v2, v11

    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_1:[F

    new-array v2, v1, [F

    const v12, 0x3d23d70a    # 0.04f

    aput v12, v2, v3

    const/high16 v12, 0x3f000000    # 0.5f

    aput v12, v2, v5

    const v12, 0x3eae147b    # 0.34f

    aput v12, v2, v7

    const v12, 0x3f6147ae    # 0.88f

    aput v12, v2, v9

    aput v10, v2, v11

    .line 52
    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_2:[F

    new-array v2, v1, [F

    const v12, 0x3dcccccd    # 0.1f

    aput v12, v2, v3

    aput v4, v2, v5

    const v4, 0x3e19999a    # 0.15f

    aput v4, v2, v7

    aput v8, v2, v9

    aput v10, v2, v11

    .line 53
    iput-object v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_3:[F

    new-array v1, v1, [F

    aput v6, v1, v3

    const v2, 0x3f333333    # 0.7f

    aput v2, v1, v5

    aput v12, v1, v7

    const v2, 0x3f4ccccd    # 0.8f

    aput v2, v1, v9

    aput v10, v1, v11

    .line 54
    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_4:[F

    new-array v1, v11, [F

    const v2, 0x3f51eb85    # 0.82f

    aput v2, v1, v3

    const v2, 0x3f91eb85    # 1.14f

    aput v2, v1, v5

    const v2, 0x3f8ccccd    # 1.1f

    aput v2, v1, v7

    aput v10, v1, v9

    .line 61
    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_PRST_1:[F

    new-array v1, v11, [F

    const v4, 0x3f19999a    # 0.6f

    aput v4, v1, v3

    aput v0, v1, v5

    const v0, 0x3fa66666    # 1.3f

    aput v0, v1, v7

    aput v10, v1, v9

    .line 62
    iput-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_PRST_2:[F

    new-array v0, v11, [F

    aput v4, v0, v3

    const v1, 0x3f99999a    # 1.2f

    aput v1, v0, v5

    aput v2, v0, v7

    aput v10, v0, v9

    .line 63
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_PRST_3:[F

    new-array v0, v11, [[F

    .line 73
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_EQ3:[F

    aput-object v1, v0, v3

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aput-object v1, v0, v5

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aput-object v1, v0, v7

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aput-object v1, v0, v9

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_DEF:[[F

    new-array v0, v11, [[F

    .line 74
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_PRST_1:[F

    aput-object v1, v0, v3

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMPRES_PRST_1:[F

    aput-object v1, v0, v5

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_1:[F

    aput-object v1, v0, v7

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ECHO_PRST_1:[F

    aput-object v1, v0, v9

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_1:[[F

    new-array v0, v11, [[F

    .line 75
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_PRST_2:[F

    aput-object v1, v0, v3

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMPRES_PRST_2:[F

    aput-object v1, v0, v5

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_2:[F

    aput-object v1, v0, v7

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ECHO_PRST_2:[F

    aput-object v1, v0, v9

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_2:[[F

    new-array v0, v11, [[F

    .line 76
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_PRST_3:[F

    aput-object v1, v0, v3

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->COMPRES_PRST_3:[F

    aput-object v1, v0, v5

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->REVERB_PRST_3:[F

    aput-object v1, v0, v7

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ECHO_PRST_3:[F

    aput-object v1, v0, v9

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_3:[[F

    new-array v0, v11, [[[F

    .line 77
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_DEF:[[F

    aput-object v1, v0, v3

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_1:[[F

    aput-object v1, v0, v5

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_2:[[F

    aput-object v1, v0, v7

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_3:[[F

    aput-object v1, v0, v9

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->PRSTS_ALL:[[[F

    .line 78
    iput-boolean v5, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isUserChangesPrefs:Z

    .line 425
    new-instance v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX$2;-><init>(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->switchListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    return-void
.end method

.method static synthetic access$002(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isUserChangesPrefs:Z

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->offAllFX()V

    return-void
.end method

.method static synthetic access$1000()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_OnKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1100()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1402(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    return p1
.end method

.method static synthetic access$1500()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoOnKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1600()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1700()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1800()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setSpinnerUserPref()V

    return-void
.end method

.method static synthetic access$2000()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2102(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    return p1
.end method

.method static synthetic access$2200()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOnKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2300()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2400()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2500()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2600()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2700()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2800()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2900()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverOnKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3000()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3102(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    return p1
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800(FFFFZ)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2, p3, p4}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    return-void
.end method

.method static synthetic access$902(Ling/galgaev/quran/dialog/DialogSoundPWRFX;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    return p1
.end method

.method public static getPWR_Pref(Landroid/content/SharedPreferences;)V
    .locals 19

    move-object/from16 v0, p0

    .line 771
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v7, 0x2

    aget v6, v6, v7

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v9, 0x3

    aget v8, v8, v9

    invoke-interface {v0, v6, v8}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v6

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverOnKey:Ljava/lang/String;

    invoke-interface {v0, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    invoke-static {v1, v2, v4, v6, v8}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    .line 772
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v4

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    invoke-interface {v0, v6, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_OnKey:Ljava/lang/String;

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-static {v1, v4, v2, v6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEQ(FFFZ)V

    .line 773
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v10

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v11

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v7

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v12

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v9

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v13

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v4, 0x4

    aget v2, v2, v4

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v6, 0x5

    aget v2, v2, v6

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v6, 0x6

    aget v2, v2, v6

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v6, 0x7

    aget v2, v2, v6

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v18

    invoke-static/range {v10 .. v18}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    .line 774
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v10

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v2, v2, v5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v11

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v2, v2, v7

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v12

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v2, v2, v9

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v13

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v2, v2, v4

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    invoke-static/range {v10 .. v15}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    return-void
.end method

.method private inflateTabTitle(Ljava/lang/String;I)Landroid/view/View;
    .locals 3

    .line 82
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0105

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0902ff

    .line 83
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f090301

    .line 84
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 86
    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 87
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private iniChildsTab_Four()V
    .locals 4

    const v0, 0x7f0902f7

    .line 392
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 393
    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 394
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->switchListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f090288

    .line 402
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 403
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDry:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 405
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090289

    .line 407
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 408
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWet:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 409
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090286

    .line 411
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 412
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmp:F

    const/high16 v3, 0x42700000    # 60.0f

    sub-float/2addr v1, v3

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 413
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090285

    .line 415
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 416
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeats:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 417
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090287

    .line 419
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 420
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecay:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 421
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private iniChildsTab_One()V
    .locals 3

    const v0, 0x7f0902c3

    .line 294
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 295
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->slowdownTempo:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    sub-float v1, v2, v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 297
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f0902f6

    .line 300
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 301
    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 302
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->switchListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f090283

    .line 304
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 305
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLow:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 307
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090284

    .line 309
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 310
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMid:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 311
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090282

    .line 313
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 314
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHigh:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 315
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private iniChildsTab_Three()V
    .locals 3

    const v0, 0x7f0902f8

    .line 368
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 369
    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 370
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->switchListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f090259

    .line 372
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 373
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMix:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 374
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09025b

    .line 376
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 377
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidth:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 378
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090258

    .line 380
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 381
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDamp:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 382
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09025a

    .line 384
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 385
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSize:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 386
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private iniChildsTab_Two()V
    .locals 4

    const v0, 0x7f0902f5

    .line 323
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 324
    iget-boolean v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 325
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->switchListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f090279

    .line 328
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 329
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDb:F

    const/high16 v2, 0x41c00000    # 24.0f

    add-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 331
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09027a

    .line 333
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 334
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDb:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 335
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09027e

    .line 337
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 338
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWet:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 339
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090277

    .line 341
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 342
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSec:F

    const v3, 0x38d1b717    # 1.0E-4f

    div-float/2addr v1, v3

    float-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 343
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09027c

    .line 345
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 346
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSec:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 347
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09027b

    .line 349
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 350
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatio:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 351
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09027d

    .line 353
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 354
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThreshold:F

    const/high16 v2, -0x40800000    # -1.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 355
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f090278

    .line 357
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 358
    iget v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHz:F

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 359
    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private initAllFxUI()V
    .locals 0

    .line 263
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_One()V

    .line 265
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_Two()V

    .line 267
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_Three()V

    .line 269
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_Four()V

    return-void
.end method

.method private offAllFX()V
    .locals 3

    .line 274
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 276
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverOnKey:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 277
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_OnKey:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 278
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 279
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 280
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 283
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-static {v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getPWR_Pref(Landroid/content/SharedPreferences;)V

    .line 285
    iput-boolean v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    iput-boolean v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    iput-boolean v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    iput-boolean v2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    .line 288
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->initAllFxUI()V

    return-void
.end method

.method public static native pwrCompressor(FFFFFFFFZ)V
.end method

.method public static native pwrPlayerEQ(FFFZ)V
.end method

.method public static native pwrPlayerEcho(FFFFFZ)V
.end method

.method private static native pwrPlayerFlanger(FFFZ)V
.end method

.method private static native pwrPlayerReverb(FFFFZ)V
.end method

.method public static native pwrPlayerSetTempo(F)V
.end method

.method private setSpinnerUserPref()V
    .locals 3

    .line 249
    iget-boolean v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isUserChangesPrefs:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 250
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 251
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "spinnerPos"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method getOnOff(F)Z
    .locals 1

    .line 93
    sget v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->ON:F

    cmpl-float p1, p1, v0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 110
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0057

    .line 111
    invoke-virtual {p0, p1}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setContentView(I)V

    const/4 p1, 0x1

    .line 114
    iput-boolean p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isFirstStart:Z

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "otKogoPrishel"

    .line 118
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->prishol_Ot:Ljava/lang/String;

    .line 120
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->prishol_Ot:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "audio_nastr"

    .line 121
    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->prishol_Ot:Ljava/lang/String;

    .line 123
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->prishol_Ot:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPrefLoad()V

    const v0, 0x1020012

    .line 133
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    .line 135
    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    const-string v2, "tag1"

    .line 140
    invoke-virtual {v0, v2}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v3

    const-string v4, "Main"

    .line 142
    invoke-virtual {v3, v4}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    const v4, 0x7f0902fa

    .line 143
    invoke-virtual {v3, v4}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    .line 144
    invoke-virtual {v0, v3}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 146
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "isFX_MorePref"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "tag2"

    .line 154
    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-string v3, "Comp"

    .line 155
    invoke-virtual {v1, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    const v3, 0x7f0902fb

    .line 157
    invoke-virtual {v1, v3}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    .line 158
    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    const-string v1, "tag3"

    .line 160
    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-string v3, "Rever"

    .line 163
    invoke-virtual {v1, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    const v3, 0x7f0902fc

    .line 165
    invoke-virtual {v1, v3}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    .line 166
    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    const-string v1, "tag4"

    .line 169
    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    const-string v3, "Echo"

    .line 172
    invoke-virtual {v1, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    const v3, 0x7f0902fd

    .line 174
    invoke-virtual {v1, v3}, Landroid/widget/TabHost$TabSpec;->setContent(I)Landroid/widget/TabHost$TabSpec;

    .line 175
    invoke-virtual {v0, v1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 182
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/TabHost;->setCurrentTabByTag(Ljava/lang/String;)V

    const v0, 0x7f0902d0

    .line 185
    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinner:Landroid/widget/Spinner;

    const v0, 0x7f033a19

    const v1, 0x1090008

    .line 187
    invoke-static {p0, v0, v1}, Landroid/widget/ArrayAdapter;->createFromResource(Landroid/content/Context;II)Landroid/widget/ArrayAdapter;

    move-result-object v0

    const v1, 0x1090009

    .line 189
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 190
    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 192
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinner:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "spinnerPos"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1, p1}, Landroid/widget/Spinner;->setSelection(IZ)V

    .line 195
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinnerListnerON()V

    .line 198
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->initAllFxUI()V

    const-string p1, "myLogs"

    const-string v0, "onCreateView"

    .line 201
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 509
    invoke-virtual/range {p1 .. p1}, Landroid/widget/SeekBar;->getId()I

    move-result v2

    const v3, 0x7f0902c3

    if-eq v2, v3, :cond_0

    .line 512
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->setSpinnerUserPref()V

    :cond_0
    const-string v4, "myLogs"

    const-string v5, "onProgressChanged"

    .line 514
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    iget-object v4, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    const v6, 0x3c23d70a    # 0.01f

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x1

    packed-switch v2, :pswitch_data_0

    const/4 v10, 0x7

    const/4 v11, 0x6

    const/4 v12, 0x5

    const/4 v13, 0x4

    packed-switch v2, :pswitch_data_1

    packed-switch v2, :pswitch_data_2

    goto/16 :goto_1

    :pswitch_0
    int-to-float v1, v1

    mul-float v15, v1, v6

    .line 564
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    invoke-interface {v4, v1, v15}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 565
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v7

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v8

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v5, v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v3, v13

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-boolean v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    move/from16 v19, v1

    invoke-static/range {v14 .. v19}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    goto/16 :goto_1

    :pswitch_1
    int-to-float v1, v1

    mul-float v14, v1, v6

    .line 559
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    invoke-interface {v4, v1, v14}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 560
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v9

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v8

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v5, v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v3, v13

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-boolean v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    move/from16 v19, v1

    invoke-static/range {v14 .. v19}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    goto/16 :goto_1

    :pswitch_2
    int-to-float v1, v1

    mul-float v14, v1, v6

    .line 583
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    invoke-interface {v4, v1, v14}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 584
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v7

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v10

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v9

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v11

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v8

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v12

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v5, v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v13

    iget-boolean v15, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    invoke-static/range {v10 .. v15}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    goto/16 :goto_1

    :pswitch_3
    int-to-float v1, v1

    const/high16 v2, 0x42700000    # 60.0f

    add-float/2addr v1, v2

    .line 569
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 570
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v6, v6, v9

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v3, v6, v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v13

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    move/from16 v16, v1

    move/from16 v19, v2

    invoke-static/range {v14 .. v19}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    goto/16 :goto_1

    :pswitch_4
    int-to-float v1, v1

    mul-float v1, v1, v6

    const/high16 v2, 0x3e000000    # 0.125f

    cmpg-float v3, v1, v2

    if-gez v3, :cond_1

    const/high16 v1, 0x3e000000    # 0.125f

    .line 578
    :cond_1
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 579
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v7

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v9

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v8

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v5, v5, v13

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    move/from16 v17, v1

    move/from16 v19, v2

    invoke-static/range {v14 .. v19}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    goto/16 :goto_1

    :pswitch_5
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 597
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 598
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-boolean v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    invoke-static {v2, v1, v3, v5}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEQ(FFFZ)V

    goto/16 :goto_1

    :pswitch_6
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 591
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 592
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-boolean v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    invoke-static {v1, v2, v3, v5}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEQ(FFFZ)V

    goto/16 :goto_1

    :pswitch_7
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 603
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 604
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-boolean v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    invoke-static {v2, v3, v1, v5}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEQ(FFFZ)V

    goto/16 :goto_1

    :pswitch_8
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 621
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 622
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v9

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v6, v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v13

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v12

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v11

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v10

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v21

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v16, v1

    move/from16 v22, v2

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_9
    int-to-float v1, v1

    const/high16 v2, -0x40800000    # -1.0f

    mul-float v1, v1, v2

    .line 648
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 649
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v9

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v8

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v6, v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v13

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v12

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v10

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v21

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v20, v1

    move/from16 v22, v2

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_a
    add-int/2addr v1, v9

    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 632
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 633
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v13

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v9

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v8

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v6, v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v12

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v11

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v10

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v17, v1

    move/from16 v21, v2

    invoke-static/range {v13 .. v21}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_b
    add-int/2addr v1, v9

    int-to-float v2, v1

    if-ge v1, v8, :cond_2

    const/high16 v2, 0x3fc00000    # 1.5f

    goto :goto_0

    :cond_2
    if-le v1, v12, :cond_3

    const/high16 v2, 0x41200000    # 10.0f

    .line 643
    :cond_3
    :goto_0
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    invoke-interface {v4, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 644
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v7

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v9

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v8

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v6, v3

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v13

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v11

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v10

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v21

    iget-boolean v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v19, v2

    move/from16 v22, v1

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_c
    add-int/lit8 v1, v1, -0x18

    int-to-float v15, v1

    .line 616
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    invoke-interface {v4, v1, v15}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 617
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v7

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v8

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v5, v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v13

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v12

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v11

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v10

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v21

    iget-boolean v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v22, v1

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_d
    add-int/lit8 v1, v1, -0x18

    int-to-float v14, v1

    .line 611
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    invoke-interface {v4, v1, v14}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 612
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v9

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v8

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v5, v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v13

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v12

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v11

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v3, v10

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v21

    iget-boolean v1, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v22, v1

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_e
    int-to-float v1, v1

    add-float/2addr v1, v5

    .line 654
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 655
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v9

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v6, v6, v8

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v3, v6, v3

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v17

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v13

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v12

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v11

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v21, v1

    move/from16 v22, v2

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_f
    add-int/2addr v1, v9

    int-to-float v1, v1

    const v2, 0x38d1b717    # 1.0E-4f

    mul-float v1, v1, v2

    .line 627
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 628
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v7

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v14

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v9

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v15

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v8

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v16

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v13

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v18

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v12

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v19

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v11

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v20

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v5, v5, v10

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v21

    iget-boolean v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    move/from16 v17, v1

    move/from16 v22, v2

    invoke-static/range {v14 .. v22}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    goto/16 :goto_1

    :pswitch_10
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 539
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 540
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v7, v7, v8

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v3, v8, v3

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-boolean v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    invoke-static {v2, v1, v5, v3, v6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    goto/16 :goto_1

    :pswitch_11
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 551
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 552
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v5, v5, v7

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v3, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v6, v6, v9

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v7, v7, v8

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    iget-boolean v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    invoke-static {v2, v3, v5, v1, v6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    goto :goto_1

    :pswitch_12
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 533
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 534
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v6, v6, v9

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v7, v7, v8

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v3, v8, v3

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-boolean v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    invoke-static {v1, v2, v5, v3, v6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    goto :goto_1

    :pswitch_13
    int-to-float v1, v1

    mul-float v1, v1, v6

    .line 545
    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    invoke-interface {v4, v2, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 546
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v6, v6, v7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    iget-object v5, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v7, v7, v9

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v5

    iget-object v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v7, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    sget-object v8, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v3, v8, v3

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v3

    iget-boolean v6, v0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    invoke-static {v2, v5, v1, v3, v6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    goto :goto_1

    :cond_4
    int-to-float v1, v1

    mul-float v1, v1, v6

    sub-float/2addr v5, v1

    const-string v1, "slowdownTempo"

    .line 525
    invoke-interface {v4, v1, v5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 526
    invoke-static {v5}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerSetTempo(F)V

    .line 659
    :goto_1
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f090258
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f090277
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x7f090282
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onResume()V
    .locals 0

    .line 102
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 256
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "DialogSoundPWRFX onStart()"

    .line 257
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method sPrefLoad()V
    .locals 9

    .line 468
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    const/high16 v1, 0x3f800000    # 1.0f

    const-string v2, "slowdownTempo"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->slowdownTempo:F

    .line 471
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverOnKey:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    .line 472
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    aget v4, v4, v3

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMix:F

    .line 473
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidth:F

    .line 474
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v6, 0x2

    aget v4, v4, v6

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDamp:F

    .line 475
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_REVERB:[F

    const/4 v7, 0x3

    aget v4, v4, v7

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSize:F

    .line 478
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoOnKey:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    .line 479
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v4, v4, v3

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDry:F

    .line 480
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v4, v4, v5

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWet:F

    .line 481
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v4, v4, v6

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmp:F

    .line 482
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    aget v4, v4, v7

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeats:F

    .line 483
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_ECHO:[F

    const/4 v8, 0x4

    aget v4, v4, v8

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecay:F

    .line 486
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_OnKey:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    .line 487
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLow:F

    .line 488
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMid:F

    .line 489
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHigh:F

    .line 492
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    .line 493
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDb:F

    .line 494
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v5

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDb:F

    .line 495
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v6

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWet:F

    .line 496
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v7

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSec:F

    .line 497
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    aget v2, v2, v8

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSec:F

    .line 498
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v3, 0x5

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatio:F

    .line 499
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v3, 0x6

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThreshold:F

    .line 500
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->DEF_COMPRES:[F

    const/4 v3, 0x7

    aget v2, v2, v3

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHz:F

    return-void
.end method

.method setCompressor(FFFFFFFFZ)V
    .locals 2

    .line 693
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 694
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDbKey:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 695
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDbKey:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 696
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWetKey:Ljava/lang/String;

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 697
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSecKey:Ljava/lang/String;

    invoke-interface {v0, v1, p4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 698
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSecKey:Ljava/lang/String;

    invoke-interface {v0, v1, p5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 699
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatioKey:Ljava/lang/String;

    invoke-interface {v0, v1, p6}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 700
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThresholdKey:Ljava/lang/String;

    invoke-interface {v0, v1, p7}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 701
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHzKey:Ljava/lang/String;

    invoke-interface {v0, v1, p8}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 702
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, p9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 703
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 705
    invoke-static/range {p1 .. p9}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrCompressor(FFFFFFFFZ)V

    .line 708
    iput-boolean p9, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isCompOn:Z

    .line 709
    iput p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compInputGainDb:F

    .line 710
    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compOutputGainDb:F

    .line 711
    iput p3, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compWet:F

    .line 712
    iput p4, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compAttackSec:F

    .line 713
    iput p5, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compReleaseSec:F

    .line 714
    iput p6, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compRatio:F

    .line 715
    iput p7, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compThreshold:F

    .line 716
    iput p8, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->compHpCutOffHz:F

    .line 719
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_Two()V

    return-void
.end method

.method setEQ3(FFFZ)V
    .locals 2

    .line 674
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 675
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLowKey:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 676
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMidKey:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 677
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHighKey:Ljava/lang/String;

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 678
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->EQ3_OnKey:Ljava/lang/String;

    invoke-interface {v0, v1, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 679
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 681
    invoke-static {p1, p2, p3, p4}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEQ(FFFZ)V

    .line 684
    iput-boolean p4, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEQ3On:Z

    .line 685
    iput p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqLow:F

    .line 686
    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqMid:F

    .line 687
    iput p3, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->eqHigh:F

    .line 689
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_One()V

    return-void
.end method

.method setEcho(FFFFFZ)V
    .locals 2

    .line 747
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 748
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDryKey:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 749
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWetKey:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 750
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmpKey:Ljava/lang/String;

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 751
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeatsKey:Ljava/lang/String;

    invoke-interface {v0, v1, p4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 752
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecayKey:Ljava/lang/String;

    invoke-interface {v0, v1, p5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 753
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, p6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 754
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 756
    invoke-static/range {p1 .. p6}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerEcho(FFFFFZ)V

    .line 758
    iput-boolean p6, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isEchoOn:Z

    .line 759
    iput p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDry:F

    .line 760
    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoWet:F

    .line 761
    iput p3, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBmp:F

    .line 762
    iput p4, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoBeats:F

    .line 763
    iput p5, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->echoDecay:F

    .line 766
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_Four()V

    return-void
.end method

.method setRever(FFFFZ)V
    .locals 2

    .line 724
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 725
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMixKey:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 726
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidthKey:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 727
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDampKey:Ljava/lang/String;

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 728
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSizeKey:Ljava/lang/String;

    invoke-interface {v0, v1, p4}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    .line 729
    sget-object v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverOnKey:Ljava/lang/String;

    invoke-interface {v0, v1, p5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 730
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 732
    invoke-static {p1, p2, p3, p4, p5}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerReverb(FFFFZ)V

    .line 735
    iput-boolean p5, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->isReverOn:Z

    .line 736
    iput p1, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbMix:F

    .line 737
    iput p2, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbWidth:F

    .line 738
    iput p3, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbDamp:F

    .line 739
    iput p4, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->reverbRoomSize:F

    .line 742
    invoke-direct {p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->iniChildsTab_Three()V

    return-void
.end method

.method spinnerListnerON()V
    .locals 2

    .line 205
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->spinner:Landroid/widget/Spinner;

    new-instance v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX$1;-><init>(Ling/galgaev/quran/dialog/DialogSoundPWRFX;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method
