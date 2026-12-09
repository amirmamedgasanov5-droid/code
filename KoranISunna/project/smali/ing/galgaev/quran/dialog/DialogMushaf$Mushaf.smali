.class public final enum Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;
.super Ljava/lang/Enum;
.source "DialogMushaf.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/dialog/DialogMushaf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mushaf"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum PT_TRANSLITER_ENG:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

.field public static final enum T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;


# instance fields
.field public final color:Ljava/lang/String;

.field public final font:Ljava/lang/String;

.field public final key:Ljava/lang/String;

.field public final tit_id:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 80
    new-instance v7, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v1, "Q_SIMPLE_EXCH"

    const/4 v2, 0x0

    const-string v3, "SuraSimpleExch"

    const-string v4, "fonts/Quran_10.ttf"

    const v5, 0x7f1001d7

    const-string v6, "#add8e6"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 81
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "Q_UTHMAN"

    const/4 v10, 0x1

    const-string v11, "SuraUthmani"

    const-string v12, "fonts/Quran_10.ttf"

    const v13, 0x7f1001d0

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 82
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "Q_UTHMAN_ME"

    const/4 v3, 0x2

    const-string v4, "SuraUthmaniMe"

    const-string v5, "fonts/Quran_11.ttf"

    const v6, 0x7f1001d1

    const-string v7, "#add8e6"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 83
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "Q_TURKI"

    const/4 v10, 0x3

    const-string v11, "SuraTurki"

    const-string v12, "fonts/Quran_2.ttf"

    const v13, 0x7f1001db

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 84
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "Q_UTHMAN_TJVD"

    const/4 v3, 0x4

    const-string v4, "SuraUthmaniTjvd"

    const-string v5, "fonts/Quran_8.ttf"

    const v6, 0x7f1001d9

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 85
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "Q_CLEAN"

    const/4 v10, 0x5

    const-string v11, "SuraClean"

    const-string v12, "fonts/Quran_1.ttf"

    const v13, 0x7f1001cf

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 87
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "QW_WORDS"

    const/4 v3, 0x6

    const-string v4, "S_Words"

    const-string v5, "fonts/Quran_8.ttf"

    const v6, 0x7f1001d5

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 88
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "QW_WORDS_TJVD"

    const/4 v10, 0x7

    const-string v11, "S_WordsTjvd"

    const-string v12, "fonts/Quran_8.ttf"

    const v13, 0x7f1001d2

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 89
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "QW_WORDS_TRANS"

    const/16 v3, 0x8

    const-string v4, "S_WordsTrans"

    const-string v5, "fonts/Quran_8.ttf"

    const v6, 0x7f1001d3

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 90
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "QW_WORDS_TRANS_ING"

    const/16 v10, 0x9

    const-string v11, "S_WordsTransInh"

    const-string v12, "fonts/Quran_8.ttf"

    const v13, 0x7f1001d4

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 93
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "P_KULIEV_NEW"

    const/16 v3, 0xa

    const-string v4, "ru_kuliev_new"

    const-string v5, ""

    const v6, 0x7f1001cb

    const-string v7, "#add8e6"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 94
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "P_KULIEV_OLD"

    const/16 v10, 0xb

    const-string v11, "ru_kuliev"

    const-string v12, ""

    const v13, 0x7f1001ca

    const-string v14, "#add8e6"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 95
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "P_ADEL"

    const/16 v3, 0xc

    const-string v4, "ru_adel"

    const-string v5, ""

    const v6, 0x7f1001c2

    const-string v7, "#FFF565"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 96
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "P_MUSAYEV_AZ"

    const/16 v10, 0xd

    const-string v11, "quran.az.musayev.db"

    const-string v12, ""

    const v13, 0x7f1001cd

    const-string v14, "#FFF565"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 97
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "P_ENGLISH_SAHIN_INT"

    const/16 v3, 0xe

    const-string v4, "quran.ensi.db"

    const-string v5, ""

    const v6, 0x7f1001c7

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 98
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "P_ENGLISH_KHAN_HILALI"

    const/16 v10, 0xf

    const-string v11, "quran.en.khanhilali.db"

    const-string v12, ""

    const v13, 0x7f1001c6

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 100
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "PT_TRANSLITER_ENG"

    const/16 v3, 0x10

    const-string v4, "quran.en.transliteration.db"

    const-string v5, ""

    const v6, 0x7f1001cc

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->PT_TRANSLITER_ENG:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 103
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "T_SAADI_RU"

    const/16 v10, 0x11

    const-string v11, "tafsir_rus"

    const-string v12, ""

    const v13, 0x7f1001c4

    const-string v14, "#7fe67a"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 104
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "T_KASIR_RU"

    const/16 v3, 0x12

    const-string v4, "tafkasir_ru"

    const-string v5, ""

    const v6, 0x7f1001c8

    const-string v7, "#7FF6FF"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 105
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "T_SAADI_AR"

    const/16 v10, 0x13

    const-string v11, "quran.ar.sa3dy.db"

    const-string v12, ""

    const v13, 0x7f1001c3

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 106
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "T_KASIR_AR"

    const/16 v3, 0x14

    const-string v4, "quran.ar.ibnkathir.db"

    const-string v5, ""

    const v6, 0x7f1001c9

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 107
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "T_QURTUBI_AR"

    const/16 v10, 0x15

    const-string v11, "quran.ar.qurtubi.db"

    const-string v12, ""

    const v13, 0x7f1001d6

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 108
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "T_TABARI_AR"

    const/16 v3, 0x16

    const-string v4, "quran.ar.tabari.db"

    const-string v5, ""

    const v6, 0x7f1001d8

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 109
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "T_TANWEER_AR"

    const/16 v10, 0x17

    const-string v11, "quran.ar.tanweer.db"

    const-string v12, ""

    const v13, 0x7f1001da

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 110
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "T_BAGHAWY_AR"

    const/16 v3, 0x18

    const-string v4, "quran.ar.baghawy.db"

    const-string v5, ""

    const v6, 0x7f1001c5

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 111
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v9, "T_WASEET_AR"

    const/16 v10, 0x19

    const-string v11, "quran.ar.waseet.db"

    const-string v12, ""

    const v13, 0x7f1001dc

    const-string v14, "#ffffff"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 112
    new-instance v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const-string v2, "T_MUYASSAR_AR"

    const/16 v3, 0x1a

    const-string v4, "quran.muyassar.db"

    const-string v5, ""

    const v6, 0x7f1001ce

    const-string v7, "#ffffff"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v0, 0x1b

    new-array v0, v0, [Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 78
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_ME:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_TURKI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_MUSAYEV_AZ:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_SAHIN_INT:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ENGLISH_KHAN_HILALI:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->PT_TRANSLITER_ENG:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_KASIR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_QURTUBI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TABARI_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_TANWEER_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_BAGHAWY_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_WASEET_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x19

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_MUYASSAR_AR:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    sput-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->$VALUES:[Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 126
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 127
    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 128
    iput-object p4, p0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->font:Ljava/lang/String;

    .line 129
    iput p5, p0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    .line 130
    iput-object p6, p0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->color:Ljava/lang/String;

    return-void
.end method

.method public static getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;
    .locals 5

    .line 134
    invoke-static {}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->values()[Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 135
    iget-object v4, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getTitleByKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 141
    invoke-static {p1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object p1

    .line 143
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, p1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;
    .locals 1

    .line 78
    const-class v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    return-object p0
.end method

.method public static values()[Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;
    .locals 1

    .line 78
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->$VALUES:[Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    invoke-virtual {v0}, [Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    return-object v0
.end method


# virtual methods
.method public getTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 123
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, p0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
