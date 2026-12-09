.class public Ling/galgaev/quran/adapters/NamesPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "NamesPageObjectAdapter.java"


# static fields
.field public static final DEF_BACKGROUND:Ljava/lang/String; = "back_8"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"


# instance fields
.field private ArabVisibility:Ljava/lang/Boolean;

.field private PerevodVisibility:Ljava/lang/Boolean;

.field private TAG_NAME_START:Ljava/lang/String;

.field private TranscriptVisibility:Ljava/lang/Boolean;

.field private arabNames:[Ljava/lang/String;

.field private colorArabic:I

.field private colorPerevod:I

.field private ctx:Landroid/content/Context;

.field private idBackground:I

.field private idFontTL:I

.field imenaNaStr:Ljava/lang/String;

.field private intervalArabic:F

.field private intervalPerevod:F

.field private isAlifLong:Z

.field lastFingers_Y:F

.field private linLayContent:Landroid/widget/LinearLayout;

.field private linLay_shapka:Landroid/widget/LinearLayout;

.field private mCurView:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field private final mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private namesCount:[I

.field nowPos:I

.field res:Ling/galgaev/quran/common/KoranResInst;

.field private ruNames:[Ljava/lang/String;

.field private rzmArabic:I

.field private rzmArabicQuran:I

.field private rzmPerevod:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private tfAR:Landroid/graphics/Typeface;

.field private tfRU:Landroid/graphics/Typeface;

.field private tfTRANS:Landroid/graphics/Typeface;

.field private transcNames:[Ljava/lang/String;

.field private txtOtstup:I


# direct methods
.method public constructor <init>(Landroid/content/Context;[I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 56
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const-string v0, "nPager"

    .line 51
    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->TAG_NAME_START:Ljava/lang/String;

    .line 57
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->namesCount:[I

    .line 59
    iput-object p3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->arabNames:[Ljava/lang/String;

    .line 60
    iput-object p4, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ruNames:[Ljava/lang/String;

    .line 61
    iput-object p5, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->transcNames:[Ljava/lang/String;

    const-string p2, "pref_Names"

    const/4 p3, 0x0

    .line 63
    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 64
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->zagruz()V

    .line 67
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/Quran_3.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->tfAR:Landroid/graphics/Typeface;

    .line 68
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/RLight.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->tfRU:Landroid/graphics/Typeface;

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string p2, "fonts/RBold.ttf"

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->tfTRANS:Landroid/graphics/Typeface;

    .line 71
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0900be

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 35
    iget-object p0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method private dividerComment()V
    .locals 4

    .line 320
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 321
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x0

    const/16 v3, 0x55

    .line 322
    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 323
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v1, -0x731c3058

    .line 324
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 325
    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLay_shapka:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dobavitImena(I)V
    .locals 10

    .line 251
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names_dev_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    add-int/2addr p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 253
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 255
    :goto_0
    array-length v3, p1

    if-ge v1, v3, :cond_1

    if-lez v1, :cond_0

    .line 259
    invoke-direct {p0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->dividerComment()V

    .line 262
    :cond_0
    iget-object v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0c0099

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 264
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 266
    aget v5, p1, v1

    sub-int/2addr v5, v2

    .line 268
    iget-object v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->arabNames:[Ljava/lang/String;

    aget-object v6, v6, v5

    .line 269
    iget-object v7, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ruNames:[Ljava/lang/String;

    aget-object v7, v7, v5

    .line 270
    iget-object v8, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->transcNames:[Ljava/lang/String;

    aget-object v5, v8, v5

    const v8, 0x7f09036f

    .line 272
    invoke-virtual {v3, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 273
    iget-object v9, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->tfAR:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 275
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, 0x7f09037b

    .line 277
    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 278
    iget-object v8, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->tfTRANS:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 279
    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, 0x7f090370

    .line 282
    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 283
    iget-object v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->tfRU:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 284
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    aget v5, p1, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 290
    new-instance v5, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$2;

    invoke-direct {v5, p0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$2;-><init>(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    iget-object v5, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLay_shapka:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private dobavitOpisanie(I)V
    .locals 9

    .line 125
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names_content"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    add-int/2addr p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 134
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 136
    aget-object v1, p1, v0

    .line 140
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-gt v3, v4, :cond_0

    .line 141
    iget-object v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0c009a

    invoke-virtual {v3, v4, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 143
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v7, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 145
    iget-object v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6, v1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    const v1, 0x7f090338

    .line 154
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/widget/TLabel;

    .line 156
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->colorArabic:I

    invoke-virtual {v1, v6}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 157
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    int-to-float v6, v6

    invoke-virtual {v1, v6}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 159
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->idFontTL:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 160
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->intervalArabic:F

    invoke-virtual {v1, v6}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 161
    iget-object v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    iget-boolean v7, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->isAlifLong:Z

    invoke-virtual {v6, v7}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    const v1, 0x7f09035f

    .line 166
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 168
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    int-to-float v6, v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 170
    iget-object v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 171
    iget v6, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {v1, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 172
    iget-object v5, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0903c3

    .line 174
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 175
    iget-object v5, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->get_Sura_Aya_ChapterNames()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 179
    new-instance v1, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/NamesPageObjectAdapter;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLayContent:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 201
    :cond_0
    iget-object v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v4, 0x7f0c009c

    invoke-virtual {v3, v4, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 202
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v7, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v6, 0x7f09038d

    .line 204
    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 206
    iget v7, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 207
    iget v7, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 208
    iget-object v7, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 209
    iget v7, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {v6, v5, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 211
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 218
    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLayContent:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method private setLinLayMargins(I)V
    .locals 2

    .line 117
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLayContent:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 118
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 119
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLayContent:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public changeVISIBILITY()V
    .locals 0

    .line 330
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->zagruz()V

    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 87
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

    .line 380
    :cond_0
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    .line 381
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 382
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    add-int/lit8 v0, v0, -0x2

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 383
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 385
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    .line 386
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    .line 389
    :cond_1
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    .line 391
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 392
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 393
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 395
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    .line 396
    iget v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    .line 400
    :cond_2
    iput p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->lastFingers_Y:F

    .line 402
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->setTextSizeInVisble3Pages()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 77
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->namesCount:[I

    array-length v0, v0

    return v0
.end method

.method public getPageNames(I)Ljava/lang/String;
    .locals 4

    .line 229
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names_dev_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 231
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    const-string v0, ""

    .line 233
    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->imenaNaStr:Ljava/lang/String;

    const/4 v0, 0x0

    .line 234
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 237
    aget v1, p1, v0

    add-int/lit8 v1, v1, -0x1

    .line 240
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->imenaNaStr:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ruNames:[Ljava/lang/String;

    aget-object v1, v3, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->imenaNaStr:Ljava/lang/String;

    .line 241
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    .line 242
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->imenaNaStr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->imenaNaStr:Ljava/lang/String;

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 245
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->imenaNaStr:Ljava/lang/String;

    return-object p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 3

    .line 93
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 95
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c009b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->TAG_NAME_START:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f0901f2

    .line 98
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLay_shapka:Landroid/widget/LinearLayout;

    const v1, 0x7f0901f3

    .line 99
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->linLayContent:Landroid/widget/LinearLayout;

    .line 100
    iget v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->txtOtstup:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->setLinLayMargins(I)V

    const v1, 0x7f0901f1

    .line 103
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 104
    iget v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->idBackground:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 108
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->dobavitImena(I)V

    .line 109
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->dobavitOpisanie(I)V

    .line 111
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 82
    check-cast p2, Landroidx/core/widget/NestedScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public resizeTVs(Landroid/view/ViewGroup;)V
    .locals 5

    .line 421
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 425
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 427
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_0

    .line 429
    check-cast v2, Landroid/widget/TextView;

    .line 432
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const/16 v4, 0xf

    sparse-switch v3, :sswitch_data_0

    const/16 v3, 0xf

    goto :goto_1

    .line 446
    :sswitch_0
    iget v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    goto :goto_1

    .line 438
    :sswitch_1
    iget v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    :goto_1
    if-eq v3, v4, :cond_2

    int-to-float v3, v3

    .line 454
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 456
    :cond_0
    instance-of v3, v2, Lcom/mta/tehreer/widget/TLabel;

    if-eqz v3, :cond_1

    .line 457
    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    .line 458
    iget v3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    goto :goto_2

    .line 459
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 460
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090338 -> :sswitch_1
        0x7f09035f -> :sswitch_0
        0x7f090381 -> :sswitch_1
        0x7f090382 -> :sswitch_0
        0x7f09038d -> :sswitch_0
    .end sparse-switch
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 369
    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mCurView:Landroid/view/View;

    .line 370
    iput p2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->nowPos:I

    return-void
.end method

.method public setTextSizeInVisble3Pages()V
    .locals 3

    .line 407
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mCurView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 409
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->TAG_NAME_START:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 411
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 413
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->TAG_NAME_START:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 415
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_1
    return-void
.end method

.method zagruz()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "Krepost zagruz"

    .line 334
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_8"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 337
    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->idBackground:I

    .line 338
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "indent_text_group"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->txtOtstup:I

    .line 340
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "TransVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    .line 341
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    .line 342
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "PerevodVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    .line 344
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_arab"

    const/16 v2, 0x15

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    .line 345
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmArabicQuran:I

    .line 346
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_Perevod"

    const/16 v2, 0x11

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->rzmPerevod:I

    .line 348
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->colorArabic:I

    .line 349
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->colorPerevod:I

    .line 351
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->intervalArabic:F

    .line 352
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->intervalPerevod:F

    .line 355
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    const-string v2, "ChooseFont_Arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 356
    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->isLongAlifFont(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->isAlifLong:Z

    .line 357
    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->idFontTL:I

    .line 360
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 361
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ChooseFont_Perevod"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    return-void
.end method
