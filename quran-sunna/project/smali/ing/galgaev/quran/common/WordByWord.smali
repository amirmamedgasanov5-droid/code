.class public Ling/galgaev/quran/common/WordByWord;
.super Ljava/lang/Object;
.source "WordByWord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/WordByWord$VaiSpan;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final RES_WORDS:Ljava/lang/String;

.field static final RES_WORDS_RU:Ljava/lang/String;

.field static final RES_WORDS_TJVD:Ljava/lang/String;

.field public static final STRING_TAB:Ljava/lang/String; = "    "

.field public static final UNDERSCORE:Ljava/lang/String; = "_"

.field static final WORDS_MUSHAF_AND_TRANS:I = 0x3

.field static final WORDS_MUSHAF_SIMPLE:I = 0x1

.field static final WORDS_MUSHAF_TAJVID:I = 0x2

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

.field ar:Landroid/widget/TextView;

.field colorArabic:I

.field colorPerevod:I

.field private ctx:Landroid/content/Context;

.field dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

.field private disWidth:I

.field private indxPlayWord:I

.field intervalArabic:F

.field intervalPerevod:F

.field private isAddTab:Z

.field private isClickWord:Z

.field isQFormat:Z

.field private mInflater:Landroid/view/LayoutInflater;

.field nightRead:Z

.field pngVisibility:Ljava/lang/Boolean;

.field podkrashivat_chitaemoe:Z

.field private final res:Landroid/content/res/Resources;

.field ru:Landroid/widget/TextView;

.field rzmArabic:I

.field rzmPerevod:I

.field rzmTahrirArabic:I

.field sPref:Landroid/content/SharedPreferences;

.field shriftArabic:Landroid/graphics/Typeface;

.field shriftPerevod:Landroid/graphics/Typeface;

.field suraNum:I

.field trans:Ljava/lang/String;

.field verMushaf:Ljava/lang/String;

.field verWordsMushaf:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/WordByWord;->RES_WORDS_TJVD:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/WordByWord;->RES_WORDS:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/WordByWord;->RES_WORDS_RU:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/view/LayoutInflater;I)V
    .locals 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    .line 85
    iput-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    .line 86
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->res:Landroid/content/res/Resources;

    .line 87
    iput-object p3, p0, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    .line 88
    iput-object p2, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    .line 89
    iput p4, p0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    .line 91
    move-object p2, p1

    check-cast p2, Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p2

    invoke-interface {p2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p2

    .line 92
    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    .line 93
    invoke-virtual {p2, p3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 94
    iget p2, p3, Landroid/graphics/Point;->x:I

    iput p2, p0, Ling/galgaev/quran/common/WordByWord;->disWidth:I

    .line 99
    new-instance p2, Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-direct {p2, p1}, Ling/galgaev/quran/database/DB_Local_Timings;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/common/WordByWord;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-virtual {p1}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/WordByWord;II)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/WordByWord;->setWordAction(II)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/WordByWord;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    return p0
.end method

.method private createRow()Landroid/widget/LinearLayout;
    .locals 3

    .line 409
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 410
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x1e

    .line 411
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private findTextView(Landroid/widget/RelativeLayout;)V
    .locals 3

    const/4 v0, 0x0

    .line 399
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    .line 400
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getId()I

    move-result v0

    const/4 v1, 0x1

    const v2, 0x7f09037c

    if-ne v0, v2, :cond_0

    .line 401
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    goto :goto_0

    .line 403
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    .line 404
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    :goto_0
    return-void
.end method

.method private setTextViewParams(Landroid/widget/RelativeLayout;)V
    .locals 1

    .line 383
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/WordByWord;->findTextView(Landroid/widget/RelativeLayout;)V

    .line 385
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->colorArabic:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 386
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->rzmArabic:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 387
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->shriftArabic:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 389
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->colorPerevod:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 390
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->rzmPerevod:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 391
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method private setWordAction(II)V
    .locals 3

    .line 775
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 776
    iget-object v1, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 777
    iget v1, p0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "nomerAya"

    .line 778
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerSlova"

    .line 779
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 780
    iget-object p1, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public collectAyaSimple(II)Landroid/text/SpannableStringBuilder;
    .locals 7

    .line 742
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 743
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/WordByWord;->RES_WORDS:Ljava/lang/String;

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

    .line 744
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 746
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_2

    if-eq p2, v3, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x9

    if-eq p2, v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    and-int p2, v4, v3

    if-eqz p2, :cond_2

    const-string p2, "\u0628\u0650\u0633\u0652\u0645\u0650 \u0671\u0644\u0644\u0651\u064e\u0647\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0652\u0645\u064e\u0670\u0646\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0650\u064a\u0645\u0650"

    .line 749
    invoke-virtual {v1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p2

    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_2
    const/4 p2, 0x0

    .line 752
    :goto_2
    array-length v3, v0

    if-ge p2, v3, :cond_3

    .line 755
    new-instance v3, Landroid/text/SpannableString;

    aget-object v4, v0, p2

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 761
    new-instance v4, Ling/galgaev/quran/common/WordByWord$VaiSpan;

    iget v5, p0, Ling/galgaev/quran/common/WordByWord;->colorArabic:I

    invoke-direct {v4, p0, p1, p2, v5}, Ling/galgaev/quran/common/WordByWord$VaiSpan;-><init>(Ling/galgaev/quran/common/WordByWord;III)V

    aget-object v5, v0, p2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    const/high16 v6, 0xff0000

    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 764
    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const-string v3, "    "

    .line 765
    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_3
    return-object v1
.end method

.method public collectAyaTJVD(II)Landroid/text/SpannableStringBuilder;
    .locals 7

    .line 710
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 712
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/WordByWord;->RES_WORDS_TJVD:Ljava/lang/String;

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

    .line 714
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 716
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_2

    if-eq p2, v3, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x9

    if-eq p2, v5, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    and-int p2, v4, v3

    if-eqz p2, :cond_2

    const-string p2, "\u0628\u0650\u0633\u0652\u0645\u0650 \u0671\u0644\u0644\u0651\u064e\u0647\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0652\u0645\u064e\u0670\u0646\u0650 \u0671\u0644\u0631\u0651\u064e\u062d\u0650\u064a\u0645\u0650"

    .line 719
    invoke-virtual {v1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p2

    const-string v3, "line.separator"

    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_2
    const/4 p2, 0x0

    .line 722
    :goto_2
    array-length v3, v0

    if-ge p2, v3, :cond_3

    .line 724
    new-instance v3, Landroid/text/SpannableString;

    aget-object v4, v0, p2

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 730
    new-instance v4, Ling/galgaev/quran/common/WordByWord$VaiSpan;

    iget v5, p0, Ling/galgaev/quran/common/WordByWord;->colorArabic:I

    invoke-direct {v4, p0, p1, p2, v5}, Ling/galgaev/quran/common/WordByWord$VaiSpan;-><init>(Ling/galgaev/quran/common/WordByWord;III)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v5

    const/high16 v6, 0xff0000

    invoke-virtual {v3, v4, v2, v5, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 733
    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const-string v3, "    "

    .line 734
    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_3
    return-object v1
.end method

.method public convertSpToPixels(F)I
    .locals 2

    .line 135
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->res:Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public getCollectedText(I)Landroid/text/SpannableStringBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 114
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/common/WordByWord;->getCollectedText(ILandroid/widget/LinearLayout;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method

.method public getCollectedText(ILandroid/widget/LinearLayout;)Landroid/text/SpannableStringBuilder;
    .locals 3

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getCollectedText "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->verWordsMushaf:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez p2, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    .line 122
    iget p2, p0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/WordByWord;->collectAyaSimple(II)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1

    .line 123
    :cond_2
    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->verWordsMushaf:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 124
    iget p2, p0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/WordByWord;->collectAyaTJVD(II)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 127
    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    invoke-virtual {p0, p2, p1, v0}, Ling/galgaev/quran/common/WordByWord;->setWords(Landroid/widget/LinearLayout;II)V

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public setBihindPicWordsLinLay(Landroid/widget/LinearLayout;II)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 420
    iget-object v4, v0, Ling/galgaev/quran/common/WordByWord;->res:Landroid/content/res/Resources;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Ling/galgaev/quran/common/WordByWord;->RES_WORDS:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "ing.galgaev.quran"

    const-string v8, "array"

    invoke-virtual {v4, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 421
    iget-object v5, v0, Ling/galgaev/quran/common/WordByWord;->res:Landroid/content/res/Resources;

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 429
    array-length v4, v4

    .line 433
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    const-string v8, "raw"

    const-string v9, "a"

    const-string v14, "myLogs"

    if-nez v5, :cond_3

    .line 436
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/common/WordByWord;->createRow()Landroid/widget/LinearLayout;

    move-result-object v5

    move-object/from16 v16, v5

    const/4 v5, 0x0

    const/16 v17, 0x0

    :goto_0
    if-ge v5, v4, :cond_2

    .line 442
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v12, v5, 0x1

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 443
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " adr =  "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v14, v10}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    iget-object v10, v0, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v10, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 446
    iget-object v13, v0, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v19, v12

    add-int/lit8 v12, v5, 0x2

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 449
    iget-object v11, v0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v15, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 450
    iget-object v12, v0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v11

    .line 451
    invoke-static {v11}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 454
    iget-object v12, v0, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    const v13, 0x7f0c00b3

    const/4 v15, 0x0

    invoke-virtual {v12, v13, v15}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/RelativeLayout;

    const v13, 0x7f09037c

    .line 461
    invoke-virtual {v12, v13}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/ImageView;

    const v13, 0x7f090392

    .line 462
    invoke-virtual {v12, v13}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v20

    move-object/from16 v13, v20

    check-cast v13, Landroid/widget/TextView;

    move-object/from16 v20, v14

    .line 469
    iget v14, v0, Ling/galgaev/quran/common/WordByWord;->colorPerevod:I

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 470
    iget v14, v0, Ling/galgaev/quran/common/WordByWord;->rzmPerevod:I

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 471
    iget-object v14, v0, Ling/galgaev/quran/common/WordByWord;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 473
    iget-boolean v14, v0, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    if-eqz v14, :cond_0

    .line 475
    new-instance v14, Ling/galgaev/quran/common/WordByWord$4;

    invoke-direct {v14, v0, v2, v5}, Ling/galgaev/quran/common/WordByWord$4;-><init>(Ling/galgaev/quran/common/WordByWord;II)V

    invoke-virtual {v15, v14}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 494
    :cond_0
    invoke-virtual {v15, v11}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 495
    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, 0x0

    .line 504
    invoke-virtual {v12, v5, v5}, Landroid/widget/RelativeLayout;->measure(II)V

    .line 505
    invoke-virtual {v12}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v5

    add-int v5, v17, v5

    .line 507
    iget v10, v0, Ling/galgaev/quran/common/WordByWord;->disWidth:I

    if-lt v5, v10, :cond_1

    move-object/from16 v10, v16

    .line 508
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 509
    invoke-virtual {v12}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v5

    .line 510
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/common/WordByWord;->createRow()Landroid/widget/LinearLayout;

    move-result-object v10

    goto :goto_1

    :cond_1
    move-object/from16 v10, v16

    :goto_1
    move/from16 v17, v5

    .line 513
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v16, v10

    move/from16 v5, v19

    move-object/from16 v14, v20

    goto/16 :goto_0

    :cond_2
    move-object/from16 v10, v16

    .line 515
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_b

    :cond_3
    move-object/from16 v20, v14

    const/4 v5, 0x0

    .line 524
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    .line 527
    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v11

    const/16 v12, 0x8

    if-ge v5, v11, :cond_6

    .line 529
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_4

    .line 531
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_4
    const/4 v15, 0x1

    .line 534
    :goto_3
    invoke-virtual {v11}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v13

    if-ge v15, v13, :cond_5

    .line 535
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/RelativeLayout;

    .line 537
    invoke-virtual {v13, v12}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v21, 0x0

    :goto_4
    if-ge v5, v4, :cond_f

    .line 550
    iget-object v12, v0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v19, v4

    iget v4, v0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v5, 0x1

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    .line 551
    iget-object v15, v0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v12}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v12

    .line 552
    invoke-static {v12}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 555
    iget-object v15, v0, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    move-object/from16 v22, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v15, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 556
    iget-object v15, v0, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    move/from16 v23, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v24, v8

    add-int/lit8 v8, v5, 0x2

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v15, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 557
    iget-object v4, v0, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 560
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/RelativeLayout;

    const/4 v15, 0x1

    add-int/2addr v11, v15

    if-nez v8, :cond_7

    .line 564
    iget-object v8, v0, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    const/4 v3, 0x0

    const v15, 0x7f0c00b3

    invoke-virtual {v8, v15, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/RelativeLayout;

    const v3, 0x7f09037c

    .line 565
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/ImageView;

    const v3, 0x7f090392

    .line 566
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v25

    move-object/from16 v3, v25

    check-cast v3, Landroid/widget/TextView;

    move-object/from16 v25, v6

    .line 568
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v9

    const-string v9, " \u0421\u041e\u0417\u0414\u0410\u041b \u041d\u041e\u0412\u042b\u0419 \u0411\u041e\u041a\u0421 "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v9, v20

    invoke-static {v9, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    iget v6, v0, Ling/galgaev/quran/common/WordByWord;->colorPerevod:I

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 575
    iget v6, v0, Ling/galgaev/quran/common/WordByWord;->rzmPerevod:I

    int-to-float v6, v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 576
    iget-object v6, v0, Ling/galgaev/quran/common/WordByWord;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 578
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    :cond_7
    move-object/from16 v25, v6

    move-object/from16 v26, v9

    move-object/from16 v9, v20

    const/4 v3, 0x0

    .line 582
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const v3, 0x7f09037c

    .line 583
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v15, v6

    check-cast v15, Landroid/widget/ImageView;

    const v3, 0x7f090392

    .line 584
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    move-object v3, v6

    check-cast v3, Landroid/widget/TextView;

    .line 589
    :goto_5
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v10

    const-string v10, " \u043a\u043e\u0440\u043e\u0431\u043a\u0430 "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    iget-boolean v6, v0, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    if-eqz v6, :cond_8

    .line 593
    new-instance v6, Ling/galgaev/quran/common/WordByWord$5;

    invoke-direct {v6, v0, v2, v5}, Ling/galgaev/quran/common/WordByWord$5;-><init>(Ling/galgaev/quran/common/WordByWord;II)V

    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 601
    :cond_8
    invoke-virtual {v15, v12}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 602
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v6, 0x0

    .line 610
    invoke-virtual {v8, v6, v6}, Landroid/widget/RelativeLayout;->measure(II)V

    .line 611
    invoke-virtual {v8}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v6

    add-int/2addr v13, v6

    .line 613
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u0410\u044f\u0442 "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " \u041f\u043e\u043b\u0435 "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v14, 0x1

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v27, v3

    const-string v3, " \u0428\u0438\u0440\u0438\u043d\u0430 "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v9, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 615
    iget v6, v0, Ling/galgaev/quran/common/WordByWord;->disWidth:I

    if-lt v13, v6, :cond_d

    const/16 v6, 0x8

    .line 617
    invoke-virtual {v8, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 625
    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout;

    .line 627
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " \u0421\u0442\u0440\u043e\u043a\u0430 \u043f\u043e\u0434 \u043d\u043e\u043c\u0435\u0440\u043e\u043c "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "  = "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v6, :cond_9

    const/4 v11, 0x1

    goto :goto_6

    :cond_9
    const/4 v11, 0x0

    :goto_6
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v6, :cond_a

    .line 632
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/common/WordByWord;->createRow()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 633
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x0

    goto :goto_7

    :cond_a
    const/4 v3, 0x0

    .line 635
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 639
    :goto_7
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/RelativeLayout;

    if-nez v8, :cond_b

    .line 643
    iget-object v3, v0, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    const v11, 0x7f0c00b3

    const/4 v13, 0x0

    invoke-virtual {v3, v11, v13}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    const v8, 0x7f09037c

    .line 644
    invoke-virtual {v3, v8}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/ImageView;

    const v8, 0x7f090392

    .line 645
    invoke-virtual {v3, v8}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v18

    move-object/from16 v8, v18

    check-cast v8, Landroid/widget/TextView;

    .line 647
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " ***************** \u0421\u041e\u0417\u0414\u0410\u041b \u041d\u041e\u0412\u042b\u0419 \u0411\u041e\u041a\u0421 "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    iget v11, v0, Ling/galgaev/quran/common/WordByWord;->colorPerevod:I

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 654
    iget v11, v0, Ling/galgaev/quran/common/WordByWord;->rzmPerevod:I

    int-to-float v11, v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 655
    iget-object v11, v0, Ling/galgaev/quran/common/WordByWord;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 657
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v13, v8

    const v11, 0x7f090392

    move-object v8, v3

    goto :goto_8

    :cond_b
    const/4 v3, 0x0

    .line 659
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const v3, 0x7f09037c

    .line 660
    invoke-virtual {v8, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v11

    move-object v14, v11

    check-cast v14, Landroid/widget/ImageView;

    const v11, 0x7f090392

    .line 661
    invoke-virtual {v8, v11}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    .line 663
    :goto_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 665
    iget-boolean v3, v0, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    if-eqz v3, :cond_c

    .line 666
    new-instance v3, Ling/galgaev/quran/common/WordByWord$6;

    invoke-direct {v3, v0, v2, v5}, Ling/galgaev/quran/common/WordByWord$6;-><init>(Ling/galgaev/quran/common/WordByWord;II)V

    invoke-virtual {v14, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 674
    :cond_c
    invoke-virtual {v14, v12}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 675
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    .line 683
    invoke-virtual {v8, v3, v3}, Landroid/widget/RelativeLayout;->measure(II)V

    .line 684
    invoke-virtual {v8}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v5

    add-int/2addr v5, v3

    move v11, v5

    move-object/from16 v20, v6

    move v14, v15

    const v5, 0x7f0c00b3

    const/4 v6, 0x0

    const v10, 0x7f090392

    const/4 v12, 0x1

    goto :goto_9

    :cond_d
    const/4 v3, 0x0

    const v5, 0x7f0c00b3

    const/4 v6, 0x0

    const v10, 0x7f090392

    move v12, v11

    move v11, v13

    move-object/from16 v13, v27

    .line 690
    :goto_9
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v15

    const/4 v3, 0x1

    if-ne v15, v3, :cond_e

    const-string v15, "*"

    invoke-virtual {v7, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    const/4 v15, -0x1

    if-eq v7, v15, :cond_e

    move-object/from16 v7, v21

    .line 692
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v4, 0x8

    .line 693
    invoke-virtual {v8, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_a

    :cond_e
    const/16 v4, 0x8

    move-object/from16 v21, v13

    :goto_a
    move/from16 v3, p3

    move v13, v11

    move v11, v12

    move/from16 v4, v19

    move-object/from16 v10, v20

    move-object/from16 v7, v22

    move/from16 v5, v23

    move-object/from16 v8, v24

    move-object/from16 v6, v25

    const/16 v12, 0x8

    move-object/from16 v20, v9

    move-object/from16 v9, v26

    goto/16 :goto_4

    :cond_f
    :goto_b
    return-void
.end method

.method public setWordIndx(II)V
    .locals 0

    .line 108
    iput p2, p0, Ling/galgaev/quran/common/WordByWord;->indxPlayWord:I

    return-void
.end method

.method public setWords(Landroid/widget/LinearLayout;II)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    .line 148
    iget-object v0, v1, Ling/galgaev/quran/common/WordByWord;->res:Landroid/content/res/Resources;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Ling/galgaev/quran/common/WordByWord;->RES_WORDS:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "array"

    const-string v8, "ing.galgaev.quran"

    invoke-virtual {v0, v5, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 149
    iget-object v5, v1, Ling/galgaev/quran/common/WordByWord;->res:Landroid/content/res/Resources;

    invoke-virtual {v5, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 154
    array-length v7, v5

    .line 158
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const-string v8, ""

    const-string v9, " "

    const-string v11, "*"

    if-nez v0, :cond_4

    .line 160
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/common/WordByWord;->createRow()Landroid/widget/LinearLayout;

    move-result-object v0

    move-object/from16 v16, v0

    const/4 v0, 0x0

    const/16 v17, 0x0

    :goto_0
    if-ge v0, v7, :cond_3

    .line 164
    iget-object v15, v1, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v0, 0x1

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v15, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 165
    iget-object v15, v1, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v0, 0x2

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v15, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 167
    iget-object v13, v1, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    const/4 v4, 0x0

    const v15, 0x7f0c00b2

    invoke-virtual {v13, v15, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/RelativeLayout;

    .line 171
    invoke-direct {v1, v13}, Ling/galgaev/quran/common/WordByWord;->setTextViewParams(Landroid/widget/RelativeLayout;)V

    .line 172
    iget-boolean v4, v1, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    if-eqz v4, :cond_0

    .line 174
    iget-object v4, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    new-instance v15, Ling/galgaev/quran/common/WordByWord$1;

    invoke-direct {v15, v1, v3, v0}, Ling/galgaev/quran/common/WordByWord$1;-><init>(Ling/galgaev/quran/common/WordByWord;II)V

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    if-ge v14, v7, :cond_1

    if-eqz v12, :cond_1

    .line 184
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v15, 0x1

    if-ne v4, v15, :cond_1

    invoke-virtual {v12, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v12, -0x1

    if-eq v4, v12, :cond_1

    .line 185
    iget-object v4, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v0, v5, v0

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v5, v14

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object v0, v1, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 195
    :cond_1
    iget-object v4, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    aget-object v12, v5, v0

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 196
    iget-object v4, v1, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move v14, v0

    :goto_1
    const/4 v4, 0x0

    .line 204
    :try_start_0
    invoke-virtual {v13, v4, v4}, Landroid/widget/RelativeLayout;->measure(II)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 206
    invoke-virtual {v4}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 209
    :goto_2
    invoke-virtual {v13}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v0

    add-int v4, v17, v0

    .line 213
    iget v10, v1, Ling/galgaev/quran/common/WordByWord;->disWidth:I

    if-lt v4, v10, :cond_2

    move-object/from16 v10, v16

    .line 214
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 216
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/common/WordByWord;->createRow()Landroid/widget/LinearLayout;

    move-result-object v4

    move/from16 v17, v0

    goto :goto_3

    :cond_2
    move-object/from16 v10, v16

    move/from16 v17, v4

    move-object v4, v10

    .line 220
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/RelativeLayout;->setTag(Ljava/lang/Object;)V

    .line 221
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v10, 0x1

    add-int/lit8 v0, v14, 0x1

    move-object/from16 v16, v4

    move/from16 v4, p3

    goto/16 :goto_0

    :cond_3
    move-object/from16 v10, v16

    .line 223
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_c

    :cond_4
    const/4 v4, 0x0

    .line 233
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v4, 0x0

    .line 236
    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v10

    const/16 v12, 0x8

    if-ge v4, v10, :cond_7

    .line 238
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_5

    .line 240
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_5
    const/4 v13, 0x1

    .line 243
    :goto_5
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v14

    if-ge v13, v14, :cond_6

    .line 244
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/RelativeLayout;

    .line 246
    invoke-virtual {v14, v12}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_5

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_7
    move-object v4, v0

    const/4 v0, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_6
    if-ge v0, v7, :cond_11

    .line 255
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v17

    move-object/from16 v12, v17

    check-cast v12, Landroid/widget/RelativeLayout;

    const/16 v17, 0x1

    add-int/lit8 v10, v10, 0x1

    .line 258
    aget-object v17, v5, v0

    move/from16 v18, v7

    .line 259
    iget-object v7, v1, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    move/from16 v19, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v8

    move/from16 v8, p3

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_8

    .line 264
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    move/from16 v21, v2

    const/4 v2, 0x1

    if-ne v10, v2, :cond_9

    invoke-virtual {v7, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    const/4 v2, -0x1

    if-eq v10, v2, :cond_a

    .line 265
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v10, v0, -0x1

    aget-object v10, v5, v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v5, v0

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    .line 266
    iget-object v7, v1, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 267
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sub-int/2addr v13, v14

    const/16 v10, 0x8

    .line 272
    invoke-virtual {v15, v10}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_7

    :cond_8
    move/from16 v21, v2

    :cond_9
    const/4 v2, -0x1

    :cond_a
    :goto_7
    move-object v10, v7

    move-object/from16 v7, v17

    if-nez v12, :cond_b

    .line 276
    iget-object v12, v1, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    const v14, 0x7f0c00b2

    const/4 v15, 0x0

    invoke-virtual {v12, v14, v15}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/RelativeLayout;

    .line 278
    invoke-direct {v1, v12}, Ling/galgaev/quran/common/WordByWord;->setTextViewParams(Landroid/widget/RelativeLayout;)V

    .line 280
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_8

    :cond_b
    const/4 v14, 0x0

    .line 283
    invoke-virtual {v12, v14}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 285
    invoke-direct {v1, v12}, Ling/galgaev/quran/common/WordByWord;->findTextView(Landroid/widget/RelativeLayout;)V

    .line 292
    :goto_8
    iget-boolean v14, v1, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    if-eqz v14, :cond_c

    .line 293
    iget-object v14, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    new-instance v15, Ling/galgaev/quran/common/WordByWord$2;

    invoke-direct {v15, v1, v3, v0}, Ling/galgaev/quran/common/WordByWord$2;-><init>(Ling/galgaev/quran/common/WordByWord;II)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    :cond_c
    iget-object v14, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    iget-object v14, v1, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, 0x0

    .line 309
    invoke-virtual {v12, v14, v14}, Landroid/widget/RelativeLayout;->measure(II)V

    .line 310
    invoke-virtual {v12}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v14

    add-int/2addr v13, v14

    .line 312
    invoke-virtual {v12}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v14

    .line 316
    iget v15, v1, Ling/galgaev/quran/common/WordByWord;->disWidth:I

    if-lt v13, v15, :cond_10

    const/16 v15, 0x8

    .line 318
    invoke-virtual {v12, v15}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    add-int/lit8 v4, v16, 0x1

    move-object/from16 v12, p1

    move/from16 v17, v21

    .line 326
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout;

    if-nez v13, :cond_d

    .line 332
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/common/WordByWord;->createRow()Landroid/widget/LinearLayout;

    move-result-object v13

    .line 333
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v14, 0x0

    goto :goto_9

    :cond_d
    const/4 v14, 0x0

    .line 335
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 338
    :goto_9
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    move-object/from16 v2, v16

    check-cast v2, Landroid/widget/RelativeLayout;

    if-nez v2, :cond_e

    .line 343
    iget-object v2, v1, Ling/galgaev/quran/common/WordByWord;->mInflater:Landroid/view/LayoutInflater;

    const/4 v14, 0x0

    const v15, 0x7f0c00b2

    invoke-virtual {v2, v15, v14}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout;

    .line 345
    invoke-direct {v1, v2}, Ling/galgaev/quran/common/WordByWord;->setTextViewParams(Landroid/widget/RelativeLayout;)V

    .line 347
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_a

    :cond_e
    const v15, 0x7f0c00b2

    .line 349
    invoke-virtual {v2, v14}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 350
    invoke-direct {v1, v2}, Ling/galgaev/quran/common/WordByWord;->findTextView(Landroid/widget/RelativeLayout;)V

    .line 355
    :goto_a
    iget-boolean v14, v1, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    if-eqz v14, :cond_f

    .line 356
    iget-object v14, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    new-instance v15, Ling/galgaev/quran/common/WordByWord$3;

    invoke-direct {v15, v1, v3, v0}, Ling/galgaev/quran/common/WordByWord$3;-><init>(Ling/galgaev/quran/common/WordByWord;II)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 363
    :cond_f
    iget-object v14, v1, Ling/galgaev/quran/common/WordByWord;->ar:Landroid/widget/TextView;

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    iget-object v7, v1, Ling/galgaev/quran/common/WordByWord;->ru:Landroid/widget/TextView;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x0

    .line 371
    invoke-virtual {v2, v7, v7}, Landroid/widget/RelativeLayout;->measure(II)V

    .line 372
    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getMeasuredWidth()I

    move-result v10

    add-int v15, v7, v10

    move/from16 v16, v4

    move-object v4, v13

    move v13, v15

    const/4 v10, 0x1

    const/4 v14, 0x0

    move-object v15, v2

    goto :goto_b

    :cond_10
    move v2, v14

    move/from16 v17, v21

    const/4 v7, 0x0

    move-object v15, v12

    move/from16 v10, v19

    .line 377
    :goto_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v12, v20

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/RelativeLayout;->setTag(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    move-object v8, v12

    move/from16 v0, v17

    move/from16 v7, v18

    const/16 v12, 0x8

    goto/16 :goto_6

    :cond_11
    :goto_c
    return-void
.end method

.method public zagruz()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "WordByWord zagruz"

    .line 810
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 811
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "PNGVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->pngVisibility:Ljava/lang/Boolean;

    .line 812
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "ArabVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ArabVisibility:Ljava/lang/Boolean;

    .line 813
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "PerevodVisibilityChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->PerevodVisibility:Ljava/lang/Boolean;

    .line 815
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ArabReshapeChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWord;->isQFormat:Z

    .line 818
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWord;->podkrashivat_chitaemoe:Z

    .line 819
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "nightRead"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWord;->nightRead:Z

    .line 821
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v3, "Choose_Quran_text"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->verMushaf:Ljava/lang/String;

    .line 823
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 825
    iput v2, p0, Ling/galgaev/quran/common/WordByWord;->verWordsMushaf:I

    .line 829
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 830
    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->verWordsMushaf:I

    goto :goto_2

    .line 831
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x3

    .line 832
    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->verWordsMushaf:I

    .line 837
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 839
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->verMushaf:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS_ING:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "doshang"

    const-string v1, "angler"

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "doshgaski"

    const-string v1, "g1askhe"

    .line 844
    :goto_1
    iget-object v3, p0, Ling/galgaev/quran/common/WordByWord;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    iget v4, p0, Ling/galgaev/quran/common/WordByWord;->suraNum:I

    invoke-virtual {v3, v4, v0, v1}, Ling/galgaev/quran/database/DB_Local_Timings;->getDoshSuraArray(ILjava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->allWords:Ljava/util/Map;

    :cond_3
    :goto_2
    const-string v0, "SuraTransliteration"

    .line 849
    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->trans:Ljava/lang/String;

    .line 851
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0x1a

    const-string v3, "sizeFont_arab"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->rzmArabic:I

    .line 852
    iget v0, p0, Ling/galgaev/quran/common/WordByWord;->rzmArabic:I

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/WordByWord;->convertSpToPixels(F)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->rzmTahrirArabic:I

    .line 853
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xf

    const-string v3, "sizeFont_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->rzmPerevod:I

    .line 855
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v3, "colorFont_arab"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->colorArabic:I

    .line 856
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "colorFont_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->colorPerevod:I

    .line 858
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v3, "sizeInterval_arab"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v0, v3

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->intervalArabic:F

    .line 859
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "sizeInterval_Perevod"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    iput v0, p0, Ling/galgaev/quran/common/WordByWord;->intervalPerevod:F

    .line 862
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v4, "ChooseFont_Arab"

    invoke-static {v0, v1, v4, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->shriftArabic:Landroid/graphics/Typeface;

    .line 863
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    const-string v4, "ChooseFont_Perevod"

    invoke-static {v0, v1, v4, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/WordByWord;->shriftPerevod:Landroid/graphics/Typeface;

    .line 865
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Razdelyat_slova_probelami"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWord;->isAddTab:Z

    .line 866
    iget-object v0, p0, Ling/galgaev/quran/common/WordByWord;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Clickable_Word"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/WordByWord;->isClickWord:Z

    .line 869
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WordByWord Font "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/common/WordByWord;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
