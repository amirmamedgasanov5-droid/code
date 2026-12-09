.class public Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "KrepostUserPageObjectAdapter.java"


# static fields
.field static final ARABIC:Ljava/lang/String; = "Arabic"

.field static final ARRAY:Ljava/lang/String; = "array"

.field public static final DEF_BACK:Ljava/lang/String; = "back_24"

.field static final DIVIDER:Ljava/lang/String; = "Divider"

.field static final MIN_LENGHT_DUA:I = 0x5

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final PEREVOD:Ljava/lang/String; = "Perevod"

.field static final RAZBIVKA:Ljava/lang/String; = "_razbivka"

.field static final TRANSCRIPT:Ljava/lang/String; = "Transcrip"


# instance fields
.field private RES_ADD_DUA_NAME:Ljava/lang/String;

.field private final abzac:Ljava/lang/String;

.field private chapter:Landroid/widget/TextView;

.field private colorArabic:I

.field private colorPerevod:I

.field private colorTranscript:I

.field private ctx:Landroid/content/Context;

.field private final db_user_dua:Ling/galgaev/quran/database/DB_Dua_Add;

.field private intervalArabic:F

.field private intervalPerevod:F

.field private intervalTranscript:F

.field isDbMode:Z

.field private isPerviiAyatKoranRes:Z

.field isShowOnlyStars:Z

.field private isVisibleArabic:Ljava/lang/Boolean;

.field private isVisiblePerevod:Ljava/lang/Boolean;

.field private isVisibleTransliteration:Ljava/lang/Boolean;

.field private llMain:Landroid/widget/LinearLayout;

.field private mCurrentView:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field posBuffer:I

.field private res:Landroid/content/res/Resources;

.field resInst:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmPerevod:I

.field private rzmTranscript:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTranscript:Landroid/graphics/Typeface;

.field standartPager:Landroidx/viewpager/widget/ViewPager;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field starsINT:[I

.field private starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

.field userDuas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ModelDua;",
            ">;"
        }
    .end annotation
.end field

.field private zdesDelitelyaPerevodNeNado:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 6

    .line 75
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const-string v0, "&nbsp;&nbsp;&nbsp;"

    .line 49
    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->abzac:Ljava/lang/String;

    const-string v0, "krepost_more_dua"

    .line 69
    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->RES_ADD_DUA_NAME:Ljava/lang/String;

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isDbMode:Z

    const-string v1, "myLogs"

    const-string v2, "Krepost \u0421\u043e\u0437\u0434\u0430\u043d KrepostObjectAdapter"

    .line 76
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 79
    new-instance v1, Ling/galgaev/quran/database/DB_Dua_Add;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Ling/galgaev/quran/database/DB_Dua_Add;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->db_user_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    .line 84
    iget-boolean v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isDbMode:Z

    if-eqz v1, :cond_0

    .line 85
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->db_user_dua:Ling/galgaev/quran/database/DB_Dua_Add;

    invoke-virtual {v2}, Ling/galgaev/quran/database/DB_Dua_Add;->query()Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x1

    .line 87
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v0

    .line 88
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const-string v4, "dua_status = ? OR dua_status = ?"

    const-string v5, "date"

    .line 85
    invoke-virtual {v2, v4, v3, v5}, Ling/galgaev/quran/database/DB_DuaAdd_QueryManager;->getAllDua(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 94
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->RES_ADD_DUA_NAME:Ljava/lang/String;

    invoke-direct {p0, v1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->makeInnerList(Ljava/lang/String;)V

    .line 97
    :goto_0
    iput-boolean p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isShowOnlyStars:Z

    const-string p2, "pref_addua"

    .line 100
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 101
    new-instance p1, Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {p1, v0, p2}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 104
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 105
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->zagruz()V

    .line 107
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0900be

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->standartPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method

.method private BOLD_divider()V
    .locals 3

    .line 551
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 552
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Shalt_divider()V
    .locals 3

    .line 556
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0060

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 557
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 41
    iget-object p0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method private addArabicDua(Ling/galgaev/quran/objects/ModelDua;I)V
    .locals 5

    .line 386
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x5

    if-ge p2, v0, :cond_0

    return-void

    .line 393
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0082

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 394
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f09037e

    .line 396
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 398
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorArabic:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 399
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 400
    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v3, 0x0

    .line 401
    iget v4, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalArabic:F

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 403
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 405
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleTransliteration:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-le p1, v0, :cond_1

    .line 409
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->divider()V

    :cond_1
    return-void
.end method

.method private addCommentDua(Ling/galgaev/quran/objects/ModelDua;I)V
    .locals 4

    .line 307
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getComment()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x5

    if-ge p2, v0, :cond_0

    return-void

    .line 310
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->dividerComment()V

    .line 312
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c0084

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 313
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v1, 0x7f09037f

    .line 315
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 317
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 318
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmPerevod:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 319
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v2, 0x0

    .line 320
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 322
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "&nbsp;&nbsp;&nbsp;"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getComment()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 324
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addLink(II)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 671
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v0, p2

    const-string p1, " <a href=\"sura-activity://list_quran?sura=%d&aya=%d\"><small>(%d)</small></a> "

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private addPerevodDua(Ling/galgaev/quran/objects/ModelDua;)V
    .locals 6

    .line 358
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getPerevod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    return-void

    .line 364
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0c0084

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 365
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v3, 0x7f09037f

    .line 367
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 369
    iget v4, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 370
    iget v4, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmPerevod:I

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 371
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v4, 0x0

    .line 372
    iget v5, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 374
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "&nbsp;&nbsp;&nbsp;"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getPerevod()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 376
    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 379
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleArabic:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleTransliteration:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    or-int/2addr v0, v2

    if-eqz v0, :cond_3

    .line 380
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-le p1, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    or-int p1, v0, v2

    if-eqz p1, :cond_3

    .line 381
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->divider()V

    :cond_3
    return-void
.end method

.method private addTitle(Ling/galgaev/quran/objects/ModelDua;I)V
    .locals 1

    .line 332
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->stars:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 334
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->chapter:Landroid/widget/TextView;

    const v0, 0x7f08023f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 337
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->chapter:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "<br/>"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private addTransliterationDua(Ling/galgaev/quran/objects/ModelDua;I)V
    .locals 4

    .line 419
    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x5

    if-ge p2, v0, :cond_0

    return-void

    .line 423
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c0085

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 424
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v1, 0x7f090380

    .line 426
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 428
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorTranscript:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 429
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmTranscript:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 430
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v2, 0x0

    .line 431
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalTranscript:F

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 433
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "&nbsp;&nbsp;&nbsp;"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 434
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 435
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static checkWithRegExp(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "-?\\d+"

    .line 276
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 277
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 278
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0
.end method

.method private divider()V
    .locals 3

    .line 546
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 547
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dividerComment()V
    .locals 3

    .line 578
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 579
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dividerTransperent()V
    .locals 4

    .line 567
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 568
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 569
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 570
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x1a000000

    .line 571
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 572
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dobavit(I)V
    .locals 2

    .line 284
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/ModelDua;

    .line 289
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->addTitle(Ling/galgaev/quran/objects/ModelDua;I)V

    .line 291
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisiblePerevod:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 292
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->addPerevodDua(Ling/galgaev/quran/objects/ModelDua;)V

    .line 294
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleArabic:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 295
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->addArabicDua(Ling/galgaev/quran/objects/ModelDua;I)V

    .line 297
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleTransliteration:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 298
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->addTransliterationDua(Ling/galgaev/quran/objects/ModelDua;I)V

    .line 300
    :cond_2
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->addCommentDua(Ling/galgaev/quran/objects/ModelDua;I)V

    return-void
.end method

.method private dobavitKoran(Ljava/lang/String;)V
    .locals 10

    .line 448
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0083

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 450
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 452
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, p1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    const p1, 0x7f0903c3

    .line 456
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 459
    iget-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isPerviiAyatKoranRes:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 461
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    sub-int/2addr v5, v4

    aget-object v2, v2, v5

    .line 462
    iget-object v5, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v5

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v6

    sub-int/2addr v6, v4

    aget-object v5, v5, v6

    .line 464
    iget-object v6, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v6

    const-string v7, "</b>"

    const-string v8, " - "

    const-string v9, "<b>"

    if-lez v6, :cond_0

    .line 465
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 466
    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 465
    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 469
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 472
    :goto_0
    iput-boolean v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isPerviiAyatKoranRes:Z

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    .line 475
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 476
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->dividerTransperent()V

    :goto_1
    const p1, 0x7f090338

    .line 479
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 481
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorArabic:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 482
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmArabic:I

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 483
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 484
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalArabic:F

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 486
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, v3}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f09035f

    .line 489
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 490
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorPerevod:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 491
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmPerevod:I

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 492
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {p1, v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 493
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {p1, v5, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 495
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\r"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 497
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 499
    new-instance p1, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter$1;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 530
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private getShare_forPager()[Ljava/lang/String;
    .locals 4

    .line 603
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mCurrentView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    .line 605
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 606
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\u25e2"

    .line 607
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 608
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 609
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0410\u0437\u043a\u0430\u0440"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const/4 v0, 0x2

    const-string v2, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f - \u0414\u0443\'\u0430"

    aput-object v2, v1, v0

    return-object v1
.end method

.method private makeInnerList(Ljava/lang/String;)V
    .locals 9

    .line 116
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->res:Landroid/content/res/Resources;

    .line 119
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_design"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ing.galgaev.quran"

    const-string v3, "array"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 120
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->res:Landroid/content/res/Resources;

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 121
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-gt v5, v0, :cond_0

    .line 125
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "myLogs"

    invoke-static {v7, v6}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    iget-object v6, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->res:Landroid/content/res/Resources;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 127
    iget-object v7, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->res:Landroid/content/res/Resources;

    invoke-virtual {v7, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    .line 129
    new-instance v7, Ling/galgaev/quran/objects/ModelDua;

    invoke-direct {v7}, Ling/galgaev/quran/objects/ModelDua;-><init>()V

    .line 130
    aget-object v8, v6, v4

    invoke-virtual {v7, v8}, Ling/galgaev/quran/objects/ModelDua;->setTitle(Ljava/lang/String;)V

    .line 131
    aget-object v8, v6, v1

    invoke-virtual {v7, v8}, Ling/galgaev/quran/objects/ModelDua;->setPerevod(Ljava/lang/String;)V

    const/4 v8, 0x2

    .line 132
    aget-object v8, v6, v8

    invoke-virtual {v7, v8}, Ling/galgaev/quran/objects/ModelDua;->setArabic(Ljava/lang/String;)V

    const/4 v8, 0x3

    .line 133
    aget-object v8, v6, v8

    invoke-virtual {v7, v8}, Ling/galgaev/quran/objects/ModelDua;->setTransliteration(Ljava/lang/String;)V

    const/4 v8, 0x4

    .line 134
    aget-object v6, v6, v8

    invoke-virtual {v7, v6}, Ling/galgaev/quran/objects/ModelDua;->setComment(Ljava/lang/String;)V

    .line 136
    iget-object v6, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private makeInnerResText()V
    .locals 9

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 145
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 147
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Krepost userDuas "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/ModelDua;

    const-string v3, "<string-array name=\"krepost_more_dua"

    .line 151
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\">"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "line.separator"

    .line 153
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "<item>"

    .line 155
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "</item>"

    .line 157
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "<item><![CDATA["

    .line 160
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getPerevod()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "]]></item>"

    .line 162
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getArabic()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getTransliteration()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    invoke-virtual {v2}, Ling/galgaev/quran/objects/ModelDua;->getComment()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "</string-array>"

    .line 179
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    invoke-static {v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 184
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/iodata/TimingIn;->writeToFile(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private makeZogolovok([I)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 341
    aget v0, p1, v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 342
    aget v2, p1, v1

    const/4 v3, 0x2

    .line 343
    aget v3, p1, v3

    const/4 v4, 0x3

    .line 344
    aget p1, p1, v4

    .line 346
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0335f7

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 348
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "<h4>"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v4, v2

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "</h4>"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 349
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "<br/><b>\u0413\u043b\u0430\u0432\u0430 \u2116 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v2, v1

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "</b>"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 350
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<br/>"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0434\u0443\u0430\' \u0438\u0437 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u0432 \u044d\u0442\u043e\u0439 \u0433\u043b\u0430\u0432\u0435"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 351
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<br/><i>\u041e\u0431\u0449\u0438\u0439 \u043d\u043e\u043c\u0435\u0440 \u0434\u0443\u0430\' - <big>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "</big></i>"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 353
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public changeVISIBILITY()V
    .locals 0

    .line 639
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->zagruz()V

    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 214
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroidx/core/widget/NestedScrollView;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 2

    .line 189
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isShowOnlyStars:Z

    if-eqz v0, :cond_0

    .line 190
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->starsINT:[I

    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    .line 191
    array-length v0, v0

    return v0

    .line 192
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->userDuas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 204
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;
    .locals 6

    .line 616
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 619
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 620
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 623
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f0903c3

    const-string v5, "\n \n"

    if-ne v3, v4, :cond_0

    .line 625
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2

    .line 626
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 628
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 631
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 632
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2, p2}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 635
    :cond_3
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 5

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 224
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0080

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 226
    iput p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->posBuffer:I

    .line 228
    iget-boolean v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isShowOnlyStars:Z

    if-eqz v1, :cond_0

    .line 229
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->starsINT:[I

    if-eqz v1, :cond_0

    array-length v2, v1

    if-lez v2, :cond_0

    .line 230
    aget v1, v1, p2

    iput v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->posBuffer:I

    .line 234
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const p2, 0x7f09000b

    .line 236
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    const p2, 0x7f090387

    .line 238
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->chapter:Landroid/widget/TextView;

    .line 240
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_24"

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const v1, 0x7f09000e

    .line 242
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 244
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v2, p2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 246
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 259
    iget p2, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->posBuffer:I

    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->dobavit(I)V

    .line 260
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 209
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

    .line 198
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 595
    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->mCurrentView:Landroid/view/View;

    return-void
.end method

.method public zagruz()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "KrepostUserAdapter zagruz"

    .line 644
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "TransVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleTransliteration:Ljava/lang/Boolean;

    .line 646
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisibleArabic:Ljava/lang/Boolean;

    .line 647
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "PerevodVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->isVisiblePerevod:Ljava/lang/Boolean;

    .line 649
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesSet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->stars:Ljava/util/Set;

    .line 650
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->starsPref:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->starsINT:[I

    .line 652
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_arab"

    const/16 v2, 0x15

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmArabic:I

    .line 653
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_Perevod"

    const/16 v2, 0x11

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmPerevod:I

    .line 654
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_Tafsir"

    const/16 v2, 0x10

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->rzmTranscript:I

    .line 656
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorArabic:I

    .line 657
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorPerevod:I

    .line 658
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->colorTranscript:I

    .line 660
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalArabic:F

    .line 661
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalPerevod:F

    .line 662
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Tafsir"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->intervalTranscript:F

    .line 665
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v3, "ChooseFont_Arab"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 666
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "ChooseFont_Perevod"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    .line 667
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ChooseFont_Tafsir"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    return-void
.end method
