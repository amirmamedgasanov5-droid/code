.class public Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "QTxtPageObjectAdapter.java"


# static fields
.field private static final ABZAC:Ljava/lang/String; = "&nbsp;&nbsp;&nbsp;"

.field private static final LOG_SCROLL:Ljava/lang/String; = "scroll"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final PAGE_TAG:Ljava/lang/String; = "framePage"

.field static final TL_TAG:Ljava/lang/String; = "TL_Sura_"

.field static final dig:[C

.field static final digAR:[C


# instance fields
.field private final DEF_BACKGROUND:Ljava/lang/String;

.field audioPlayer:Ling/galgaev/quran/common/PlayQuran_ListMiX;

.field private colorArabic:I

.field private colorPerevod:I

.field private colorTranscript:I

.field private ctx:Landroid/content/Context;

.field divider:Landroid/view/View;

.field private firstAyaTitle:I

.field private firstSuraTitle:I

.field private fonVerAR:Ljava/lang/String;

.field private idBackground:I

.field private idFontTL:I

.field private imenaMassivovResNames:[Ljava/lang/String;

.field private intervalArabic:F

.field private intervalPerevod:F

.field private intervalTranscript:F

.field private isAlifLong:Z

.field private isListMode:Z

.field private isQuranDirection:Z

.field lastFingers_Y:F

.field private lastPagePlay:I

.field private lastPagePos:I

.field private lastPageSursAyasNumbersArray:[Ljava/lang/String;

.field private lastSuraPlay:I

.field private lastSuraPos:I

.field private llMain:Landroid/widget/LinearLayout;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mRootScroll:Landroidx/core/widget/NestedScrollView;

.field mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private nextAyaPos:I

.field private nowPos:I

.field private final prishol_Ot:Ljava/lang/String;

.field res:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmPerevod:I

.field private rzmTranscript:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTranscript:Landroid/graphics/Typeface;

.field ssilkaTochTL:Landroid/view/View$OnTouchListener;

.field private tl_coloring_play:Lcom/mta/tehreer/widget/TLabel;

.field private tl_last_played:Lcom/mta/tehreer/widget/TLabel;

.field private txtOtstup:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0xa

    new-array v1, v0, [C

    .line 321
    fill-array-data v1, :array_0

    sput-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    new-array v0, v0, [C

    .line 322
    fill-array-data v0, :array_1

    sput-object v0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    return-void

    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
    .end array-data

    :array_1
    .array-data 2
        0x660s
        0x661s
        0x662s
        0x663s
        0x664s
        0x665s
        0x666s
        0x667s
        0x668s
        0x669s
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/common/PlayQuran_ListMiX;Ljava/lang/String;)V
    .locals 1

    .line 77
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const/4 v0, -0x1

    .line 62
    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nextAyaPos:I

    const-string v0, "back_25"

    .line 64
    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->DEF_BACKGROUND:Ljava/lang/String;

    .line 440
    new-instance v0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->audioPlayer:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    .line 80
    iput-object p3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->prishol_Ot:Ljava/lang/String;

    const-string p2, "myLogs"

    const-string v0, "\u0421\u043e\u0437\u0434\u0430\u043d QTxtPageObjectAdapter"

    .line 81
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f033f1c

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->imenaMassivovResNames:[Ljava/lang/String;

    const/4 p2, 0x0

    const-string v0, "pref_txtpageQuran"

    .line 85
    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 86
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 87
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->zagruz()V

    const-string p1, "pref_QuranPapper"

    .line 90
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 91
    iput-boolean p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isListMode:Z

    goto :goto_0

    :cond_0
    const-string p1, "ing.galgaev.quran_preferences"

    .line 92
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 93
    iput-boolean p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isListMode:Z

    .line 94
    :cond_1
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0900be

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 44
    iget-object p0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;Landroid/app/Activity;[ILjava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->showPopup(Landroid/app/Activity;[ILjava/lang/String;)V

    return-void
.end method

.method private addNewView(ILjava/lang/StringBuilder;)V
    .locals 4

    .line 416
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00cf

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0903c3

    .line 418
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 419
    iget v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->firstSuraTitle:I

    add-int/lit8 v2, v2, -0x1

    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->firstAyaTitle:I

    add-int/lit8 v3, v3, -0x1

    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->createTitle(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09035d

    .line 421
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/widget/TLabel;

    .line 423
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TL_Sura_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mta/tehreer/widget/TLabel;->setTag(Ljava/lang/Object;)V

    .line 424
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    invoke-virtual {v1, v2}, Lcom/mta/tehreer/widget/TLabel;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 426
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set Tag : TL_Sura_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "myLogs"

    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    iget p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->colorArabic:I

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 429
    iget p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 431
    iget p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->idFontTL:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 432
    iget p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->intervalArabic:F

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 433
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 435
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 436
    iget-object p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addQuran(I)V
    .locals 3

    .line 158
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->getCorrectPageNum(I)I

    move-result p1

    .line 159
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->getOnePageSuraAyaNums(I)[Ljava/lang/String;

    move-result-object v0

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "position "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    iget-boolean v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isListMode:Z

    if-eqz v1, :cond_0

    .line 166
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->modeList([Ljava/lang/String;I)V

    goto :goto_0

    .line 168
    :cond_0
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->modeCell([Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method private add_AyaWithTags(Ljava/lang/StringBuilder;III)V
    .locals 1

    const-string v0, "<a href=\""

    .line 308
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\">"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne p3, p4, :cond_0

    const-string p2, "<font color=\'#00008B\'>"

    .line 311
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->add_Aya_and_Number(Ljava/lang/StringBuilder;)V

    const-string p2, "</font>"

    .line 313
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 316
    :cond_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->add_Aya_and_Number(Ljava/lang/StringBuilder;)V

    :goto_0
    const-string p2, "</a>"

    .line 318
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method private add_Aya_and_Number(Ljava/lang/StringBuilder;)V
    .locals 5

    .line 345
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    iget-boolean v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isAlifLong:Z

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, " "

    if-eqz v0, :cond_0

    .line 349
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->convertNumbersToArabic(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 351
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_2:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_5:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    sget-object v4, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_10:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    if-eqz v0, :cond_1

    .line 352
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->convertNumbersToArabic(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const-string v0, "\u06dd "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 353
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_11:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    const-string v1, "\ufd3e "

    const-string v2, " \ufd3f"

    if-eqz v0, :cond_2

    .line 354
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->convertNumbersToArabic(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 356
    :cond_2
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    return-void
.end method

.method private addСellQuranPage([Ljava/lang/String;I)V
    .locals 4

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 382
    aget-object v1, p1, p2

    .line 383
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, v1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    .line 384
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->firstAyaTitle:I

    .line 385
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->firstSuraTitle:I

    .line 387
    :goto_0
    array-length v1, p1

    if-ge p2, v1, :cond_1

    .line 389
    aget-object v1, p1, p2

    .line 390
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, v1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    .line 393
    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPos:I

    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 395
    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPos:I

    invoke-direct {p0, v1, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->addNewView(ILjava/lang/StringBuilder;)V

    .line 399
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPos:I

    .line 402
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->addСellQuranPage([Ljava/lang/String;I)V

    return-void

    .line 406
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v1

    const/4 v2, -0x1

    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v3

    invoke-direct {p0, v0, v1, v2, v3}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->add_AyaWithTags(Ljava/lang/StringBuilder;III)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const-string p1, "myLogs"

    const-string p2, "\u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0441\u0443\u0440\u0430 \u0438\u043b\u0438 \u0435\u0434\u0435\u043d\u0438\u0441\u0442\u0432\u0435\u043d\u043d\u0430\u044f"

    .line 410
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result p1

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->addNewView(ILjava/lang/StringBuilder;)V

    return-void
.end method

.method private createTitle(II)Ljava/lang/String;
    .locals 5

    .line 652
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p1

    .line 653
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    const-string v1, "</b>"

    const-string v2, " - "

    const-string v3, "<b>"

    if-lez p2, :cond_0

    .line 659
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " : "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 662
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private dividerTransperent()V
    .locals 4

    .line 735
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 736
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 737
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 738
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x1a000000

    .line 739
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 740
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private findAndColorAya([Ljava/lang/String;II)Landroid/text/Spanned;
    .locals 4

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    .line 291
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 293
    aget-object v2, p1, v1

    .line 294
    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3, v2}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    .line 297
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    if-ne v2, p2, :cond_0

    .line 298
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v3

    invoke-direct {p0, v0, v2, p3, v3}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->add_AyaWithTags(Ljava/lang/StringBuilder;III)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 300
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    return-object p1
.end method

.method private getCorrectPageNum(I)I
    .locals 1

    .line 172
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isQuranDirection:Z

    if-eqz v0, :cond_0

    add-int/lit16 p1, p1, -0x25b

    mul-int/lit8 p1, p1, -0x1

    :cond_0
    return p1
.end method

.method private getOnePageSuraAyaNums(I)[Ljava/lang/String;
    .locals 3

    .line 199
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->imenaMassivovResNames:[Ljava/lang/String;

    aget-object p1, v1, p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 200
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private modeCell([Ljava/lang/String;I)V
    .locals 2

    const/4 p2, 0x1

    .line 190
    aget-object v0, p1, p2

    .line 191
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPos:I

    .line 194
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->addСellQuranPage([Ljava/lang/String;I)V

    return-void
.end method

.method private modeList([Ljava/lang/String;I)V
    .locals 10

    const/4 v0, 0x1

    const/4 v1, 0x1

    .line 568
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_5

    .line 570
    aget-object v2, p1, v1

    .line 572
    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0c0035

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 573
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 575
    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5, v2}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    const v2, 0x7f0903c3

    .line 577
    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v5, 0x7f09033c

    .line 578
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 581
    iget v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPos:I

    iget-object v7, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v7}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v7

    const/4 v8, 0x0

    if-eq v6, v7, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_1
    iget v7, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nextAyaPos:I

    iget-object v9, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v9}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v9

    if-eq v7, v9, :cond_1

    const/4 v8, 0x1

    :cond_1
    or-int/2addr v6, v8

    const/16 v7, 0x8

    if-eqz v6, :cond_3

    .line 583
    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->divider:Landroid/view/View;

    if-eqz v5, :cond_2

    .line 585
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    .line 587
    :cond_2
    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    sub-int/2addr v5, v0

    iget-object v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v6

    invoke-direct {p0, v5, v6}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->createTitle(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 592
    :cond_3
    iget v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastPagePos:I

    if-ne v6, p2, :cond_4

    .line 593
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 594
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dividerTransperent()V

    .line 595
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 599
    :cond_4
    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    sub-int/2addr v5, v0

    iget-object v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v6

    invoke-direct {p0, v5, v6}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->createTitle(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 604
    :goto_2
    iput p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastPagePos:I

    .line 605
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPos:I

    .line 606
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nextAyaPos:I

    const v2, 0x7f090338

    .line 608
    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    .line 610
    iget v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->colorArabic:I

    invoke-virtual {v2, v5}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 611
    iget v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 613
    iget v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->idFontTL:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 614
    iget v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->intervalArabic:F

    invoke-virtual {v2, v5}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 615
    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    iget-boolean v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isAlifLong:Z

    invoke-virtual {v5, v6}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    const v2, 0x7f09035f

    .line 617
    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 618
    iget v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 619
    iget v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    int-to-float v5, v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 620
    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v5, 0x0

    .line 621
    iget v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {v2, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 623
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\r"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 625
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 628
    new-instance v2, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$2;

    invoke-direct {v2, p0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter$2;-><init>(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 646
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method private setLinLayMargins(I)V
    .locals 2

    .line 179
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 180
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 181
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setTLsize(I)V
    .locals 2

    .line 814
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    .line 815
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    add-int/2addr v0, p1

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    .line 816
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    invoke-static {p1, v0}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    return-void
.end method

.method private showPopup(Landroid/app/Activity;[ILjava/lang/String;)V
    .locals 4

    const v0, 0x7f0901af

    .line 674
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const-string v1, "layout_inflater"

    .line 675
    invoke-virtual {p1, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/LayoutInflater;

    const v2, 0x7f0c00b1

    .line 676
    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 679
    new-instance v1, Landroid/widget/PopupWindow;

    invoke-direct {v1, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 680
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    const/4 p1, 0x1

    .line 683
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    const/4 v2, 0x0

    .line 690
    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    .line 693
    aget v3, p2, v2

    add-int/lit8 v3, v3, 0x1e

    aget p1, p2, p1

    add-int/lit8 p1, p1, 0x1e

    invoke-virtual {v1, v0, v2, v3, p1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 695
    new-instance p1, Ling/galgaev/quran/adapters/-$$Lambda$QTxtPageObjectAdapter$VugLDuxl9hRlWxiro95pBh1jhxg;

    invoke-direct {p1, p0, p3, v1}, Ling/galgaev/quran/adapters/-$$Lambda$QTxtPageObjectAdapter$VugLDuxl9hRlWxiro95pBh1jhxg;-><init>(Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;Ljava/lang/String;Landroid/widget/PopupWindow;)V

    const p2, 0x7f09017a

    .line 712
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    .line 713
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090181

    .line 715
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    .line 716
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public ChangeBackViewPagerLogic(I)V
    .locals 3

    .line 213
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 215
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "framePage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const v0, 0x7f090338

    .line 217
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    :cond_0
    return-void
.end method

.method public changeVISIBILITY()V
    .locals 0

    .line 745
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->zagruz()V

    return-void
.end method

.method public convertNumbersToArabic(Z)Ljava/lang/StringBuilder;
    .locals 4

    .line 325
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 326
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x1

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 327
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x2

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 328
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x3

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 329
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x4

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 330
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x5

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 331
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x6

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 332
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x7

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 333
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/16 v2, 0x8

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 334
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/16 v2, 0x9

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 335
    sget-object v1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->dig:[C

    const/4 v2, 0x0

    aget-char v1, v1, v2

    sget-object v3, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->digAR:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 337
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object p1

    return-object p1

    .line 339
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 122
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroidx/core/widget/NestedScrollView;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public findTL_ViewInOnePage(Landroid/view/ViewGroup;Ljava/lang/String;)V
    .locals 4

    .line 224
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 228
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 230
    instance-of v3, v2, Lcom/mta/tehreer/widget/TLabel;

    if-eqz v3, :cond_0

    .line 231
    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    .line 233
    invoke-virtual {v2}, Lcom/mta/tehreer/widget/TLabel;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 235
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 236
    iput-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->tl_coloring_play:Lcom/mta/tehreer/widget/TLabel;

    goto :goto_1

    .line 237
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 238
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2, p2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->findTL_ViewInOnePage(Landroid/view/ViewGroup;Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public findTextAndScrollTo(Landroid/view/ViewGroup;Ljava/lang/String;)V
    .locals 10

    .line 501
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 505
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 507
    instance-of v4, v3, Lcom/mta/tehreer/widget/TLabel;

    if-eqz v4, :cond_0

    .line 508
    move-object v4, v3

    check-cast v4, Lcom/mta/tehreer/widget/TLabel;

    .line 510
    invoke-virtual {v4}, Lcom/mta/tehreer/widget/TLabel;->getSpanned()Landroid/text/Spanned;

    move-result-object v5

    .line 515
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_1

    .line 518
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    .line 524
    invoke-virtual {v4, v7}, Lcom/mta/tehreer/widget/TLabel;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 525
    iget-object v4, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mRootScroll:Landroidx/core/widget/NestedScrollView;

    iget v8, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v4, v1, v8}, Landroidx/core/widget/NestedScrollView;->scrollBy(II)V

    .line 527
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HEIGHT       :"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v8, "scroll"

    invoke-static {v8, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "top          :"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "bottom       :"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v7, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    int-to-float v5, v6

    int-to-float v4, v4

    div-float/2addr v5, v4

    const v4, 0x3dcccccd    # 0.1f

    sub-float/2addr v5, v4

    .line 539
    iget v4, v7, Landroid/graphics/Rect;->bottom:I

    iget v6, v7, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v6

    int-to-float v4, v4

    mul-float v4, v4, v5

    float-to-int v4, v4

    .line 545
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "view getY = "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/view/View;->getY()F

    move-result v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, "  v.getHeight() = "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ration = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, " scrollValue = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "rectf.height = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " rectf.top = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " rectf.bottom = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v7, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "------------------------------ "

    .line 548
    invoke-static {v8, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    iget-object v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mRootScroll:Landroidx/core/widget/NestedScrollView;

    invoke-virtual {v3, v1, v4}, Landroidx/core/widget/NestedScrollView;->smoothScrollBy(II)V

    goto :goto_1

    .line 556
    :cond_0
    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_1

    .line 557
    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {p0, v3, p2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->findTextAndScrollTo(Landroid/view/ViewGroup;Ljava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method public fontSizeTwoFingers(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    mul-float p1, p1, v0

    .line 795
    :cond_0
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    const/4 v0, -0x2

    .line 796
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->setTLsize(I)V

    .line 798
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    .line 799
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmTranscript:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmTranscript:I

    .line 801
    :cond_1
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    const/4 v0, 0x2

    .line 802
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->setTLsize(I)V

    .line 804
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    .line 805
    iget v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmTranscript:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmTranscript:I

    .line 808
    :cond_2
    iput p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastFingers_Y:F

    .line 810
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->setTextSizeInVisble3Pages()V

    return-void
.end method

.method public getCount()I
    .locals 1

    const/16 v0, 0x25c

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 111
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getPageFirstSuraAya(I)[I
    .locals 1

    .line 206
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->getCorrectPageNum(I)I

    move-result p1

    .line 207
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->getOnePageSuraAyaNums(I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    .line 208
    aget-object p1, p1, v0

    invoke-static {p1}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object p1

    return-object p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 4

    .line 135
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 136
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0038

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090002

    .line 138
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    .line 139
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "framePage"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 140
    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->txtOtstup:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->setLinLayMargins(I)V

    const v1, 0x7f09000e

    .line 142
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 144
    iget v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->idBackground:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 146
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->addQuran(I)V

    .line 149
    iget-object p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->idBackground:I

    invoke-virtual {p2, v1}, Landroidx/viewpager/widget/ViewPager;->setBackgroundResource(I)V

    .line 150
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 117
    check-cast p2, Landroidx/core/widget/NestedScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public synthetic lambda$showPopup$0$QTxtPageObjectAdapter(Ljava/lang/String;Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 3

    .line 696
    invoke-static {p1}, Ling/galgaev/quran/common/UtilsQPage;->string_SurAya_toArrInt(Ljava/lang/String;)[I

    move-result-object p1

    .line 697
    invoke-virtual {p3}, Landroid/view/View;->getId()I

    move-result p3

    const v0, 0x7f09017a

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p3, v0, :cond_1

    const v0, 0x7f090181

    if-eq p3, v0, :cond_0

    goto :goto_0

    .line 705
    :cond_0
    iget-object p3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    aget v0, p1, v1

    aget p1, p1, v2

    invoke-virtual {p0, p3, v0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->showOther(Landroid/content/Context;II)V

    goto :goto_0

    .line 700
    :cond_1
    iget-object p3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->audioPlayer:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    aget v0, p1, v1

    aget v1, p1, v2

    invoke-virtual {p3, v0, v1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->resumePlayerSD(II)V

    .line 701
    iget-object p3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->audioPlayer:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    aget p1, p1, v2

    invoke-virtual {p3, p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->playAyaNow(I)V

    .line 708
    :goto_0
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method public notifyDataSetChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "QTxtPageObjectAdapter notifyDataSetChanged"

    .line 105
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public playingNow(III)V
    .locals 5

    .line 252
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->getCorrectPageNum(I)I

    move-result v0

    .line 254
    sget-object v1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "posPlay "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " CorrectPos "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastPagePlay:I

    if-ne v1, v0, :cond_0

    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPlay:I

    if-eq v1, p2, :cond_1

    .line 260
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->tl_last_played:Lcom/mta/tehreer/widget/TLabel;

    if-eqz v1, :cond_1

    .line 261
    iget-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastPageSursAyasNumbersArray:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPlay:I

    const/4 v4, -0x1

    invoke-direct {p0, v2, v3, v4}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->findAndColorAya([Ljava/lang/String;II)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 265
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "framePage"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 267
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->getOnePageSuraAyaNums(I)[Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    .line 270
    iput-object v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->tl_coloring_play:Lcom/mta/tehreer/widget/TLabel;

    .line 271
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TL_Sura_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->findTL_ViewInOnePage(Landroid/view/ViewGroup;Ljava/lang/String;)V

    .line 274
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->tl_coloring_play:Lcom/mta/tehreer/widget/TLabel;

    if-eqz p1, :cond_2

    .line 275
    invoke-direct {p0, v1, p2, p3}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->findAndColorAya([Ljava/lang/String;II)Landroid/text/Spanned;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 276
    iget-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->tl_coloring_play:Lcom/mta/tehreer/widget/TLabel;

    iput-object p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->tl_last_played:Lcom/mta/tehreer/widget/TLabel;

    .line 280
    :cond_2
    iput-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastPageSursAyasNumbersArray:[Ljava/lang/String;

    .line 281
    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastPagePlay:I

    .line 282
    iput p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->lastSuraPlay:I

    return-void
.end method

.method public resizeTVs(Landroid/view/ViewGroup;)V
    .locals 6

    .line 839
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    .line 843
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 845
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 847
    check-cast v2, Landroid/widget/TextView;

    .line 850
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f09035f

    const/16 v5, 0xf

    if-eq v3, v4, :cond_1

    const v4, 0x7f090380

    if-eq v3, v4, :cond_0

    const/16 v3, 0xf

    goto :goto_1

    .line 861
    :cond_0
    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmTranscript:I

    goto :goto_1

    .line 857
    :cond_1
    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    :goto_1
    if-eq v3, v5, :cond_4

    int-to-float v3, v3

    .line 866
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 868
    :cond_2
    instance-of v3, v2, Lcom/mta/tehreer/widget/TLabel;

    if-eqz v3, :cond_3

    .line 869
    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    .line 870
    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    goto :goto_2

    .line 871
    :cond_3
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 872
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public scrollToAyaRow(II)V
    .locals 5

    .line 488
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    .line 489
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    iget-boolean v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isAlifLong:Z

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v0

    .line 491
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "framePage"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v4}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 493
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " linLay.hight = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "scroll"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->findTextAndScrollTo(Landroid/view/ViewGroup;Ljava/lang/String;)V

    return-void
.end method

.method public setMode(Z)V
    .locals 0

    .line 748
    iput-boolean p1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isListMode:Z

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 127
    check-cast p3, Landroidx/core/widget/NestedScrollView;

    iput-object p3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mRootScroll:Landroidx/core/widget/NestedScrollView;

    .line 128
    iput p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nowPos:I

    .line 129
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nowPos:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setTextSizeInVisble3Pages()V
    .locals 4

    .line 823
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "framePage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nowPos:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 825
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 827
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nowPos:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 829
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 831
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 833
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_2
    return-void
.end method

.method public showOther(Landroid/content/Context;II)V
    .locals 2

    .line 721
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 722
    const-class v1, Ling/galgaev/quran/activity/ShowOther;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 724
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    add-int/lit8 p3, p3, -0x1

    const-string p2, "nomerAya"

    .line 725
    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 726
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method zagruz()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "txtPage zagruz"

    .line 751
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Quran_direction"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isQuranDirection:Z

    .line 756
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_25"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 757
    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->idBackground:I

    .line 758
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "indent_text_group"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->txtOtstup:I

    .line 764
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_arab"

    const/16 v2, 0x21

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    .line 765
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0x11

    const-string v2, "sizeFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmPerevod:I

    .line 766
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "sizeFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmTranscript:I

    .line 768
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->colorArabic:I

    .line 769
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->colorPerevod:I

    .line 770
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->colorTranscript:I

    .line 772
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->intervalArabic:F

    .line 773
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->intervalPerevod:F

    .line 774
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Tafsir"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->intervalTranscript:F

    .line 776
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->rzmArabic:I

    .line 777
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    const-string v2, "ChooseFont_Arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    .line 778
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->isLongAlifFont(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->isAlifLong:Z

    .line 779
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fonVerAR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->idFontTL:I

    .line 782
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 783
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "ChooseFont_Perevod"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    .line 784
    iget-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ChooseFont_Tafsir"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    return-void
.end method
