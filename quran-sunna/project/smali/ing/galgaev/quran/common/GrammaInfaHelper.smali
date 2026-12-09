.class public Ling/galgaev/quran/common/GrammaInfaHelper;
.super Ljava/lang/Object;
.source "GrammaInfaHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;
    }
.end annotation


# static fields
.field static final NEW_LINE:Ljava/lang/String;

.field static final TYPE_ACC:Ljava/lang/String; = "ACC"

.field static final TYPE_ADDR:Ljava/lang/String; = "ADDR"

.field static final TYPE_AMD:Ljava/lang/String; = "AMD"

.field static final TYPE_ANS:Ljava/lang/String; = "ANS"

.field static final TYPE_ATT:Ljava/lang/String; = "ATT"

.field static final TYPE_AVR:Ljava/lang/String; = "AVR"

.field static final TYPE_CAUS:Ljava/lang/String; = "CAUS"

.field static final TYPE_CERT:Ljava/lang/String; = "CERT"

.field static final TYPE_CIRC:Ljava/lang/String; = "CIRC"

.field static final TYPE_COM:Ljava/lang/String; = "COM"

.field static final TYPE_COND:Ljava/lang/String; = "COND"

.field static final TYPE_CONJ:Ljava/lang/String; = "CONJ"

.field static final TYPE_DEM:Ljava/lang/String; = "DEM"

.field static final TYPE_DET:Ljava/lang/String; = "DET"

.field static TYPE_DIST:Ljava/lang/String; = "DIST"

.field static final TYPE_EMPH:Ljava/lang/String; = "EMPH"

.field static final TYPE_EQ:Ljava/lang/String; = "EQ"

.field static final TYPE_EXH:Ljava/lang/String; = "EXH"

.field static final TYPE_EXL:Ljava/lang/String; = "EXL"

.field static final TYPE_EXP:Ljava/lang/String; = "EXP"

.field static final TYPE_FUT:Ljava/lang/String; = "FUT"

.field static final TYPE_IMPV:Ljava/lang/String; = "IMPV"

.field static final TYPE_INC:Ljava/lang/String; = "INC"

.field static final TYPE_INL:Ljava/lang/String; = "INL"

.field static final TYPE_INT:Ljava/lang/String; = "INT"

.field static final TYPE_INTG:Ljava/lang/String; = "INTG"

.field static final TYPE_LOC:Ljava/lang/String; = "LOC"

.field static final TYPE_N:Ljava/lang/String; = "N"

.field static final TYPE_NEG:Ljava/lang/String; = "NEG"

.field static final TYPE_NV:Ljava/lang/String; = "NV"

.field static final TYPE_P:Ljava/lang/String; = "P"

.field static final TYPE_PN:Ljava/lang/String; = "PN"

.field static TYPE_PREV:Ljava/lang/String; = "PREV"

.field static final TYPE_PRO:Ljava/lang/String; = "PRO"

.field static final TYPE_PRON:Ljava/lang/String; = "PRON"

.field static final TYPE_PRP:Ljava/lang/String; = "PRP"

.field static final TYPE_REL:Ljava/lang/String; = "REL"

.field static final TYPE_REM:Ljava/lang/String; = "REM"

.field static final TYPE_RES:Ljava/lang/String; = "RES"

.field static final TYPE_RET:Ljava/lang/String; = "RET"

.field static final TYPE_RSLT:Ljava/lang/String; = "RSLT"

.field static final TYPE_RU_ACC:Ljava/lang/String; = "\u041f\u0440\u0435\u0434\u043b\u043e\u0433 \u0432\u0438\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u0430\u0434\u0435\u0436\u0430"

.field static final TYPE_RU_ADDR:Ljava/lang/String; = "\u0430\u0434\u0440\u0435\u0441\u0441"

.field static final TYPE_RU_AMD:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043f\u043e\u043f\u0440\u0430\u0432\u043a\u0438"

.field static final TYPE_RU_ANS:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u0432\u0435\u0442\u0430"

.field static final TYPE_RU_ATT:Ljava/lang/String; = "\u0412\u043d\u0438\u043c\u0430\u043d\u0438\u0435!"

.field static final TYPE_RU_AVR:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u0440\u0438\u0446\u0430\u043d\u0438\u044f"

.field static final TYPE_RU_CAUS:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0432\u044b\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u0447\u0438\u043d\u044b"

.field static final TYPE_RU_CERT:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u043f\u0435\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u043d\u043e\u0441\u0442\u0438"

.field static final TYPE_RU_CIRC:Ljava/lang/String; = "\u043e\u0431\u0441\u0442\u043e\u044f\u0442\u0435\u043b\u044c\u0441\u0442\u0432\u0435\u043d\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430"

.field static final TYPE_RU_COM:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u043d\u043e\u0441\u0442\u0438"

.field static final TYPE_RU_COND:Ljava/lang/String; = "\u0438\u043c\u044f \u043f\u0440\u0438\u043b\u0430\u0433\u0430\u0442\u0435\u043b\u044c\u043d\u043e\u0435"

.field static final TYPE_RU_CONJ:Ljava/lang/String; = "\u0421\u043e\u0435\u0434\u0438\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0441\u043e\u044e\u0437"

.field static final TYPE_RU_DEM:Ljava/lang/String; = "\u0443\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e\u0438\u043c\u0435\u043d\u0438\u0435"

.field static final TYPE_RU_DET:Ljava/lang/String; = "\u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u0435\u043b\u044c"

.field static TYPE_RU_DIST:Ljava/lang/String; = "\u0420\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u0435"

.field static final TYPE_RU_EMPH:Ljava/lang/String; = "\u043f\u0440\u0435\u0444\u0438\u043a\u0441 \"\u043b\u044f\u043c\" \u0434\u043b\u044f \u0443\u0441\u0438\u043b\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_EQ:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0443\u0440\u0430\u0432\u043d\u0438\u0432\u0430\u043d\u0438\u044f"

.field static final TYPE_RU_EXH:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_EXL:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043f\u043e\u044f\u0441\u043d\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_EXP:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_FUT:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0431\u0443\u0434\u0443\u0449\u0435\u0433\u043e \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

.field static final TYPE_RU_IMPV:Ljava/lang/String; = "\u043f\u043e\u0432\u0435\u043b\u0438\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430 \"\u043b\u044f\u043c\""

.field static final TYPE_RU_INC:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043d\u0430\u0447\u0438\u043d\u0430\u043d\u0438\u044f"

.field static final TYPE_RU_INL:Ljava/lang/String; = "\u043e\u0442\u0434\u0435\u043b\u044c\u043d\u044b\u0435 \u0431\u0443\u043a\u0432\u044b \u0432 \u043d\u0430\u0447\u0430\u043b\u0435 \u043d\u0435\u043a\u043e\u0442\u043e\u0440\u044b\u0445 \u0441\u0443\u0440"

.field static final TYPE_RU_INT:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043f\u043e\u044f\u0441\u043d\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_INTG:Ljava/lang/String; = "\u0432\u043e\u043f\u0440\u043e\u0441\u0438\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430"

.field static final TYPE_RU_LEMMA_INGA:Ljava/lang/String; = "\u041b\u0435\u043c\u043c\u0430/\u041f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u043d\u0430\u044f: "

.field static final TYPE_RU_LOC:Ljava/lang/String; = "\u043d\u0430\u0440\u0435\u0447\u0438\u0435 \u043c\u0435\u0441\u0442\u0430"

.field static final TYPE_RU_N:Ljava/lang/String; = "\u0438\u043c\u044f \u0441\u0443\u0449\u0435\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435"

.field static final TYPE_RU_NEG:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u0440\u0438\u0446\u0430\u043d\u0438\u044f"

.field static final TYPE_RU_NV:Ljava/lang/String; = "\u0433\u043b\u0430\u0433\u043e\u043b"

.field static final TYPE_RU_P:Ljava/lang/String; = "\u043f\u0440\u0435\u0434\u043b\u043e\u0433"

.field static final TYPE_RU_PN:Ljava/lang/String; = "\u0418\u043c\u044f \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u043d\u043e\u0435"

.field static TYPE_RU_PREV:Ljava/lang/String; = " "

.field static final TYPE_RU_PRO:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0437\u0430\u043f\u0440\u0435\u0442\u0430"

.field static final TYPE_RU_PRON:Ljava/lang/String; = "\u043b\u0438\u0447\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e\u0438\u043c\u0435\u043d\u0438\u0435"

.field static final TYPE_RU_PRP:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0446\u0435\u043b\u0438"

.field static final TYPE_RU_REL:Ljava/lang/String; = "\u043e\u0442\u043d\u043e\u0441\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e\u0438\u043c\u0435\u043d\u0438\u0435"

.field static final TYPE_RU_REM:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0432\u043e\u0437\u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_RES:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_RET:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u043a\u0430\u0437\u0430"

.field static final TYPE_RU_ROOT_INGA:Ljava/lang/String; = "\u041a\u043e\u0440\u0435\u043d\u044c: "

.field static final TYPE_RU_RSLT:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u0433\u043e \u043f\u0440\u0435\u0434\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0432\u043d\u0443\u0442\u0440\u0438 \u0441\u043b\u043e\u0436\u043d\u043e\u043f\u043e\u0434\u0447\u0438\u043d\u0435\u043d\u043d\u043e\u0433\u043e"

.field static final TYPE_RU_SUB:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043c\u0430\u0441\u0434\u0430\u0440\u0430"

.field static final TYPE_RU_SUP:Ljava/lang/String; = "\u0434\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430"

.field static final TYPE_RU_SUR:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0443\u0434\u0438\u0432\u043b\u0435\u043d\u0438\u044f"

.field static final TYPE_RU_T:Ljava/lang/String; = "\u043d\u0430\u0440\u0435\u0447\u0438\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

.field static final TYPE_RU_V:Ljava/lang/String; = "\u0413\u043b\u0430\u0433\u043e\u043b"

.field static final TYPE_RU_VOC:Ljava/lang/String; = "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u044f"

.field static final TYPE_SUB:Ljava/lang/String; = "SUB"

.field static final TYPE_SUP:Ljava/lang/String; = "SUP"

.field static final TYPE_SUR:Ljava/lang/String; = "SUR"

.field static final TYPE_T:Ljava/lang/String; = "T"

.field static final TYPE_V:Ljava/lang/String; = "V"

.field static final TYPE_VOC:Ljava/lang/String; = "VOC"


# instance fields
.field ar:Landroid/text/SpannableStringBuilder;

.field ayaWords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GramFromdb;",
            ">;"
        }
    .end annotation
.end field

.field contSubWords:I

.field ruInfa:Landroid/text/SpannableStringBuilder;

.field ruParts:Landroid/text/SpannableStringBuilder;

.field subWordsPos:I

.field wdb:Ling/galgaev/quran/objects/GramFromdb;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "line.separator"

    .line 121
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/common/GrammaInfaHelper;->NEW_LINE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/GramFromdb;",
            ">;)V"
        }
    .end annotation

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 292
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ar:Landroid/text/SpannableStringBuilder;

    .line 294
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruParts:Landroid/text/SpannableStringBuilder;

    .line 300
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruInfa:Landroid/text/SpannableStringBuilder;

    .line 283
    iput-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ayaWords:Ljava/util/List;

    return-void
.end method

.method private getType(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 130
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "RSLT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x26

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "PRON"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x20

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "INTG"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x18

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "IMPV"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x14

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "EMPH"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xe

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "CONJ"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xb

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "COND"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xa

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "CIRC"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x8

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "CERT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x7

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "CAUS"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x6

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "ADDR"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "VOC"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x2c

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "SUR"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x29

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "SUP"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x28

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "SUB"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x27

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "RET"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x25

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "RES"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x24

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "REM"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x23

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "REL"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x22

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "PRP"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x21

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "PRO"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x1f

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "NEG"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x1b

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "LOC"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x19

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "INT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x17

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "INL"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x16

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "INC"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x15

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "FUT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x13

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "EXP"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x12

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "EXL"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x11

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "EXH"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x10

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "DET"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xd

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "DEM"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xc

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "COM"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x9

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "AVR"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x5

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "ATT"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x4

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "ANS"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "AMD"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    goto :goto_1

    :sswitch_25
    const-string v0, "ACC"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_1

    :sswitch_26
    const-string v0, "PN"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x1e

    goto :goto_1

    :sswitch_27
    const-string v0, "NV"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x1c

    goto :goto_1

    :sswitch_28
    const-string v0, "EQ"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0xf

    goto :goto_1

    :sswitch_29
    const-string v0, "V"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x2b

    goto :goto_1

    :sswitch_2a
    const-string v0, "T"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x2a

    goto :goto_1

    :sswitch_2b
    const-string v0, "P"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x1d

    goto :goto_1

    :sswitch_2c
    const-string v0, "N"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x1a

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p2, -0x1

    :goto_1
    const v0, -0x258f2a

    const-string v2, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043f\u043e\u044f\u0441\u043d\u0435\u043d\u0438\u044f"

    const v3, -0x2c2c2d

    const v4, -0x783106

    const-string v5, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u0440\u0438\u0446\u0430\u043d\u0438\u044f"

    const-string v6, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0438\u0441\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    const v7, -0x117d12

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    const p2, -0x3f3f40

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u044f"

    .line 265
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_1
    const p2, -0xf7f80

    const-string v0, "\u0413\u043b\u0430\u0433\u043e\u043b"

    .line 262
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_2
    const-string p2, "\u043d\u0430\u0440\u0435\u0447\u0438\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

    .line 259
    invoke-virtual {p0, p1, p2, v3, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_3
    const p2, -0x232324

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0443\u0434\u0438\u0432\u043b\u0435\u043d\u0438\u044f"

    .line 256
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_4
    const-string p2, "\u0434\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430"

    .line 253
    invoke-virtual {p0, p1, p2, v0, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_5
    const-string p2, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043c\u0430\u0441\u0434\u0430\u0440\u0430"

    .line 250
    invoke-virtual {p0, p1, p2, v0, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_6
    const p2, -0xb5ba0

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u0433\u043e \u043f\u0440\u0435\u0434\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0432\u043d\u0443\u0442\u0440\u0438 \u0441\u043b\u043e\u0436\u043d\u043e\u043f\u043e\u0434\u0447\u0438\u043d\u0435\u043d\u043d\u043e\u0433\u043e"

    .line 247
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_7
    const/16 p2, -0x1b1f

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u043a\u0430\u0437\u0430"

    .line 244
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    .line 241
    :pswitch_8
    invoke-virtual {p0, p1, v6, v7, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_9
    const/16 p2, -0xf0b

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0432\u043e\u0437\u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    .line 238
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_a
    const p2, -0x50f1a

    const-string v0, "\u043e\u0442\u043d\u043e\u0441\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e\u0438\u043c\u0435\u043d\u0438\u0435"

    .line 235
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_b
    const p2, -0x51429

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0446\u0435\u043b\u0438"

    .line 232
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_c
    const/16 p2, -0x10

    const-string v0, "\u043b\u0438\u0447\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e\u0438\u043c\u0435\u043d\u0438\u0435"

    .line 229
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_d
    const/16 p2, -0x510

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0437\u0430\u043f\u0440\u0435\u0442\u0430"

    .line 226
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_e
    const/16 p2, -0x2900

    const-string v0, "\u0418\u043c\u044f \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u043d\u043e\u0435"

    .line 223
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_f
    const p2, -0xff4001

    const-string v0, "\u043f\u0440\u0435\u0434\u043b\u043e\u0433"

    .line 220
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_10
    const-string p2, "\u0433\u043b\u0430\u0433\u043e\u043b"

    .line 217
    invoke-virtual {p0, p1, p2, v4, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_11
    const p2, -0x783115

    .line 214
    invoke-virtual {p0, p1, v5, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_12
    const p2, -0x52271a

    const-string v0, "\u0438\u043c\u044f \u0441\u0443\u0449\u0435\u0441\u0442\u0432\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0435"

    .line 211
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_13
    const p2, -0x4f1f1a

    const-string v0, "\u043d\u0430\u0440\u0435\u0447\u0438\u0435 \u043c\u0435\u0441\u0442\u0430"

    .line 208
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_14
    const p2, -0xff312f

    const-string v0, "\u0432\u043e\u043f\u0440\u043e\u0441\u0438\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430"

    .line 205
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_15
    const p2, -0xb72e34

    .line 202
    invoke-virtual {p0, p1, v2, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_16
    const p2, -0xbf1f30

    const-string v0, "\u043e\u0442\u0434\u0435\u043b\u044c\u043d\u044b\u0435 \u0431\u0443\u043a\u0432\u044b \u0432 \u043d\u0430\u0447\u0430\u043b\u0435 \u043d\u0435\u043a\u043e\u0442\u043e\u0440\u044b\u0445 \u0441\u0443\u0440"

    .line 199
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_17
    const p2, -0x80002c

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043d\u0430\u0447\u0438\u043d\u0430\u043d\u0438\u044f"

    .line 196
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_18
    const p2, -0x501112

    const-string v0, "\u043f\u043e\u0432\u0435\u043b\u0438\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430 \"\u043b\u044f\u043c\""

    .line 193
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_19
    const p2, -0x1f0001

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0431\u0443\u0434\u0443\u0449\u0435\u0433\u043e \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

    .line 190
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    .line 187
    :pswitch_1a
    invoke-virtual {p0, p1, v6, v7, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    .line 184
    :pswitch_1b
    invoke-virtual {p0, p1, v2, v7, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    .line 181
    :pswitch_1c
    invoke-virtual {p0, p1, v6, v7, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_1d
    const-string p2, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0443\u0440\u0430\u0432\u043d\u0438\u0432\u0430\u043d\u0438\u044f"

    .line 178
    invoke-virtual {p0, p1, p2, v7, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_1e
    const-string p2, "\u043f\u0440\u0435\u0444\u0438\u043a\u0441 \"\u043b\u044f\u043c\" \u0434\u043b\u044f \u0443\u0441\u0438\u043b\u0435\u043d\u0438\u044f"

    .line 175
    invoke-virtual {p0, p1, p2, v7, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_1f
    const-string p2, "\u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u0435\u043b\u044c"

    .line 172
    invoke-virtual {p0, p1, p2, v3, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto/16 :goto_2

    :pswitch_20
    const-string p2, "\u0443\u043a\u0430\u0437\u0430\u0442\u0435\u043b\u044c\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e\u0438\u043c\u0435\u043d\u0438\u0435"

    .line 169
    invoke-virtual {p0, p1, p2, v4, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_21
    const/high16 p2, -0x10000

    const-string v0, "\u0421\u043e\u0435\u0434\u0438\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0441\u043e\u044e\u0437"

    .line 166
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_22
    const p2, -0x214779

    const-string v0, "\u0438\u043c\u044f \u043f\u0440\u0438\u043b\u0430\u0433\u0430\u0442\u0435\u043b\u044c\u043d\u043e\u0435"

    .line 163
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_23
    const p2, -0xa214d

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u043d\u043e\u0441\u0442\u0438"

    .line 160
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_24
    const/16 p2, -0x2153

    const-string v0, "\u043e\u0431\u0441\u0442\u043e\u044f\u0442\u0435\u043b\u044c\u0441\u0442\u0432\u0435\u043d\u043d\u0430\u044f \u0447\u0430\u0441\u0442\u0438\u0446\u0430"

    .line 157
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_25
    const/16 p2, -0x1b3c

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u043f\u0435\u0440\u0435\u0434\u0435\u043b\u0435\u043d\u043d\u043e\u0441\u0442\u0438"

    .line 154
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_26
    const/16 p2, -0x724

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u0432\u044b\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u0447\u0438\u043d\u044b"

    .line 151
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_27
    const p2, -0x6bff2d

    .line 148
    invoke-virtual {p0, p1, v5, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_28
    const p2, -0x75d41e

    const-string v0, "\u0412\u043d\u0438\u043c\u0430\u043d\u0438\u0435!"

    .line 145
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_29
    const p2, -0x6c8f25

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043e\u0442\u0432\u0435\u0442\u0430"

    .line 142
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_2a
    const p2, -0x45aa2d

    const-string v0, "\u0447\u0430\u0441\u0442\u0438\u0446\u0430 \u043f\u043e\u043f\u0440\u0430\u0432\u043a\u0438"

    .line 139
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_2b
    const p2, -0xff01

    const-string v0, "\u041f\u0440\u0435\u0434\u043b\u043e\u0433 \u0432\u0438\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u0430\u0434\u0435\u0436\u0430"

    .line 136
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_2

    :pswitch_2c
    const p2, -0xf0010

    const-string v0, "\u0430\u0434\u0440\u0435\u0441\u0441"

    .line 133
    invoke-virtual {p0, p1, v0, p2, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V

    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x4e -> :sswitch_2c
        0x50 -> :sswitch_2b
        0x54 -> :sswitch_2a
        0x56 -> :sswitch_29
        0x8ac -> :sswitch_28
        0x9c8 -> :sswitch_27
        0x9fe -> :sswitch_26
        0xfc61 -> :sswitch_25
        0xfd98 -> :sswitch_24
        0xfdc6 -> :sswitch_23
        0xfe81 -> :sswitch_22
        0xfebd -> :sswitch_21
        0x10561 -> :sswitch_20
        0x107ec -> :sswitch_1f
        0x107f3 -> :sswitch_1e
        0x10df5 -> :sswitch_1d
        0x10df9 -> :sswitch_1c
        0x10dfd -> :sswitch_1b
        0x11165 -> :sswitch_1a
        0x11bbe -> :sswitch_19
        0x11bc7 -> :sswitch_18
        0x11bcf -> :sswitch_17
        0x12720 -> :sswitch_16
        0x12d70 -> :sswitch_15
        0x1368d -> :sswitch_14
        0x1368e -> :sswitch_13
        0x13c79 -> :sswitch_12
        0x13c7a -> :sswitch_11
        0x13c80 -> :sswitch_10
        0x13c81 -> :sswitch_f
        0x14220 -> :sswitch_e
        0x1422e -> :sswitch_d
        0x14230 -> :sswitch_c
        0x14caa -> :sswitch_b
        0x1e93f1 -> :sswitch_a
        0x1f737c -> :sswitch_9
        0x1f8224 -> :sswitch_8
        0x1f9117 -> :sswitch_7
        0x1fa722 -> :sswitch_6
        0x1fa728 -> :sswitch_5
        0x2088a0 -> :sswitch_4
        0x225a2a -> :sswitch_3
        0x225e58 -> :sswitch_2
        0x259b61 -> :sswitch_1
        0x268789 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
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

.method private setWordAction(II)V
    .locals 0

    return-void
.end method


# virtual methods
.method public getWordInfo(I)Ling/galgaev/quran/objects/GramWordFinalResult;
    .locals 2

    .line 305
    new-instance v0, Ling/galgaev/quran/objects/GramWordFinalResult;

    invoke-direct {v0}, Ling/galgaev/quran/objects/GramWordFinalResult;-><init>()V

    .line 307
    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ayaWords:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/GramFromdb;

    iput-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    .line 309
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getCont()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->contSubWords:I

    const/4 p1, 0x0

    .line 310
    iput p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->subWordsPos:I

    .line 312
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ar:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 313
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruParts:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 314
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruInfa:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->clear()V

    .line 318
    iget p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->contSubWords:I

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    const/4 v1, 0x5

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 323
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getAr5()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getPos5()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->getType(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getAr4()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getPos4()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->getType(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getAr3()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getPos3()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->getType(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getAr2()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getPos2()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->getType(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getAr1()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getPos1()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Ling/galgaev/quran/common/GrammaInfaHelper;->getType(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getLemma()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getLemma()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_4

    .line 340
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruInfa:Landroid/text/SpannableStringBuilder;

    sget-object v1, Ling/galgaev/quran/common/GrammaInfaHelper;->NEW_LINE:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    sget-object v1, Ling/galgaev/quran/common/GrammaInfaHelper;->NEW_LINE:Ljava/lang/String;

    .line 341
    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    const-string v1, "\u041b\u0435\u043c\u043c\u0430/\u041f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u043d\u0430\u044f: "

    .line 342
    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    .line 343
    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getLemma()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 346
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getRoot_ar()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/GramFromdb;->getRoot_ar()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_5

    .line 347
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruInfa:Landroid/text/SpannableStringBuilder;

    sget-object v1, Ling/galgaev/quran/common/GrammaInfaHelper;->NEW_LINE:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    const-string v1, "\u041a\u043e\u0440\u0435\u043d\u044c: "

    .line 348
    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    iget-object v1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->wdb:Ling/galgaev/quran/objects/GramFromdb;

    .line 349
    invoke-virtual {v1}, Ling/galgaev/quran/objects/GramFromdb;->getRoot_ar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 352
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ar:Landroid/text/SpannableStringBuilder;

    const-string v1, "\r"

    invoke-virtual {p1, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 353
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ar:Landroid/text/SpannableStringBuilder;

    iput-object p1, v0, Ling/galgaev/quran/objects/GramWordFinalResult;->wAr:Landroid/text/SpannableStringBuilder;

    .line 354
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruParts:Landroid/text/SpannableStringBuilder;

    iput-object p1, v0, Ling/galgaev/quran/objects/GramWordFinalResult;->partsRu:Landroid/text/SpannableStringBuilder;

    .line 355
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruInfa:Landroid/text/SpannableStringBuilder;

    iput-object p1, v0, Ling/galgaev/quran/objects/GramWordFinalResult;->moreInfa:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method setTypeParams(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 3

    .line 366
    new-instance p4, Landroid/text/SpannableString;

    invoke-direct {p4, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 367
    new-instance v0, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;

    invoke-direct {v0, p0, p3}, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;-><init>(Ling/galgaev/quran/common/GrammaInfaHelper;I)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x0

    const/high16 v2, 0xff0000

    invoke-virtual {p4, v0, v1, p1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 369
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ar:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1, v1, p4}, Landroid/text/SpannableStringBuilder;->insert(ILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 372
    iget p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->subWordsPos:I

    if-eqz p1, :cond_0

    .line 374
    iget-object p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruParts:Landroid/text/SpannableStringBuilder;

    const-string p4, " | "

    invoke-virtual {p1, p4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 377
    :cond_0
    new-instance p1, Landroid/text/SpannableString;

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 378
    new-instance p4, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;

    invoke-direct {p4, p0, p3}, Ling/galgaev/quran/common/GrammaInfaHelper$VaiSpan;-><init>(Ling/galgaev/quran/common/GrammaInfaHelper;I)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p3, 0x21

    invoke-virtual {p1, p4, v1, p2, p3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 381
    iget-object p2, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->ruParts:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p2, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 382
    iget p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->subWordsPos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ling/galgaev/quran/common/GrammaInfaHelper;->subWordsPos:I

    return-void
.end method
