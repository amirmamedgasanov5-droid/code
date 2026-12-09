.class public Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;
.super Landroid/app/Service;
.source "Other_Audio_Broadcast_Service.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;
    }
.end annotation


# static fields
.field public static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.service.Other_Audio_Broadcast_Service"

.field public static final HADIS_NAVAVI:Ljava/lang/String; = "http://www.ar-ru.ru/my/40h/hadis"

.field static final IN_DIR:Ljava/lang/String; = "/"

.field public static final KREPOST_PackOne:Ljava/lang/String; = "https://www.quran.ink/mp3/krepost/1/"

.field public static final KREPOST_PackTwo:Ljava/lang/String; = "https://www.quran.ink/mp3/krepost/2/"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field public static final NAMES_SHARH:Ljava/lang/String; = "https://www.quran.ink/mp3/imena_sharh/sharh/"


# instance fields
.field HADITH:I

.field KREPOST_PACK_1:I

.field KREPOST_PACK_2:I

.field final LOG_TAG:Ljava/lang/String;

.field NAMES:I

.field final POTOKI_KOLICHESTVO:I

.field audio_ver:I

.field private downloadFinish:I

.field es:Ljava/util/concurrent/ExecutorService;

.field private filesCount:I

.field filesImena:[Ljava/lang/String;

.field private isCancelExecutor:Z

.field krepFileNames:[Ljava/lang/String;

.field startId:I

.field vaiFolder:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 19

    move-object/from16 v0, p0

    .line 25
    invoke-direct/range {p0 .. p0}, Landroid/app/Service;-><init>()V

    const-string v1, "myLogs"

    .line 28
    iput-object v1, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->LOG_TAG:Ljava/lang/String;

    const/4 v1, 0x3

    .line 33
    iput v1, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->POTOKI_KOLICHESTVO:I

    const/4 v2, 0x0

    .line 34
    iput-boolean v2, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->isCancelExecutor:Z

    const/4 v3, 0x1

    .line 37
    iput v3, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_1:I

    const/4 v4, 0x2

    iput v4, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_2:I

    iput v1, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->NAMES:I

    const/4 v5, 0x4

    iput v5, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->HADITH:I

    const/16 v6, 0xf9

    new-array v6, v6, [Ljava/lang/String;

    const-string v7, "k_1.mp3"

    aput-object v7, v6, v2

    const-string v7, "k_10.mp3"

    aput-object v7, v6, v3

    const-string v7, "k_103.mp3"

    aput-object v7, v6, v4

    const-string v7, "k_104.mp3"

    aput-object v7, v6, v1

    const-string v7, "k_105.mp3"

    aput-object v7, v6, v5

    const/4 v7, 0x5

    const-string v8, "k_106.mp3"

    aput-object v8, v6, v7

    const/4 v8, 0x6

    const-string v9, "k_107.mp3"

    aput-object v9, v6, v8

    const/4 v9, 0x7

    const-string v10, "k_108.mp3"

    aput-object v10, v6, v9

    const/16 v10, 0x8

    const-string v11, "k_109.mp3"

    aput-object v11, v6, v10

    const/16 v11, 0x9

    const-string v12, "k_11.mp3"

    aput-object v12, v6, v11

    const/16 v12, 0xa

    const-string v13, "k_110.mp3"

    aput-object v13, v6, v12

    const/16 v13, 0xb

    const-string v14, "k_112.mp3"

    aput-object v14, v6, v13

    const/16 v14, 0xc

    const-string v15, "k_113.mp3"

    aput-object v15, v6, v14

    const/16 v15, 0xd

    const-string v16, "k_114.mp3"

    aput-object v16, v6, v15

    const/16 v16, 0xe

    const-string v17, "k_117.mp3"

    aput-object v17, v6, v16

    const/16 v17, 0xf

    const-string v18, "k_118.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x10

    const-string v18, "k_119.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x11

    const-string v18, "k_12.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x12

    const-string v18, "k_120.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x13

    const-string v18, "k_121.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x14

    const-string v18, "k_122.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x15

    const-string v18, "k_123.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x16

    const-string v18, "k_124.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x17

    const-string v18, "k_125.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x18

    const-string v18, "k_126.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x19

    const-string v18, "k_127.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x1a

    const-string v18, "k_128.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x1b

    const-string v18, "k_129.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x1c

    const-string v18, "k_13.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x1d

    const-string v18, "k_130.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x1e

    const-string v18, "k_131.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x1f

    const-string v18, "k_132.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x20

    const-string v18, "k_133.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x21

    const-string v18, "k_134.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x22

    const-string v18, "k_135.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x23

    const-string v18, "k_136.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x24

    const-string v18, "k_137.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x25

    const-string v18, "k_138.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x26

    const-string v18, "k_139.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x27

    const-string v18, "k_14.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x28

    const-string v18, "k_140.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x29

    const-string v18, "k_144.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x2a

    const-string v18, "k_145.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x2b

    const-string v18, "k_146.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x2c

    const-string v18, "k_146_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x2d

    const-string v18, "k_147.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x2e

    const-string v18, "k_148.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x2f

    const-string v18, "k_149.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x30

    const-string v18, "k_15.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x31

    const-string v18, "k_151.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x32

    const-string v18, "k_152.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x33

    const-string v18, "k_153.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x34

    const-string v18, "k_154.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x35

    const-string v18, "k_155.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x36

    const-string v18, "k_156.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x37

    const-string v18, "k_157.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x38

    const-string v18, "k_158.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x39

    const-string v18, "k_159.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x3a

    const-string v18, "k_16.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x3b

    const-string v18, "k_160.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x3c

    const-string v18, "k_161.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x3d

    const-string v18, "k_161_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x3e

    const-string v18, "k_162.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x3f

    const-string v18, "k_163.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x40

    const-string v18, "k_163_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x41

    const-string v18, "k_164.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x42

    const-string v18, "k_165.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x43

    const-string v18, "k_166.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x44

    const-string v18, "k_167.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x45

    const-string v18, "k_168.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x46

    const-string v18, "k_169.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x47

    const-string v18, "k_17.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x48

    const-string v18, "k_170.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x49

    const-string v18, "k_171.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x4a

    const-string v18, "k_172.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x4b

    const-string v18, "k_173.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x4c

    const-string v18, "k_174.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x4d

    const-string v18, "k_175.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x4e

    const-string v18, "k_176.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x4f

    const-string v18, "k_177.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x50

    const-string v18, "k_178.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x51

    const-string v18, "k_179.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x52

    const-string v18, "k_179_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x53

    const-string v18, "k_18.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x54

    const-string v18, "k_180.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x55

    const-string v18, "k_180_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x56

    const-string v18, "k_181.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x57

    const-string v18, "k_182.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x58

    const-string v18, "k_183.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x59

    const-string v18, "k_184.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x5a

    const-string v18, "k_185.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x5b

    const-string v18, "k_187.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x5c

    const-string v18, "k_188.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x5d

    const-string v18, "k_189.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x5e

    const-string v18, "k_189_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x5f

    const-string v18, "k_189_3.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x60

    const-string v18, "k_19.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x61

    const-string v18, "k_190.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x62

    const-string v18, "k_191.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x63

    const-string v18, "k_192.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x64

    const-string v18, "k_193.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x65

    const-string v18, "k_194.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x66

    const-string v18, "k_195.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x67

    const-string v18, "k_196.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x68

    const-string v18, "k_197.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x69

    const-string v18, "k_198.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x6a

    const-string v18, "k_198_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x6b

    const-string v18, "k_199.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x6c

    const-string v18, "k_19_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x6d

    const-string v18, "k_19_3.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x6e

    const-string v18, "k_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x6f

    const-string v18, "k_20.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x70

    const-string v18, "k_201.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x71

    const-string v18, "k_201_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x72

    const-string v18, "k_202.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x73

    const-string v18, "k_203.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x74

    const-string v18, "k_204.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x75

    const-string v18, "k_205.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x76

    const-string v18, "k_205_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x77

    const-string v18, "k_206.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x78

    const-string v18, "k_207.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x79

    const-string v18, "k_207_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x7a

    const-string v18, "k_208.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x7b

    const-string v18, "k_208_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x7c

    const-string v18, "k_209.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x7d

    const-string v18, "k_20_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x7e

    const-string v18, "k_21.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x7f

    const-string v18, "k_210.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x80

    const-string v18, "k_211.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x81

    const-string v18, "k_212.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x82

    const-string v18, "k_213.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x83

    const-string v18, "k_214.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x84

    const-string v18, "k_216.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x85

    const-string v18, "k_217.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x86

    const-string v18, "k_218.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x87

    const-string v18, "k_219.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x88

    const-string v18, "k_219_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x89

    const-string v18, "k_22.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x8a

    const-string v18, "k_229.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x8b

    const-string v18, "k_23.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x8c

    const-string v18, "k_230.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x8d

    const-string v18, "k_231.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x8e

    const-string v18, "k_232.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x8f

    const-string v18, "k_233.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x90

    const-string v18, "k_234.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x91

    const-string v18, "k_236.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x92

    const-string v18, "k_237.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x93

    const-string v18, "k_238.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x94

    const-string v18, "k_239.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x95

    const-string v18, "k_241.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x96

    const-string v18, "k_241_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x97

    const-string v18, "k_243.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x98

    const-string v18, "k_243_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x99

    const-string v18, "k_245.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x9a

    const-string v18, "k_246.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x9b

    const-string v18, "k_247.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x9c

    const-string v18, "k_25.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x9d

    const-string v18, "k_250.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x9e

    const-string v18, "k_254.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0x9f

    const-string v18, "k_255.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa0

    const-string v18, "k_256.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa1

    const-string v18, "k_257.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa2

    const-string v18, "k_259.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa3

    const-string v18, "k_260.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa4

    const-string v18, "k_261.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa5

    const-string v18, "k_262.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa6

    const-string v18, "k_262_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa7

    const-string v18, "k_263.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa8

    const-string v18, "k_264.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xa9

    const-string v18, "k_264_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xaa

    const-string v18, "k_265.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xab

    const-string v18, "k_27.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xac

    const-string v18, "k_28.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xad

    const-string v18, "k_29.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xae

    const-string v18, "k_3.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xaf

    const-string v18, "k_30.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb0

    const-string v18, "k_31.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb1

    const-string v18, "k_32.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb2

    const-string v18, "k_33.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb3

    const-string v18, "k_34.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb4

    const-string v18, "k_35.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb5

    const-string v18, "k_36.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb6

    const-string v18, "k_37.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb7

    const-string v18, "k_38.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb8

    const-string v18, "k_39.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xb9

    const-string v18, "k_40.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xba

    const-string v18, "k_41.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xbb

    const-string v18, "k_42.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xbc

    const-string v18, "k_43.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xbd

    const-string v18, "k_44.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xbe

    const-string v18, "k_45.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xbf

    const-string v18, "k_46.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc0

    const-string v18, "k_47.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc1

    const-string v18, "k_48.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc2

    const-string v18, "k_49.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc3

    const-string v18, "k_5.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc4

    const-string v18, "k_50.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc5

    const-string v18, "k_51.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc6

    const-string v18, "k_52.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc7

    const-string v18, "k_53.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc8

    const-string v18, "k_54.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xc9

    const-string v18, "k_55.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xca

    const-string v18, "k_56.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xcb

    const-string v18, "k_57.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xcc

    const-string v18, "k_58.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xcd

    const-string v18, "k_59.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xce

    const-string v18, "k_6.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xcf

    const-string v18, "k_60.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd0

    const-string v18, "k_61.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd1

    const-string v18, "k_62.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd2

    const-string v18, "k_63.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd3

    const-string v18, "k_64.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd4

    const-string v18, "k_65.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd5

    const-string v18, "k_66.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd6

    const-string v18, "k_67.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd7

    const-string v18, "k_68.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd8

    const-string v18, "k_69.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xd9

    const-string v18, "k_7.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xda

    const-string v18, "k_72.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xdb

    const-string v18, "k_73.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xdc

    const-string v18, "k_74.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xdd

    const-string v18, "k_75.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xde

    const-string v18, "k_78.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xdf

    const-string v18, "k_78_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe0

    const-string v18, "k_79.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe1

    const-string v18, "k_79_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe2

    const-string v18, "k_8.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe3

    const-string v18, "k_80.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe4

    const-string v18, "k_81.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe5

    const-string v18, "k_82.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe6

    const-string v18, "k_83.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe7

    const-string v18, "k_84.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe8

    const-string v18, "k_85.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xe9

    const-string v18, "k_86.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xea

    const-string v18, "k_87.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xeb

    const-string v18, "k_88.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xec

    const-string v18, "k_89.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xed

    const-string v18, "k_9.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xee

    const-string v18, "k_90.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xef

    const-string v18, "k_90_2.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf0

    const-string v18, "k_91.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf1

    const-string v18, "k_92.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf2

    const-string v18, "k_93.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf3

    const-string v18, "k_94.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf4

    const-string v18, "k_95.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf5

    const-string v18, "k_96.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf6

    const-string v18, "k_97.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf7

    const-string v18, "k_98.mp3"

    aput-object v18, v6, v17

    const/16 v17, 0xf8

    const-string v18, "k_99.mp3"

    aput-object v18, v6, v17

    .line 313
    iput-object v6, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    const/16 v6, 0x41

    new-array v6, v6, [Ljava/lang/String;

    const-string v17, "1-4.mp3"

    aput-object v17, v6, v2

    const-string v2, "5-7.mp3"

    aput-object v2, v6, v3

    const-string v2, "8.mp3"

    aput-object v2, v6, v4

    const-string v2, "9.mp3"

    aput-object v2, v6, v1

    const-string v1, "10.mp3"

    aput-object v1, v6, v5

    const-string v1, "11.mp3"

    aput-object v1, v6, v7

    const-string v1, "12.mp3"

    aput-object v1, v6, v8

    const-string v1, "13-14.mp3"

    aput-object v1, v6, v9

    const-string v1, "15.mp3"

    aput-object v1, v6, v10

    const-string v1, "16-21.mp3"

    aput-object v1, v6, v11

    const-string v1, "22.mp3"

    aput-object v1, v6, v12

    const-string v1, "23.mp3"

    aput-object v1, v6, v13

    const-string v1, "24.mp3"

    aput-object v1, v6, v14

    const-string v1, "25-27.mp3"

    aput-object v1, v6, v15

    const-string v1, "28.mp3"

    aput-object v1, v6, v16

    const/16 v1, 0xf

    const-string v2, "29.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x10

    const-string v2, "30.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x11

    const-string v2, "31.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x12

    const-string v2, "32.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x13

    const-string v2, "33.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x14

    const-string v2, "34.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x15

    const-string v2, "35.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x16

    const-string v2, "36-37.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x17

    const-string v2, "38-39.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x18

    const-string v2, "40-41.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x19

    const-string v2, "42.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x1a

    const-string v2, "43.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x1b

    const-string v2, "44.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x1c

    const-string v2, "45.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x1d

    const-string v2, "46-47.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x1e

    const-string v2, "48-49.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x1f

    const-string v2, "50-54.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x20

    const-string v2, "55.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x21

    const-string v2, "56-57.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x22

    const-string v2, "58-59.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x23

    const-string v2, "60.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x24

    const-string v2, "61.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x25

    const-string v2, "62.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x26

    const-string v2, "63-65.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x27

    const-string v2, "66-67.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x28

    const-string v2, "68.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x29

    const-string v2, "69-72.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x2a

    const-string v2, "73.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x2b

    const-string v2, "74.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x2c

    const-string v2, "75.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x2d

    const-string v2, "76.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x2e

    const-string v2, "77.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x2f

    const-string v2, "78.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x30

    const-string v2, "79.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x31

    const-string v2, "80.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x32

    const-string v2, "81.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x33

    const-string v2, "82.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x34

    const-string v2, "83.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x35

    const-string v2, "84.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x36

    const-string v2, "85.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x37

    const-string v2, "86-87.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x38

    const-string v2, "88.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x39

    const-string v2, "89-91.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x3a

    const-string v2, "92-93.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x3b

    const-string v2, "94.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x3c

    const-string v2, "95.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x3d

    const-string v2, "96.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x3e

    const-string v2, "97.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x3f

    const-string v2, "98.mp3"

    aput-object v2, v6, v1

    const/16 v1, 0x40

    const-string v2, "99.mp3"

    aput-object v2, v6, v1

    .line 349
    iput-object v6, v0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesImena:[Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)Z
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->estInternet()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->isCancelExecutor:Z

    return p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->makeUrlDownload(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I
    .locals 0

    .line 25
    iget p0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->downloadFinish:I

    return p0
.end method

.method static synthetic access$408(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I
    .locals 2

    .line 25
    iget v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->downloadFinish:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->downloadFinish:I

    return v0
.end method

.method static synthetic access$500(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;)I
    .locals 0

    .line 25
    iget p0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesCount:I

    return p0
.end method

.method private estInternet()Z
    .locals 2

    .line 223
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    .line 224
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 226
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 229
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 234
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->cancelPotoki()V

    const/4 v0, 0x0

    return v0
.end method

.method private makeFileName(I)Ljava/lang/String;
    .locals 4

    .line 151
    iget v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->audio_ver:I

    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_1:I

    const-string v2, "/"

    if-ne v0, v1, :cond_0

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 154
    :cond_0
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_2:I

    if-ne v0, v1, :cond_1

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 157
    :cond_1
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->NAMES:I

    const-string v3, ".mp3"

    if-ne v0, v1, :cond_2

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/sharh"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 160
    :cond_2
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->HADITH:I

    if-ne v0, v1, :cond_3

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hadis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 163
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private makeUrlDownload(I)Ljava/lang/String;
    .locals 2

    .line 178
    iget v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->audio_ver:I

    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_1:I

    if-ne v0, v1, :cond_0

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/mp3/krepost/1/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 182
    :cond_0
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_2:I

    if-ne v0, v1, :cond_1

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/mp3/krepost/2/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 186
    :cond_1
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->NAMES:I

    if-ne v0, v1, :cond_2

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/mp3/imena_sharh/sharh/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesImena:[Ljava/lang/String;

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 190
    :cond_2
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->HADITH:I

    if-ne v0, v1, :cond_3

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://www.ar-ru.ru/my/40h/hadis"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const-string p1, "Wrong URL adress!!!"

    return-object p1
.end method


# virtual methods
.method cancelPotoki()V
    .locals 2

    const/4 v0, 0x1

    .line 206
    iput-boolean v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->isCancelExecutor:Z

    const-string v0, "myLogs"

    const-string v1, "\u041a\u0440\u0438\u0442\u0438\u0447\u0435\u0441\u043a\u0430\u044f \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0430 "

    .line 215
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->stop()V

    return-void
.end method

.method downloadPNG()V
    .locals 4

    .line 123
    invoke-direct {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->estInternet()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "\u041d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f"

    .line 124
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 125
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->stop()V

    return-void

    .line 129
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "ing.galgaev.quran.service.Other_Audio_Broadcast_Service"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "task"

    .line 130
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v2, 0x14d

    const-string v3, "status"

    .line 131
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 132
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v0, 0x1

    .line 135
    :goto_0
    iget v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesCount:I

    if-gt v0, v2, :cond_1

    .line 137
    new-instance v2, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service$Potok;-><init>(Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;I)V

    .line 138
    iget-object v3, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->es:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v3, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    .line 143
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MyService onBind"

    .line 102
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    new-instance p1, Landroid/os/Binder;

    invoke-direct {p1}, Landroid/os/Binder;-><init>()V

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 42
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const/4 v0, 0x3

    .line 43
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->es:Ljava/util/concurrent/ExecutorService;

    const-string v0, "myLogs"

    const-string v1, "onCreate"

    .line 44
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 117
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "MyService onDestroy"

    .line 118
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 107
    invoke-super {p0, p1}, Landroid/app/Service;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "MyService onRebind"

    .line 108
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "onStartCommand"

    .line 48
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iput p3, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->startId:I

    if-nez p1, :cond_0

    .line 55
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :cond_0
    const-string v1, "stop"

    .line 59
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->cancelPotoki()V

    .line 63
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :cond_1
    const/4 v1, 0x0

    const-string v2, "version"

    .line 67
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->audio_ver:I

    .line 69
    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    .line 72
    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 73
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->stop()V

    .line 75
    :cond_2
    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->audio_ver:I

    iget v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_1:I

    if-ne v1, v2, :cond_3

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Krepost/1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    .line 77
    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    array-length v1, v1

    iput v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesCount:I

    goto :goto_0

    .line 78
    :cond_3
    iget v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->KREPOST_PACK_2:I

    if-ne v1, v2, :cond_4

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Krepost/2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    .line 80
    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->krepFileNames:[Ljava/lang/String;

    array-length v1, v1

    iput v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesCount:I

    goto :goto_0

    .line 81
    :cond_4
    iget v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->NAMES:I

    if-ne v1, v2, :cond_5

    .line 82
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Names"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    .line 83
    iget-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesImena:[Ljava/lang/String;

    array-length v1, v1

    iput v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesCount:I

    goto :goto_0

    .line 84
    :cond_5
    iget v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->HADITH:I

    if-ne v1, v2, :cond_6

    .line 85
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Hadisi_Navavi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    const/16 v1, 0x2a

    .line 86
    iput v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->filesCount:I

    .line 89
    :cond_6
    :goto_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_7

    .line 91
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 93
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MyService onBind adr "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->downloadPNG()V

    .line 98
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "MyService onUnbind"

    .line 112
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method stop()V
    .locals 2

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MyRun#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " end, stopSelfResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->startId:I

    .line 199
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->stopSelfResult(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 198
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget v0, p0, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->startId:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;->stopSelfResult(I)Z

    return-void
.end method
