.class public Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "KrepostPageObjectAdapter.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyPageInterface;


# static fields
.field static final ARABIC:Ljava/lang/String; = "Arabic"

.field static final ARRAY:Ljava/lang/String; = "array"

.field public static final DEF_BACKGROUND:Ljava/lang/String; = "back_36"

.field static final DIVIDER:Ljava/lang/String; = "Divider"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field static final PEREVOD:Ljava/lang/String; = "Perevod"

.field static final RAZBIVKA:Ljava/lang/String; = "_razbivka"

.field private static final TAG_NAME_START:Ljava/lang/String; = "myPage"

.field static final TRANSCRIPT:Ljava/lang/String; = "Transcrip"

.field static final adrPackOne:Ljava/lang/String; = "https://www.quran.ink/mp3/krepost/1/"

.field static final adrPackTwo:Ljava/lang/String; = "https://www.quran.ink/mp3/krepost/2/"


# instance fields
.field private ArabVisibility:Ljava/lang/Boolean;

.field private PerevodVisibility:Ljava/lang/Boolean;

.field private TranscriptVisibility:Ljava/lang/Boolean;

.field private final abzac:Ljava/lang/String;

.field private audioPackNum:I

.field private chapter:Landroid/widget/TextView;

.field clickAudiolistner:Landroid/view/View$OnClickListener;

.field private colorArabic:I

.field private colorPerevod:I

.field private colorTranscript:I

.field private ctx:Landroid/content/Context;

.field private defDelitel:[Ljava/lang/String;

.field fileName:Ljava/lang/String;

.field private glavi:[Ljava/lang/String;

.field private glaviDlina:[I

.field private idBackground:I

.field private idFontTL:I

.field private imenaMassivovResKreposti:[Ljava/lang/String;

.field private intervalArabic:F

.field private intervalPerevod:F

.field private intervalTranscript:F

.field private isAlifLong:Z

.field private isAudioOn:Z

.field private isBottomEnable:Z

.field private isPerviiAyatKoranRes:Z

.field isShowOnlyStars:Z

.field private lastFileInMP:Ljava/lang/String;

.field lastFingers_Y:F

.field private llMain:Landroid/widget/LinearLayout;

.field private mCurView:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field mViewPager:Landroidx/viewpager/widget/ViewPager;

.field mediaPlayer:Landroid/media/MediaPlayer;

.field nowPos:I

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private posBuffer:I

.field res:Landroid/content/res/Resources;

.field resKoran:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmArabicQuran:I

.field private rzmPerevod:I

.field private rzmTranscript:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTranscript:Landroid/graphics/Typeface;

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

.field private txtOtstup:I

.field private zdesDelitelyaPerevodNeNado:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 5

    .line 87
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const-string v0, "&nbsp;&nbsp;&nbsp;"

    .line 57
    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->abzac:Ljava/lang/String;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Perevod"

    aput-object v2, v0, v1

    const/4 v2, 0x1

    const-string v3, "Arabic"

    aput-object v3, v0, v2

    const/4 v3, 0x2

    const-string v4, "Transcrip"

    aput-object v4, v0, v3

    .line 75
    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->defDelitel:[Ljava/lang/String;

    .line 564
    new-instance v0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$3;-><init>(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    .line 579
    new-instance v0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$4;-><init>(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 595
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isBottomEnable:Z

    .line 88
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0337ae

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->imenaMassivovResKreposti:[Ljava/lang/String;

    .line 90
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0335f8

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glavi:[Ljava/lang/String;

    .line 92
    iput-boolean p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isShowOnlyStars:Z

    const-string p2, "myLogs"

    const-string v0, "Krepost \u0421\u043e\u0437\u0434\u0430\u043d KrepostObjectAdapter"

    .line 94
    invoke-static {p2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    .line 97
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    const v0, 0x7f0335f6

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glaviDlina:[I

    const-string p2, "pref_Krepost"

    .line 99
    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    .line 101
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zagruz()V

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0900be

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method

.method private BOLD_divider()V
    .locals 3

    .line 666
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 667
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private Shalt_divider()V
    .locals 3

    .line 671
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0060

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 672
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 49
    iget-object p0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;[I)Ljava/lang/String;
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->makeZogolovok([I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)[Ljava/lang/String;
    .locals 0

    .line 49
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->getShare_forPager()[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isAudioOn:Z

    return p0
.end method

.method private divider()V
    .locals 3

    .line 661
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 662
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dividerComment()V
    .locals 3

    .line 688
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c005f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 689
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dividerTransperent()V
    .locals 4

    .line 677
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 678
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 679
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 680
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x1a000000

    .line 681
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 682
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dobavit(I)V
    .locals 9

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->imenaMassivovResKreposti:[Ljava/lang/String;

    aget-object v1, v1, p1

    const-string v2, "ing.galgaev.quran"

    const-string v3, "array"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 225
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 231
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->imenaMassivovResKreposti:[Ljava/lang/String;

    aget-object v5, v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_razbivka"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 236
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 240
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->defDelitel:[Ljava/lang/String;

    .line 245
    :goto_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zagaolovok(I)V

    const/4 v2, 0x1

    .line 249
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isPerviiAyatKoranRes:Z

    .line 252
    array-length v3, v1

    const/4 v4, 0x0

    if-ne v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    iput-boolean v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zdesDelitelyaPerevodNeNado:Z

    .line 256
    array-length v3, v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2
    if-ge v5, v3, :cond_d

    .line 261
    aget-object v7, v1, v5

    const-string v8, "Perevod"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    add-int/lit8 v7, v5, 0x1

    if-ne v3, v7, :cond_3

    if-le v5, v2, :cond_2

    .line 269
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dividerComment()V

    .line 271
    :cond_2
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zdesDelitelyaPerevodNeNado:Z

    goto :goto_3

    :cond_3
    if-le v5, v2, :cond_4

    .line 273
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->BOLD_divider()V

    .line 275
    :cond_4
    :goto_3
    iget-object v7, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    iget-boolean v8, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zdesDelitelyaPerevodNeNado:Z

    or-int/2addr v7, v8

    if-eqz v7, :cond_c

    .line 277
    aget-object v7, v0, v5

    invoke-direct {p0, v7}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dobavitPerevodDua(Ljava/lang/String;)V

    goto :goto_6

    .line 280
    :cond_5
    aget-object v7, v1, v5

    const-string v8, "Arabic"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    add-int/lit8 v6, v6, 0x1

    const/4 v7, 0x3

    if-ne v5, v7, :cond_6

    const/4 v7, 0x1

    goto :goto_4

    :cond_6
    const/4 v7, 0x0

    :goto_4
    const/4 v8, 0x5

    if-ne v5, v8, :cond_7

    const/4 v8, 0x1

    goto :goto_5

    :cond_7
    const/4 v8, 0x0

    :goto_5
    or-int/2addr v7, v8

    if-eqz v7, :cond_8

    .line 284
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->Shalt_divider()V

    .line 286
    :cond_8
    iget-object v7, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_c

    .line 287
    aget-object v7, v0, v5

    invoke-direct {p0, v7, p1, v6}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dobavitArabicDua(Ljava/lang/String;II)V

    goto :goto_6

    .line 288
    :cond_9
    aget-object v7, v1, v5

    const-string v8, "Transcrip"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 289
    iget-object v7, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_c

    .line 290
    aget-object v7, v0, v5

    invoke-direct {p0, v7, p1, v6}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dobavitTranscriptDua(Ljava/lang/String;II)V

    goto :goto_6

    .line 294
    :cond_a
    aget-object v7, v1, v5

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_b

    .line 295
    aget-object v7, v1, v5

    invoke-direct {p0, v7}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dobavitKoran(Ljava/lang/String;)V

    goto :goto_6

    .line 297
    :cond_b
    aget-object v7, v1, v5

    const-string v8, "Divider"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 298
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isPerviiAyatKoranRes:Z

    .line 299
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->divider()V

    :cond_c
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :cond_d
    return-void
.end method

.method private dobavitArabicDua(Ljava/lang/String;II)V
    .locals 5

    .line 433
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0082

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 434
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f09037e

    .line 437
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 439
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorArabic:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 440
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 441
    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 442
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalArabic:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 444
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 445
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 446
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 450
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->divider()V

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x0

    const/4 v1, 0x1

    add-int/2addr p2, v1

    aput p2, p1, v0

    aput p3, p1, v1

    .line 454
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 458
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private dobavitKoran(Ljava/lang/String;)V
    .locals 9

    .line 470
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0083

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 472
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 474
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, p1}, Ling/galgaev/quran/common/KoranResInst;->str_numSURA_z_numAYA(Ljava/lang/String;)V

    const p1, 0x7f0903c3

    .line 478
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 481
    iget-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isPerviiAyatKoranRes:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 483
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v4}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v4

    sub-int/2addr v4, v3

    aget-object v2, v2, v4

    .line 484
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v4}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    sub-int/2addr v5, v3

    aget-object v4, v4, v5

    .line 486
    iget-object v5, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v5

    const-string v6, "</b>"

    const-string v7, " - "

    const-string v8, "<b>"

    if-lez v5, :cond_0

    .line 487
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    .line 488
    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getAyaNum()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 487
    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 491
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p1, 0x0

    .line 494
    iput-boolean p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isPerviiAyatKoranRes:Z

    goto :goto_1

    :cond_1
    const/16 v2, 0x8

    .line 497
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 498
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dividerTransperent()V

    :goto_1
    const p1, 0x7f090338

    .line 501
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/widget/TLabel;

    .line 503
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorArabic:I

    invoke-virtual {p1, v2}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 504
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabicQuran:I

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 506
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->idFontTL:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 507
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalArabic:F

    invoke-virtual {p1, v2}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 508
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    iget-boolean v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isAlifLong:Z

    invoke-virtual {v2, v4}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    const p1, 0x7f09035f

    .line 510
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 511
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorPerevod:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 512
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    int-to-float v2, v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 513
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v2, 0x0

    .line 514
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalPerevod:F

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 516
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\r"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 520
    new-instance p1, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$2;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$2;-><init>(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 536
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private dobavitPerevodDua(Ljava/lang/String;)V
    .locals 5

    .line 409
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0084

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 410
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f09037f

    .line 412
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 414
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorPerevod:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 415
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 416
    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 417
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalPerevod:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 419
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

    .line 420
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 421
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    iget-boolean p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zdesDelitelyaPerevodNeNado:Z

    if-nez p1, :cond_0

    .line 426
    invoke-direct {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->divider()V

    :cond_0
    return-void
.end method

.method private dobavitTranscriptDua(Ljava/lang/String;II)V
    .locals 5

    .line 543
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0085

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 544
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    const v2, 0x7f090380

    .line 546
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 548
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorTranscript:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 549
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 550
    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 551
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalTranscript:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 553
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

    .line 554
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 555
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x1

    add-int/2addr p2, v0

    const/4 v1, 0x0

    aput p2, p1, v1

    aput p3, p1, v0

    .line 557
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 559
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->clickAudiolistner:Landroid/view/View$OnClickListener;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private getShare_forPager()[Ljava/lang/String;
    .locals 4

    .line 709
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mCurView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    .line 711
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 712
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\u25e2"

    .line 713
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 714
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 715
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

.method private makeHTML_Title(I)Ljava/lang/String;
    .locals 6

    .line 350
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->imenaMassivovResKreposti:[Ljava/lang/String;

    aget-object v0, v0, p1

    const-string v1, "_"

    .line 354
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, "t"

    .line 355
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 357
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 358
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v1, v3

    .line 362
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x4

    new-array v1, v1, [I

    const/4 v4, 0x0

    aput p1, v1, v4

    sub-int/2addr v2, v3

    aput v2, v1, v3

    const/4 v4, 0x2

    aput v0, v1, v4

    .line 368
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glaviDlina:[I

    aget v4, v4, p1

    const/4 v5, 0x3

    aput v4, v1, v5

    .line 369
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->chapter:Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 373
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glaviDlina:[I

    aget v1, v1, p1

    if-le v1, v3, :cond_0

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glavi:[Ljava/lang/String;

    aget-object v2, v3, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "<br/><big><font color=\"#313f52\">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "</font>/<font color=\"#8a0000\">"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glaviDlina:[I

    aget p1, v0, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "</font></big>"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 386
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glavi:[Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "<br/>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private makeZogolovok([I)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    .line 391
    aget v0, p1, v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 392
    aget v2, p1, v1

    const/4 v3, 0x2

    .line 393
    aget v3, p1, v3

    const/4 v4, 0x3

    .line 394
    aget p1, p1, v4

    .line 396
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    const v5, 0x7f0335f7

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    .line 398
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

    .line 399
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

    .line 400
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

    .line 401
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<br/><i>\u041e\u0431\u0449\u0438\u0439 \u043d\u043e\u043c\u0435\u0440 \u0434\u0443\u0430\' - <big>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "</big></i>"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 403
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

.method private setLinLayMargins(I)V
    .locals 2

    .line 201
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 202
    invoke-virtual {v0, p1, v1, p1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 203
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setTLsize(I)V
    .locals 2

    .line 776
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertPixelToSp(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    .line 777
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    add-int/2addr v0, p1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    .line 778
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    invoke-static {p1, v0}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    return-void
.end method

.method private summaryInNotif(I)Ljava/lang/String;
    .locals 5

    .line 637
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->imenaMassivovResKreposti:[Ljava/lang/String;

    aget-object v0, v0, p1

    const-string v1, "_"

    .line 641
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, "t"

    .line 642
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 644
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 645
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v1, v3

    .line 649
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 650
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 652
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glaviDlina:[I

    aget v1, v1, p1

    if-le v1, v3, :cond_0

    .line 653
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glavi:[Ljava/lang/String;

    sub-int/2addr v2, v3

    aget-object v2, v4, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glaviDlina:[I

    aget p1, v0, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 655
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->glavi:[Ljava/lang/String;

    sub-int/2addr v2, v3

    aget-object p1, p1, v2

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private zagaolovok(I)V
    .locals 2

    .line 313
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->stars:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 314
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->chapter:Landroid/widget/TextView;

    const v1, 0x7f08023f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 316
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->chapter:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->makeHTML_Title(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->chapter:Landroid/widget/TextView;

    new-instance v0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public changeVISIBILITY()V
    .locals 0

    .line 746
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zagruz()V

    return-void
.end method

.method public dataSaveMPlayer()[Ljava/lang/String;
    .locals 5

    .line 899
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    .line 901
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 902
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->killMediaPlayer()V

    new-array v3, v3, [Ljava/lang/String;

    .line 903
    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    aput-object v4, v3, v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    return-object v3

    :cond_0
    new-array v0, v3, [Ljava/lang/String;

    const-string v3, "noPlay"

    aput-object v3, v0, v2

    aput-object v3, v0, v1

    return-object v0
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 135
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

    .line 757
    :cond_0
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    const/4 v0, -0x2

    .line 758
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->setTLsize(I)V

    .line 759
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    .line 760
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    .line 761
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    .line 763
    :cond_1
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    const/4 v0, 0x2

    .line 764
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->setTLsize(I)V

    .line 765
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    .line 766
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    .line 767
    iget v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    .line 770
    :cond_2
    iput p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->lastFingers_Y:F

    .line 772
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->setTextSizeInVisble3Pages()V

    return-void
.end method

.method public getCount()I
    .locals 2

    .line 109
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isShowOnlyStars:Z

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->starsINT:[I

    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    .line 111
    array-length v0, v0

    return v0

    .line 113
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->imenaMassivovResKreposti:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 125
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getMediaPlayer()Landroid/media/MediaPlayer;
    .locals 1

    .line 590
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method public getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;
    .locals 6

    .line 722
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 725
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 726
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 727
    check-cast v2, Landroid/widget/TextView;

    .line 730
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f0903c3

    const-string v5, "\n \n"

    if-ne v3, v4, :cond_0

    .line 732
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2

    .line 733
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

    .line 735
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

    .line 738
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 739
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2, p2}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->getTextFromPager(Landroid/view/ViewGroup;Ljava/lang/StringBuilder;)Ljava/lang/String;

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 742
    :cond_3
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 3

    .line 156
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 157
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c0080

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 159
    iput p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->posBuffer:I

    .line 162
    iget-boolean v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isShowOnlyStars:Z

    if-eqz v1, :cond_0

    .line 163
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->starsINT:[I

    if-eqz v1, :cond_0

    array-length v2, v1

    if-lez v2, :cond_0

    .line 164
    aget v1, v1, p2

    iput v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->posBuffer:I

    .line 168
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

    .line 170
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->llMain:Landroid/widget/LinearLayout;

    .line 173
    iget p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->txtOtstup:I

    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->setLinLayMargins(I)V

    const p2, 0x7f090387

    .line 175
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->chapter:Landroid/widget/TextView;

    const p2, 0x7f09000e

    .line 178
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    .line 179
    iget v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->idBackground:I

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 193
    iget p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->posBuffer:I

    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->dobavit(I)V

    .line 195
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 130
    check-cast p2, Landroidx/core/widget/NestedScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public killMediaPlayer()V
    .locals 1

    .line 910
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 911
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 912
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 913
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 914
    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    :cond_0
    return-void
.end method

.method public makeTitle(I)Ljava/lang/String;
    .locals 2

    .line 344
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->makeHTML_Title(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "<br/>"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public notifyDataSetChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Krepost notifyDataSetChanged"

    .line 119
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public playNewPos([I)V
    .locals 6

    .line 599
    iget-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isBottomEnable:Z

    if-nez v0, :cond_0

    .line 600
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    const/16 v1, 0x50

    const/16 v2, 0x96

    const-string v3, "\u0418\u0434\u0435\u0442 \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    invoke-direct {p1, v0, v3, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 606
    aget v1, p1, v0

    const-string v2, ".mp3"

    const-string v3, "k_"

    const/4 v4, 0x0

    if-ne v1, v0, :cond_1

    .line 607
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, p1, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    goto :goto_0

    .line 609
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, p1, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, p1, v0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    .line 611
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0444\u0430\u0439\u043b -  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 614
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    .line 615
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.quran.ink/mp3/krepost/1/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 617
    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->audioPackNum:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    .line 619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.quran.ink/mp3/krepost/2/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Krepost/2/"

    goto :goto_1

    :cond_2
    const-string v2, "Krepost/1/"

    .line 622
    :goto_1
    aget v3, p1, v4

    sub-int/2addr v3, v0

    invoke-direct {p0, v3}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->summaryInNotif(I)Ljava/lang/String;

    move-result-object v0

    .line 624
    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    const-class v5, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "posData"

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    move-result-object p1

    const-string v3, "localPath"

    .line 625
    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    const-string v3, "fileName"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v2, "inetURL"

    .line 626
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "title"

    const-string v2, "\u041a\u0440\u0435\u043f\u043e\u0441\u0442\u044c \u041c\u0443\u0441\u0443\u043b\u044c\u043c\u0430\u043d\u0438\u043d\u0430"

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "summary"

    .line 627
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 628
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public resizeTVs(Landroid/view/ViewGroup;)V
    .locals 6

    .line 797
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    .line 801
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 803
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 805
    check-cast v2, Landroid/widget/TextView;

    .line 808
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

    .line 821
    :pswitch_0
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    goto :goto_1

    .line 817
    :cond_0
    :pswitch_1
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    goto :goto_1

    .line 812
    :cond_1
    :pswitch_2
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    :goto_1
    if-eq v3, v5, :cond_4

    int-to-float v3, v3

    .line 825
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 827
    :cond_2
    instance-of v3, v2, Lcom/mta/tehreer/widget/TLabel;

    if-eqz v3, :cond_3

    .line 828
    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    .line 829
    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabicQuran:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    goto :goto_2

    .line 830
    :cond_3
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_4

    .line 831
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x7f09037e
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public restoreMPlayer([Ljava/lang/String;)V
    .locals 5

    .line 882
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    const/4 v1, 0x0

    aget-object v2, p1, v1

    const-string v3, "raw"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 886
    aget-object v2, p1, v1

    iput-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fileName:Ljava/lang/String;

    .line 888
    aget-object v1, p1, v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->lastFileInMP:Ljava/lang/String;

    .line 890
    iget-object v1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1, v0}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 892
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 893
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 894
    iget-object p1, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 698
    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mCurView:Landroid/view/View;

    .line 699
    iput p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->nowPos:I

    .line 700
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->nowPos:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setTextSizeInVisble3Pages()V
    .locals 4

    .line 783
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mCurView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 785
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->nowPos:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 787
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 789
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 791
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_1
    return-void
.end method

.method public zagruz()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "Krepost zagruz"

    .line 836
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 837
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "TransVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->TranscriptVisibility:Ljava/lang/Boolean;

    .line 838
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "ArabVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ArabVisibility:Ljava/lang/Boolean;

    .line 839
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "PerevodVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    .line 841
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "fon_listmix"

    const-string v3, "back_36"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 842
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->res:Landroid/content/res/Resources;

    const-string v3, "drawable"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v2, v0, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->idBackground:I

    .line 843
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v2, 0xa

    const-string v3, "indent_text_group"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->txtOtstup:I

    .line 845
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "audioON"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isAudioOn:Z

    .line 847
    new-instance v0, Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v4, "pref_Krepost"

    invoke-direct {v0, v3, v4}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 848
    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesSet()Ljava/util/Set;

    move-result-object v3

    iput-object v3, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->stars:Ljava/util/Set;

    .line 849
    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->starsINT:[I

    .line 851
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeFont_arab"

    const/16 v4, 0x15

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    .line 854
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeFont_Perevod"

    const/16 v4, 0x11

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmPerevod:I

    .line 855
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeFont_Tafsir"

    const/16 v4, 0x12

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmTranscript:I

    .line 857
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const v3, -0xcdcdce

    const-string v4, "colorFont_arab"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorArabic:I

    .line 858
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "colorFont_Perevod"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorPerevod:I

    .line 859
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "colorFont_Tafsir"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->colorTranscript:I

    .line 861
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_arab"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v0, v3

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalArabic:F

    .line 862
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "sizeInterval_Perevod"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalPerevod:F

    .line 863
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "sizeInterval_Tafsir"

    const/16 v4, 0xd

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->intervalTranscript:F

    .line 866
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v4, "ChooseFont_Arab"

    invoke-static {v0, v2, v4, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 868
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v2, v2, 0x5

    invoke-static {v0, v2}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->rzmArabicQuran:I

    .line 869
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 870
    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->isLongAlifFont(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->isAlifLong:Z

    .line 871
    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->resKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v2, v0}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->idFontTL:I

    .line 873
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ChooseFont_Perevod"

    const/4 v4, 0x0

    invoke-static {v0, v2, v3, v4}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    .line 874
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_23:Ljava/lang/String;

    const-string v4, "ChooseFont_Tafsir"

    invoke-static {v0, v2, v4, v3}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->shriftTranscript:Landroid/graphics/Typeface;

    .line 876
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "AudioPackNum"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->audioPackNum:I

    return-void
.end method
