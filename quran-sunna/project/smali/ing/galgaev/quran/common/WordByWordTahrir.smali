.class public Ling/galgaev/quran/common/WordByWordTahrir;
.super Ljava/lang/Object;
.source "WordByWordTahrir.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field static final BAG:Ljava/lang/String; = " \u200f"

.field static final EMPTY:Ljava/lang/String; = ""

.field static final HIZB:Ljava/lang/String; = "\u06de"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final RES_WORDS:Ljava/lang/String;

.field static final RES_WORDS_RU:Ljava/lang/String;

.field static final RES_WORDS_TJVD:Ljava/lang/String;

.field static final SPACE:Ljava/lang/String; = " "

.field public static final STRING_TAB:Ljava/lang/String; = "    "

.field public static final UNDERSCORE:Ljava/lang/String; = "_"

.field static final UNTD:Ljava/lang/String; = "-"

.field static final UNTD_SYM:Ljava/lang/String; = "*"

.field public static final WORDS_MUSHAF_AND_TRANS:I = 0x3

.field public static final WORDS_MUSHAF_SIMPLE:I = 0x1

.field public static final WORDS_MUSHAF_TAJVID:I = 0x2

.field static final bsm:Ljava/lang/String; = "\u0628\u0650\u0633\u0652\u0645\u0650 \u0671\u0644\u0644\u0651\u064e\u0647\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0652\u0645\u064e\u0670\u0646\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0650\u064a\u0645\u0650"


# instance fields
.field ArabVisibility:Ljava/lang/Boolean;

.field PerevodVisibility:Ljava/lang/Boolean;

.field private allWords:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field ar:Lcom/mta/tehreer/widget/TLabel;

.field arabWord:Ljava/lang/StringBuilder;

.field private colorArabic:I

.field private colorPerevod:I

.field private columnNow:Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field private final dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

.field private idFontTL:I

.field intervalArabic:F

.field intervalPerevod:F

.field private isAddTab:Z

.field private isClickWord:Z

.field private isQFormat:Z

.field private isTadjwid:Z

.field private mInflater:Landroid/view/LayoutInflater;

.field private nightRead:Z

.field oneRuWord:Ljava/lang/StringBuilder;

.field pngVisibility:Ljava/lang/Boolean;

.field private podkrashivat_chitaemoe:Z

.field private final res:Landroid/content/res/Resources;

.field ru:Landroid/widget/TextView;

.field private rzmArabic:I

.field private rzmPerevod:I

.field private rzmTahrirArabic:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private suraNum:I

.field private tableNow:Ljava/lang/String;

.field trans:Ljava/lang/String;

.field uniLine:Landroid/view/View;

.field verMushaf:Ljava/lang/String;

.field private verWordsMushaf:I

.field private wordsQRes:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS_TJVD:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS_RU:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/view/LayoutInflater;I)V
    .locals 1

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isClickWord:Z

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isTadjwid:Z

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->arabWord:Ljava/lang/StringBuilder;

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->oneRuWord:Ljava/lang/StringBuilder;

    .line 204
    iput-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    .line 205
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->res:Landroid/content/res/Resources;

    .line 206
    iput-object p3, p0, Ling/galgaev/quran/common/WordByWordTahrir;->mInflater:Landroid/view/LayoutInflater;

    .line 207
    iput-object p2, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    .line 208
    iput p4, p0, Ling/galgaev/quran/common/WordByWordTahrir;->suraNum:I

    .line 217
    new-instance p2, Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-direct {p2, p1}, Ling/galgaev/quran/database/DB_Local_Timings;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/common/WordByWordTahrir;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    .line 218
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-virtual {p1}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/WordByWordTahrir;II)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/WordByWordTahrir;->setWordAction(II)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/WordByWordTahrir;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isClickWord:Z

    return p0
.end method

.method private createWordBox(Lcom/nex3z/flowlayout/FlowLayout;)Landroid/widget/RelativeLayout;
    .locals 3

    .line 165
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00b4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 166
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/WordByWordTahrir;->findTextViewAndSetParams(Landroid/widget/RelativeLayout;)V

    .line 167
    invoke-virtual {p1, v0}, Lcom/nex3z/flowlayout/FlowLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private findTextViewAndSetParams(Landroid/widget/RelativeLayout;)V
    .locals 1

    .line 173
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/WordByWordTahrir;->findTextViews(Landroid/widget/RelativeLayout;)V

    .line 175
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->colorArabic:I

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 176
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmTahrirArabic:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 177
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->idFontTL:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 180
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ru:Landroid/widget/TextView;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->colorPerevod:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ru:Landroid/widget/TextView;

    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmPerevod:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 182
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ru:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method private findTextViews(Landroid/widget/RelativeLayout;)V
    .locals 4

    const/4 v0, 0x0

    .line 192
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v2, 0x1

    const v3, 0x7f09037c

    if-ne v1, v3, :cond_0

    .line 194
    check-cast v0, Lcom/mta/tehreer/widget/TLabel;

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    .line 195
    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ru:Landroid/widget/TextView;

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    iput-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    .line 198
    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ru:Landroid/widget/TextView;

    :goto_0
    return-void
.end method

.method private setWordAction(II)V
    .locals 3

    .line 269
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 270
    iget-object v1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 271
    iget v1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->suraNum:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "nomerAya"

    .line 272
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerSlova"

    .line 273
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 274
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public collectSpanAya(II)Landroid/text/SpannableStringBuilder;
    .locals 8

    .line 239
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 240
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isTadjwid:Z

    if-eqz v2, :cond_0

    sget-object v2, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS_TJVD:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v2, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "array"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 242
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 244
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_3

    if-eq p2, v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    const/16 v5, 0x9

    if-eq p2, v5, :cond_2

    const/4 p2, 0x1

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    :goto_2
    and-int/2addr p2, v4

    if-eqz p2, :cond_3

    const-string p2, "\u0628\u0650\u0633\u0652\u0645\u0650 \u0671\u0644\u0644\u0651\u064e\u0647\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0652\u0645\u064e\u0670\u0646\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0650\u064a\u0645\u0650"

    .line 248
    invoke-virtual {v1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p2

    const-string v4, "line.separator"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 252
    :cond_3
    aget-object p2, v0, v2

    const-string v4, "\u06de"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    const/4 p2, 0x0

    .line 256
    :goto_4
    array-length v4, v0

    if-ge p2, v4, :cond_6

    .line 257
    new-instance v4, Landroid/text/SpannableString;

    iget-boolean v5, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isTadjwid:Z

    if-eqz v5, :cond_5

    aget-object v5, v0, p2

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    goto :goto_5

    :cond_5
    aget-object v5, v0, p2

    :goto_5
    invoke-direct {v4, v5}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 258
    new-instance v5, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;

    sub-int v6, p2, v3

    iget v7, p0, Ling/galgaev/quran/common/WordByWordTahrir;->colorArabic:I

    invoke-direct {v5, p0, p1, v6, v7}, Ling/galgaev/quran/common/WordByWordTahrir$VaiSpan;-><init>(Ling/galgaev/quran/common/WordByWordTahrir;III)V

    invoke-virtual {v4}, Landroid/text/SpannableString;->length()I

    move-result v6

    const/high16 v7, 0xff0000

    invoke-virtual {v4, v5, v2, v6, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 259
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const-string v4, "    "

    .line 260
    invoke-virtual {v1, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_4

    :cond_6
    return-object v1
.end method

.method public convertSpToPixels(F)I
    .locals 2

    .line 232
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->res:Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public setFontsSizeDynamicly(II)V
    .locals 0

    .line 278
    iput p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmTahrirArabic:I

    .line 279
    iput p2, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmPerevod:I

    return-void
.end method

.method public setSuraNum(I)V
    .locals 0

    .line 225
    iput p1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->suraNum:I

    .line 226
    invoke-virtual {p0}, Ling/galgaev/quran/common/WordByWordTahrir;->zagruz()V

    return-void
.end method

.method public setWords(Lcom/nex3z/flowlayout/FlowLayout;II)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 90
    iget-object v4, v0, Ling/galgaev/quran/common/WordByWordTahrir;->res:Landroid/content/res/Resources;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Ling/galgaev/quran/common/WordByWordTahrir;->wordsQRes:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "array"

    const-string v8, "ing.galgaev.quran"

    invoke-virtual {v4, v5, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 91
    iget-object v5, v0, Ling/galgaev/quran/common/WordByWordTahrir;->res:Landroid/content/res/Resources;

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 93
    array-length v5, v4

    const/4 v7, 0x0

    .line 96
    aget-object v8, v4, v7

    const-string v9, "\u06de"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 99
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/nex3z/flowlayout/FlowLayout;->getChildCount()I

    move-result v10

    if-eqz v10, :cond_1

    const/4 v10, 0x1

    .line 102
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/nex3z/flowlayout/FlowLayout;->getChildCount()I

    move-result v11

    if-ge v10, v11, :cond_1

    .line 103
    invoke-virtual {v1, v10}, Lcom/nex3z/flowlayout/FlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/RelativeLayout;

    const/16 v12, 0x8

    .line 105
    invoke-virtual {v11, v12}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    :goto_2
    if-ge v10, v5, :cond_5

    .line 112
    invoke-virtual {v1, v10}, Lcom/nex3z/flowlayout/FlowLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/RelativeLayout;

    if-nez v11, :cond_2

    .line 115
    invoke-direct/range {p0 .. p1}, Ling/galgaev/quran/common/WordByWordTahrir;->createWordBox(Lcom/nex3z/flowlayout/FlowLayout;)Landroid/widget/RelativeLayout;

    move-result-object v11

    goto :goto_3

    .line 117
    :cond_2
    invoke-virtual {v11, v7}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 118
    invoke-direct {v0, v11}, Ling/galgaev/quran/common/WordByWordTahrir;->findTextViews(Landroid/widget/RelativeLayout;)V

    :goto_3
    sub-int v12, v10, v8

    .line 122
    iget-boolean v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->isClickWord:Z

    if-eqz v13, :cond_3

    .line 123
    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    new-instance v14, Ling/galgaev/quran/common/WordByWordTahrir$1;

    invoke-direct {v14, v0, v2, v12}, Ling/galgaev/quran/common/WordByWordTahrir$1;-><init>(Ling/galgaev/quran/common/WordByWordTahrir;II)V

    invoke-virtual {v13, v14}, Lcom/mta/tehreer/widget/TLabel;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    :cond_3
    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->arabWord:Ljava/lang/StringBuilder;

    const v14, 0x7fffffff

    invoke-virtual {v13, v7, v14}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 132
    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->oneRuWord:Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7, v14}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 133
    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->arabWord:Ljava/lang/StringBuilder;

    aget-object v14, v4, v10

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, -0x1

    if-eq v12, v13, :cond_4

    .line 136
    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->oneRuWord:Ljava/lang/StringBuilder;

    iget-object v14, v0, Ling/galgaev/quran/common/WordByWordTahrir;->allWords:Ljava/util/Map;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v12, 0x1

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v14, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    :goto_4
    iget-object v9, v0, Ling/galgaev/quran/common/WordByWordTahrir;->allWords:Ljava/util/Map;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int v14, v10, v8

    add-int/lit8 v14, v14, 0x2

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    add-int/lit8 v13, v10, 0x1

    if-ge v13, v5, :cond_4

    if-eqz v9, :cond_4

    const-string v14, "*"

    .line 141
    invoke-virtual {v9, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_4

    .line 142
    iget-object v9, v0, Ling/galgaev/quran/common/WordByWordTahrir;->arabWord:Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v4, v13

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    iget-object v9, v0, Ling/galgaev/quran/common/WordByWordTahrir;->oneRuWord:Ljava/lang/StringBuilder;

    const-string v10, "-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v10}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    move v10, v13

    goto :goto_4

    .line 153
    :cond_4
    iget-object v9, v0, Ling/galgaev/quran/common/WordByWordTahrir;->arabWord:Ljava/lang/StringBuilder;

    const-string v13, " \u200f"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    iget-object v9, v0, Ling/galgaev/quran/common/WordByWordTahrir;->ar:Lcom/mta/tehreer/widget/TLabel;

    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->arabWord:Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v13

    invoke-virtual {v9, v13}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 156
    iget-object v9, v0, Ling/galgaev/quran/common/WordByWordTahrir;->ru:Landroid/widget/TextView;

    iget-object v13, v0, Ling/galgaev/quran/common/WordByWordTahrir;->oneRuWord:Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, ""

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Landroid/widget/RelativeLayout;->setTag(Ljava/lang/Object;)V

    const/4 v9, 0x1

    add-int/2addr v10, v9

    goto/16 :goto_2

    :cond_5
    return-void
.end method

.method public zagruz()V
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "WordByWord zagruz"

    .line 309
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "PNGVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->pngVisibility:Ljava/lang/Boolean;

    .line 311
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "ArabVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ArabVisibility:Ljava/lang/Boolean;

    .line 312
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "PerevodVisibilityChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->PerevodVisibility:Ljava/lang/Boolean;

    .line 314
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ArabReshapeChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isQFormat:Z

    .line 317
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->podkrashivat_chitaemoe:Z

    .line 318
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "nightRead"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->nightRead:Z

    .line 319
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "WordsTajweedChb"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isTadjwid:Z

    .line 320
    iget-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isTadjwid:Z

    if-eqz v0, :cond_0

    sget-object v0, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS_TJVD:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Ling/galgaev/quran/common/WordByWordTahrir;->RES_WORDS:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->wordsQRes:Ljava/lang/String;

    .line 322
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v3, "Choose_Quran_text"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verMushaf:Ljava/lang/String;

    .line 324
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_4

    .line 326
    iput v2, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verWordsMushaf:I

    .line 328
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verMushaf:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 329
    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verWordsMushaf:I

    goto :goto_2

    .line 330
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verMushaf:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 331
    iput v1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verWordsMushaf:I

    const-string v0, "doshgaski"

    .line 332
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->tableNow:Ljava/lang/String;

    const-string v0, "g1askhe"

    .line 333
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->columnNow:Ljava/lang/String;

    .line 335
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verMushaf:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 337
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->verMushaf:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "doshang"

    .line 338
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->tableNow:Ljava/lang/String;

    const-string v0, "angler"

    .line 339
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->columnNow:Ljava/lang/String;

    .line 342
    :cond_3
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    iget v3, p0, Ling/galgaev/quran/common/WordByWordTahrir;->suraNum:I

    iget-object v4, p0, Ling/galgaev/quran/common/WordByWordTahrir;->tableNow:Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/common/WordByWordTahrir;->columnNow:Ljava/lang/String;

    invoke-virtual {v0, v3, v4, v5}, Ling/galgaev/quran/database/DB_Local_Timings;->getDoshSuraArray(ILjava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->allWords:Ljava/util/Map;

    :cond_4
    :goto_2
    const-string v0, "SuraTransliteration"

    .line 346
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->trans:Ljava/lang/String;

    .line 348
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const/16 v3, 0x1a

    const-string v4, "sizeFont_arab"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmArabic:I

    .line 349
    iget v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmArabic:I

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/WordByWordTahrir;->convertSpToPixels(F)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmTahrirArabic:I

    .line 350
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const/16 v3, 0xf

    const-string v4, "sizeFont_Perevod"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmPerevod:I

    .line 352
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const v3, -0xcdcdce

    const-string v4, "colorFont_arab"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->colorArabic:I

    .line 353
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "colorFont_Perevod"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->colorPerevod:I

    .line 355
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const/16 v3, 0xa

    const-string v4, "sizeInterval_arab"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v0, v4

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->intervalArabic:F

    .line 356
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "sizeInterval_Perevod"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->intervalPerevod:F

    .line 359
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    iget-object v3, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    sget-object v4, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    const-string v5, "ChooseFont_Arab"

    invoke-static {v0, v3, v5, v4}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->shriftArabic:Landroid/graphics/Typeface;

    .line 360
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    iget-object v3, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    const-string v6, "ChooseFont_Perevod"

    invoke-static {v0, v3, v6, v4}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->shriftPerevod:Landroid/graphics/Typeface;

    .line 362
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    iget v3, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmArabic:I

    add-int/2addr v3, v1

    invoke-static {v0, v3}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->rzmArabic:I

    .line 365
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 366
    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->isLongAlifFont(Ljava/lang/String;)Z

    .line 367
    iget-object v1, p0, Ling/galgaev/quran/common/WordByWordTahrir;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1, v0}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->idFontTL:I

    .line 369
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Razdelyat_slova_probelami"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isAddTab:Z

    .line 370
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Clickable_Word"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWordTahrir;->isClickWord:Z

    .line 372
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WordByWord Font "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/WordByWordTahrir;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
