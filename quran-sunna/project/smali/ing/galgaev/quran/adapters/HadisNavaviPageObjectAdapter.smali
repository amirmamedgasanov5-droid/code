.class public Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "HadisNavaviPageObjectAdapter.java"


# static fields
.field public static final DEF_BACKGROUND:Ljava/lang/String; = "back_30"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field private static final TAG_NAME_START:Ljava/lang/String; = "myPage"

.field static final adrBegin:Ljava/lang/String; = "http://www.ar-ru.ru/my/40h/hadis"


# instance fields
.field private ArabVisibility:Ljava/lang/Boolean;

.field private Hadis40ArrayRes:[I

.field private PerevodVisibility:Ljava/lang/Boolean;

.field private TranscriptVisibility:Ljava/lang/Boolean;

.field private final abzac:Ljava/lang/String;

.field private chapter:Landroid/widget/TextView;

.field clickAudiolistner:Landroid/view/View$OnClickListener;

.field private colorArabic:I

.field private colorPerevod:I

.field private ctx:Landroid/content/Context;

.field fontChaptr:Landroid/graphics/Typeface;

.field private idBackground:I

.field private intervalArabic:F

.field private intervalPerevod:F

.field lastFingers_Y:F

.field private llMain:Landroid/widget/LinearLayout;

.field private mCurView:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field mViewPager:Landroidx/viewpager/widget/ViewPager;

.field nowPos:I

.field res:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmPerevod:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private txtOtstup:I


# direct methods
.method public constructor <init>(Landroid/content/Context;[I)V
    .locals 1

    .line 63
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const-string v0, "&nbsp;&nbsp;&nbsp;"

    .line 46
    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->abzac:Ljava/lang/String;

    .line 265
    new-instance v0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$2;-><init>(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    .line 64
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 65
    iput-object p2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->Hadis40ArrayRes:[I

    const-string p2, "myLogs"

    const-string v0, "40Hadisov \u0421\u043e\u0437\u0434\u0430\u043d ObjectAdapter"

    .line 67
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "pref_SorokHadisov"

    const/4 v0, 0x0

    .line 69
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 70
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->zagruz()V

    .line 75
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0900be

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 77
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->fontChaptr:Landroid/graphics/Typeface;

    return-void
.end method

.method private BOLD_divider()V
    .locals 3

    .line 309
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 310
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 37
    iget-object p0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;[I)Ljava/lang/String;
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->makeZogolovok([I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)[Ljava/lang/String;
    .locals 0

    .line 37
    invoke-direct {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->getShare_forPager()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private divider()V
    .locals 3

    .line 304
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0061

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 305
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dobavit(I)V
    .locals 4

    .line 141
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->zagaolovok(I)V

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->Hadis40ArrayRes:[I

    aget v1, v1, p1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 145
    array-length v1, v0

    .line 148
    iget-object v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 149
    aget-object v2, v0, v2

    invoke-direct {p0, v2, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->dobavitArabicDua(Ljava/lang/String;I)V

    .line 152
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget-object v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    and-int/2addr v2, v3

    if-eqz v2, :cond_1

    .line 153
    invoke-direct {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->divider()V

    .line 156
    :cond_1
    iget-object v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    .line 157
    aget-object v2, v0, v2

    invoke-direct {p0, v2}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->dobavitPerevodDua(Ljava/lang/String;)V

    :cond_2
    const/4 v2, 0x2

    if-le v1, v2, :cond_5

    .line 160
    invoke-direct {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->BOLD_divider()V

    .line 162
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 163
    aget-object v1, v0, v2

    invoke-direct {p0, v1, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->dobavitArabicDua(Ljava/lang/String;I)V

    .line 166
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_4

    .line 167
    invoke-direct {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->divider()V

    .line 170
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x3

    .line 171
    aget-object p1, v0, p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->dobavitPerevodDua(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private dobavitArabicDua(Ljava/lang/String;I)V
    .locals 5

    .line 237
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0032

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 238
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f090381

    .line 240
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 242
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->colorArabic:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 243
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 244
    iget-object v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 245
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->intervalArabic:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 247
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 249
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    new-array v0, p1, [I

    add-int/2addr p2, p1

    const/4 p1, 0x0

    aput p2, v0, p1

    .line 252
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method private dobavitPerevodDua(Ljava/lang/String;)V
    .locals 5

    .line 219
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0033

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 220
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f090382

    .line 222
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 224
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 226
    iget-object v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 227
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->intervalPerevod:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 229
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "&nbsp;&nbsp;&nbsp;"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "<br/>"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 231
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private getShare_forPager()[Ljava/lang/String;
    .locals 4

    .line 329
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->nowPos:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 331
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 332
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\u25e2"

    .line 333
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 334
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 335
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "40 \u0425\u0430\u0434\u0438\u0441\u043e\u0432 \u0410\u043d-\u041d\u0430\u0432\u0430\u0432\u0438"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const/4 v0, 0x2

    const-string v2, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f - \u0425\u0430\u0434\u0438\u0441"

    aput-object v2, v1, v0

    return-object v1
.end method

.method private makeZogolovok([I)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    .line 315
    aget p1, p1, v0

    .line 317
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033502

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 318
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0334d7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 319
    iget-object v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f03352d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 321
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<h4>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</h4>"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 323
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v1, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "<br/><br/>"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, v2, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setLinLayMargins(I)V
    .locals 2

    .line 133
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 134
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 135
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private zagaolovok(I)V
    .locals 4

    .line 179
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->stars:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    const v1, -0x45f3cb

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    const v1, 0x7f080142

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 183
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->fontChaptr:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 184
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0425\u0430\u0434\u0438\u0441 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-array v0, v2, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 190
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 193
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    new-instance v0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public changeVISIBILITY()V
    .locals 0

    .line 360
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->zagruz()V

    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 99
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

    .line 408
    :cond_0
    iget v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    .line 409
    iget v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, -0x1

    .line 410
    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    .line 413
    :cond_1
    iget v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    .line 414
    iget v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, 0x1

    .line 415
    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    .line 419
    :cond_2
    iput p1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->lastFingers_Y:F

    .line 421
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->setTextSizeInVisble3Pages()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->Hadis40ArrayRes:[I

    array-length v0, v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 94
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;
    .locals 4

    .line 343
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 346
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 347
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_0

    .line 349
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n \n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 352
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 353
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2, p2}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 356
    :cond_2
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 3

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c006c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x7f090009

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    .line 116
    iget v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->txtOtstup:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->setLinLayMargins(I)V

    const v1, 0x7f090385

    .line 118
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->chapter:Landroid/widget/TextView;

    const v1, 0x7f090007

    .line 121
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 122
    iget v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->idBackground:I

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 124
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->dobavit(I)V

    .line 126
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iget p2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->idBackground:I

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->setBackgroundResource(I)V

    .line 127
    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 104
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

    .line 88
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public playNewPos([I)V
    .locals 6

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".mp3"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 282
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://www.ar-ru.ru/my/40h/hadis"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, p1, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 284
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0444\u0430\u0439\u043b -  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0425\u0430\u0434\u0438\u0441 \u2116"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->nowPos:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 287
    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    const-class v5, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "posData"

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    move-result-object p1

    const-string v3, "Hadisi_Navavi/hadis"

    const-string v4, "localPath"

    invoke-virtual {p1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v3, "fileName"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "inetURL"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "title"

    const-string v1, "40 \u0425\u0430\u0434\u0438\u0441\u043e\u0432"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "summary"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 288
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public resizeTVs(Landroid/view/ViewGroup;)V
    .locals 5

    .line 440
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 444
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 446
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_0

    .line 448
    check-cast v2, Landroid/widget/TextView;

    .line 451
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const/16 v4, 0xf

    packed-switch v3, :pswitch_data_0

    const/16 v3, 0xf

    goto :goto_1

    .line 460
    :pswitch_0
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    goto :goto_1

    .line 455
    :pswitch_1
    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    :goto_1
    if-eq v3, v4, :cond_1

    int-to-float v3, v3

    .line 468
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 470
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 471
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_1
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090381
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 397
    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mCurView:Landroid/view/View;

    .line 398
    iput p2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->nowPos:I

    return-void
.end method

.method public setTextSizeInVisble3Pages()V
    .locals 4

    .line 426
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mCurView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 428
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->nowPos:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 430
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 432
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 434
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_1
    return-void
.end method

.method zagruz()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "Krepost zagruz"

    .line 364
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 366
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_30"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 367
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->idBackground:I

    .line 368
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "indent_text_group"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->txtOtstup:I

    .line 370
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "TranscriptVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    .line 371
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    .line 372
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "PerevodVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    .line 374
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "stars"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->stars:Ljava/util/Set;

    .line 376
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_arab"

    const/16 v2, 0x15

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmArabic:I

    .line 377
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "sizeFont_Perevod"

    const/16 v2, 0x11

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->rzmPerevod:I

    .line 379
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xcdcdce

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->colorArabic:I

    .line 380
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->colorPerevod:I

    .line 382
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v1, 0xa

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->intervalArabic:F

    .line 383
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->intervalPerevod:F

    .line 386
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v3, "ChooseFont_Arab"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 387
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ChooseFont_Perevod"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    return-void
.end method
