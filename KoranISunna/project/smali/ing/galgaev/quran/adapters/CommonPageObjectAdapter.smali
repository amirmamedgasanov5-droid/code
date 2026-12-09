.class public Ling/galgaev/quran/adapters/CommonPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "CommonPageObjectAdapter.java"


# static fields
.field private static final ABZAC:Ljava/lang/String; = "&nbsp;&nbsp;&nbsp;"

.field public static final DEF_BACKGROUND:Ljava/lang/String; = "back_24"

.field public static final TAG_NAME_START:Ljava/lang/String; = "nPager"


# instance fields
.field private ArabVisibility:Ljava/lang/Boolean;

.field private PerevodVisibility:Ljava/lang/Boolean;

.field private TranscriptVisibility:Ljava/lang/Boolean;

.field private chapter:Landroid/widget/TextView;

.field clickAudiolistner:Landroid/view/View$OnClickListener;

.field private colorArabic:I

.field private colorPerevod:I

.field private colorTranscript:I

.field private ctx:Landroid/content/Context;

.field divider:Landroid/view/View;

.field private idFontTL:I

.field private id_background:I

.field private imenaMassivovResNames:[Ljava/lang/String;

.field private intervalArabic:F

.field private intervalPerevod:F

.field private intervalTranscript:F

.field private isAlifLong:Z

.field isNowAded_Perevod:Z

.field lastFingers_Y:F

.field private lastPagePos:I

.field private lastSuraPos:I

.field private llMain:Landroid/widget/LinearLayout;

.field private mCurView:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private nextAyaPos:I

.field nowPos:I

.field res:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmArabicQuran:I

.field private rzmPerevod:I

.field private rzmTranscript:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTranscript:Landroid/graphics/Typeface;

.field private txtOtstup:I


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const/4 v0, -0x1

    .line 52
    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->nextAyaPos:I

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->isAlifLong:Z

    .line 427
    new-instance v0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$3;-><init>(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    .line 63
    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 64
    iput-object p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->imenaMassivovResNames:[Ljava/lang/String;

    const-string p2, "myLogs"

    const-string v0, "Krepost \u0421\u043e\u0437\u0434\u0430\u043d KrepostObjectAdapter"

    .line 66
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "pref_Common"

    const/4 v0, 0x0

    .line 68
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->zagruz()V

    .line 72
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0900be

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 37
    iget-object p0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method private divider()V
    .locals 3

    .line 440
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider:Landroid/view/View;

    .line 441
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider:Landroid/view/View;

    const v1, 0x3f333333    # 0.7f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 442
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dividerComment()V
    .locals 4

    .line 473
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 474
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    const/16 v3, 0x46

    .line 475
    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 476
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, -0x5f000000

    .line 477
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 478
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dividerTransperent()V
    .locals 4

    .line 462
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 463
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 464
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 465
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x1a000000

    .line 466
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 467
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dobavit(I)V
    .locals 9

    .line 147
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->imenaMassivovResNames:[Ljava/lang/String;

    aget-object v1, v1, p1

    const-string v2, "array"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 149
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 156
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_6

    .line 164
    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, ","

    const/4 v6, 0x7

    if-gt v4, v6, :cond_0

    .line 167
    aget-object v7, v0, v3

    invoke-virtual {v7, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_0

    .line 168
    aget-object v4, v0, v3

    invoke-direct {p0, v4, p1}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->dobavitKoran(Ljava/lang/String;I)V

    .line 169
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->isNowAded_Perevod:Z

    goto :goto_4

    :cond_0
    const/4 v7, 0x1

    if-le v4, v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    .line 172
    :goto_1
    aget-object v8, v0, v3

    invoke-virtual {v8, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v8, -0x1

    if-ne v5, v8, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    or-int/2addr v5, v6

    if-eqz v5, :cond_5

    if-eqz v4, :cond_5

    if-eqz v3, :cond_3

    const/4 v4, 0x1

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    .line 178
    :goto_3
    iget-boolean v5, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->isNowAded_Perevod:Z

    xor-int/2addr v5, v7

    and-int/2addr v4, v5

    if-eqz v4, :cond_4

    .line 179
    invoke-direct {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider()V

    .line 182
    :cond_4
    aget-object v4, v0, v3

    invoke-direct {p0, v4}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->dobavitOpisanieRU(Ljava/lang/String;)V

    .line 183
    iput-boolean v7, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->isNowAded_Perevod:Z

    add-int/lit8 v4, v3, 0x1

    if-eq v1, v4, :cond_5

    .line 187
    invoke-direct {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider()V

    :cond_5
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method private dobavitArabicDua(Ljava/lang/String;II)V
    .locals 5

    .line 375
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0032

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 376
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f090381

    .line 378
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 380
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorArabic:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 381
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 382
    iget-object v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 383
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalArabic:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 385
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 387
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 391
    invoke-direct {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider()V

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x0

    const/4 v1, 0x1

    add-int/2addr p2, v1

    aput p2, p1, v0

    aput p3, p1, v1

    .line 395
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 399
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private dobavitKoran(Ljava/lang/String;I)V
    .locals 8

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0035

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 195
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 197
    iget-object v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, p1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    const p1, 0x7f0903c3

    .line 200
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v2, 0x7f09033c

    .line 201
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 210
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "lastSuraPos -  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastSuraPos:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " res.getSuraPos -  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v4}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "myLogs"

    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastSuraPos:I

    iget-object v4, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v4}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    iget v4, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->nextAyaPos:I

    iget-object v7, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v7}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v7

    if-eq v4, v7, :cond_1

    const/4 v5, 0x1

    :cond_1
    or-int/2addr v3, v5

    const/16 v4, 0x8

    if-eqz v3, :cond_3

    .line 215
    iget-object v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->divider:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 217
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 219
    :cond_2
    iget-object v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    sub-int/2addr v2, v6

    iget-object v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 220
    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v3

    .line 219
    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->formiruemZagolovok(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 225
    :cond_3
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastPagePos:I

    if-ne v3, p2, :cond_4

    .line 226
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 227
    invoke-direct {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->dividerTransperent()V

    .line 228
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 233
    :cond_4
    iget-object v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    sub-int/2addr v2, v6

    iget-object v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 234
    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v3

    .line 233
    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->formiruemZagolovok(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    :goto_1
    iput p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastPagePos:I

    .line 241
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastSuraPos:I

    .line 242
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->nextAyaPos:I

    const p1, 0x7f090338

    .line 244
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    .line 245
    iget p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorArabic:I

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 246
    iget p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 248
    iget p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->idFontTL:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 250
    iget p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalArabic:F

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 251
    iget-object p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    iget-boolean v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->isAlifLong:Z

    invoke-virtual {p2, v2}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    const p1, 0x7f09035f

    .line 255
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 256
    iget p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorPerevod:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 257
    iget p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 258
    iget-object p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 p2, 0x0

    .line 259
    iget v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {p1, p2, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 261
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\r"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 266
    new-instance p1, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$1;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private dobavitOpisanieRU(Ljava/lang/String;)V
    .locals 5

    .line 352
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0033

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 353
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f090382

    .line 355
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 357
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 358
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 359
    iget-object v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 360
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalPerevod:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 362
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "&nbsp;&nbsp;&nbsp;"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 364
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private dobavitTranscriptDua(Ljava/lang/String;II)V
    .locals 5

    .line 406
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0034

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 407
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f090383

    .line 409
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 411
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorTranscript:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 412
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmTranscript:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 413
    iget-object v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 414
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalTranscript:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 416
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "&nbsp;&nbsp;&nbsp;"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 418
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x1

    add-int/2addr p2, v0

    const/4 v1, 0x0

    aput p2, p1, v1

    aput p3, p1, v0

    .line 420
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 422
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private formiruemZagolovok(II)Ljava/lang/String;
    .locals 5

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, p1

    .line 306
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    const-string v1, "</b>"

    const-string v2, " - "

    const-string v3, "<b>"

    if-lez p2, :cond_0

    .line 312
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

    .line 315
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

.method private setLinLayMargins(I)V
    .locals 2

    .line 105
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 106
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 107
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private string_SurAya_ToInt(Ljava/lang/String;)[I
    .locals 5

    const-string v0, ","

    .line 484
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    .line 488
    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v2, v3

    add-int/2addr v0, v1

    .line 491
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    .line 490
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aput p1, v2, v1

    return-object v2
.end method

.method private zagaolovok(I)V
    .locals 2

    .line 323
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->chapter:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 328
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 330
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->chapter:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 332
    iget-object p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->chapter:Landroid/widget/TextView;

    new-instance v0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter$2;-><init>(Ling/galgaev/quran/adapters/CommonPageObjectAdapter;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public changeVISIBILITY()V
    .locals 0

    .line 499
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->zagruz()V

    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 101
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroidx/core/widget/NestedScrollView;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public fontSizeTwoFingers(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    mul-float p1, p1, v0

    .line 559
    :cond_0
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    .line 560
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 561
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 562
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 564
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    .line 565
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    .line 568
    :cond_1
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    .line 569
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 570
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 571
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 573
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    .line 574
    iget v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    .line 578
    :cond_2
    iput p1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->lastFingers_Y:F

    .line 580
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->setTextSizeInVisble3Pages()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 78
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->imenaMassivovResNames:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 90
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 3

    .line 113
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 114
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0038

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nPager"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f090002

    .line 118
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    .line 120
    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->txtOtstup:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->setLinLayMargins(I)V

    const v1, 0x7f09000e

    .line 126
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 128
    iget v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->id_background:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 130
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->dobavit(I)V

    .line 133
    iget-object p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->id_background:I

    invoke-virtual {p2, v1}, Landroidx/viewpager/widget/ViewPager;->setBackgroundResource(I)V

    .line 134
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 96
    check-cast p2, Landroidx/core/widget/NestedScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public notifyDataSetChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Krepost notifyDataSetChanged"

    .line 84
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public resizeTVs(Landroid/view/ViewGroup;)V
    .locals 6

    .line 599
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    .line 603
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 604
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 606
    check-cast v2, Landroid/widget/TextView;

    .line 609
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f090338

    const/16 v5, 0xf

    if-eq v3, v4, :cond_1

    const v4, 0x7f09035f

    if-eq v3, v4, :cond_0

    packed-switch v3, :pswitch_data_0

    const/16 v3, 0xf

    goto :goto_1

    .line 622
    :pswitch_0
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmTranscript:I

    goto :goto_1

    .line 618
    :cond_0
    :pswitch_1
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    goto :goto_1

    .line 613
    :cond_1
    :pswitch_2
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    :goto_1
    if-eq v3, v5, :cond_4

    int-to-float v3, v3

    .line 626
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 628
    :cond_2
    instance-of v3, v2, Lcom/mta/tehreer/widget/TLabel;

    if-eqz v3, :cond_3

    .line 629
    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    .line 630
    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    goto :goto_2

    .line 631
    :cond_3
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 632
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090380
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 547
    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mCurView:Landroid/view/View;

    .line 548
    iput p2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->nowPos:I

    return-void
.end method

.method public setTextSizeInVisble3Pages()V
    .locals 4

    .line 585
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mCurView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 587
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nPager"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->nowPos:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 589
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 591
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 593
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_1
    return-void
.end method

.method zagruz()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "Krepost zagruz"

    .line 503
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_24"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 506
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->id_background:I

    .line 508
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "indent_text_group"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->txtOtstup:I

    .line 510
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "TransVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    .line 511
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    .line 512
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "PerevodVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    .line 515
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_arab"

    const/16 v2, 0x15

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    .line 516
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmArabicQuran:I

    .line 519
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0x11

    const-string v2, "sizeFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmPerevod:I

    .line 520
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "sizeFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->rzmTranscript:I

    .line 522
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorArabic:I

    .line 523
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorPerevod:I

    .line 524
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->colorTranscript:I

    .line 526
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalArabic:F

    .line 527
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalPerevod:F

    .line 528
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Tafsir"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->intervalTranscript:F

    .line 531
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v3, "ChooseFont_Arab"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 534
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 535
    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->isLongAlifFont(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->isAlifLong:Z

    .line 536
    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->idFontTL:I

    .line 538
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "ChooseFont_Perevod"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    .line 539
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ChooseFont_Tafsir"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    return-void
.end method
