.class public Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "QuranGBookmarksRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field static ArabInCentre:I = 0x0

.field static ArabReshape:Ljava/lang/Boolean; = null

.field static ArabVisibility:Ljava/lang/Boolean; = null

.field static Arabic:[Ljava/lang/String; = null

.field static final CENTRE_POS:I = 0x1

.field static NomerSuri:Ljava/lang/String; = null

.field static NumeratorInCentre:I = 0x0

.field static final PACKAGENAME:Ljava/lang/String; = "ing.galgaev.quran"

.field static PerevodInCentre:I = 0x0

.field static PerevodVisibility:Ljava/lang/Boolean; = null

.field static final RES_ARRAY:Ljava/lang/String; = "array"

.field static final RIGHT_POS:I = 0x2

.field static RUS:[Ljava/lang/String; = null

.field static final TAFSIR:Ljava/lang/String;

.field static final TAG:Ljava/lang/String; = "myLogs"

.field static Tafsir:[Ljava/lang/String; = null

.field static TafsirInCentre:I = 0x0

.field static TafsirVisibility:Ljava/lang/Boolean; = null

.field private static backDrawId:I = 0x0

.field static bold_italicArabic:I = 0x0

.field static bold_italicNumerator:I = 0x0

.field static bold_italicPerevod:I = 0x0

.field static bold_italicTafsir:I = 0x0

.field private static bold_italic_ON:Z = false

.field static colorArabic:I = 0x0

.field private static colorDividerC:I = 0x0

.field private static colorDividerL:I = 0x0

.field private static colorDividerR:I = 0x0

.field static colorNum:I = 0x0

.field static colorPerevod:I = 0x0

.field static colorTafsir:I = 0x0

.field private static heightDivider:I = 0x0

.field private static idFontTL:I = 0x0

.field static intervalArabic:F = 0.0f

.field static intervalPerevod:F = 0.0f

.field static intervalTafsir:F = 0.0f

.field private static isAlifLong:Z = false

.field static isCrutimUp:Z = false

.field static nightRead:Z = false

.field static numeratorDigits:Ljava/lang/Boolean; = null

.field static perevod:Ljava/lang/String; = null

.field static pngVisibility:Ljava/lang/Boolean; = null

.field static podkrashivat_chitaemoe:Z = false

.field static res:Ling/galgaev/quran/common/KoranResInst; = null

.field static rzmArabic:I = 0x0

.field static rzmNum:I = 0x0

.field static rzmPerevod:I = 0x0

.field static rzmTafsir:I = 0x0

.field private static screenOn:Z = false

.field static shriftArabic:Landroid/graphics/Typeface; = null

.field static shriftNum:Landroid/graphics/Typeface; = null

.field static shriftPerevod:Landroid/graphics/Typeface; = null

.field static shriftTafsir:Landroid/graphics/Typeface; = null

.field static sura:Ljava/lang/String; = null

.field static final tKEY:Ljava/lang/String; = "tafsir_key"


# instance fields
.field private ayaConterArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

.field ctx:Landroid/content/Context;

.field private deti:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Stars_Child;",
            ">;"
        }
    .end annotation
.end field

.field lastAya:I

.field lastSura:I

.field private oneGroup:Ling/galgaev/quran/objects/Stars_Group;

.field final perevodVER:Ljava/lang/String;

.field quran:[Ljava/lang/String;

.field final suraVER:Ljava/lang/String;

.field final tKey:Ljava/lang/String;

.field tafsir:[Ljava/lang/String;

.field final tafsirVER:Ljava/lang/String;

.field tfRU:Landroid/graphics/Typeface;

.field translate:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 363
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->TAFSIR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/intrface/MyAdapterClickListner;Ling/galgaev/quran/objects/Stars_Group;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ling/galgaev/quran/intrface/MyAdapterClickListner;",
            "Ling/galgaev/quran/objects/Stars_Group;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 55
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->tafsirVER:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->perevodVER:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->suraVER:Ljava/lang/String;

    const-string v0, "tafsir_key"

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->tKey:Ljava/lang/String;

    const/4 v0, -0x5

    .line 121
    iput v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->lastSura:I

    iput v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->lastAya:I

    .line 66
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ctx:Landroid/content/Context;

    .line 67
    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->oneGroup:Ling/galgaev/quran/objects/Stars_Group;

    .line 68
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    .line 71
    iput-object p4, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ayaConterArray:Ljava/util/ArrayList;

    .line 73
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    sput-object p1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 74
    invoke-virtual {p3}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->deti:Ljava/util/List;

    return-void
.end method

.method static synthetic access$600()I
    .locals 1

    .line 41
    sget v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->idFontTL:I

    return v0
.end method

.method static synthetic access$700(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 0

    .line 41
    invoke-static {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->setTypeFace_Style(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    return-void
.end method

.method static synthetic access$800()Z
    .locals 1

    .line 41
    sget-boolean v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italic_ON:Z

    return v0
.end method

.method private static setTypeFace_Style(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 1

    .line 470
    sget-boolean v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italic_ON:Z

    if-eqz v0, :cond_0

    .line 471
    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 474
    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-void
.end method

.method public static zagruzPref(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "ListMix zagruz"

    .line 389
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const-string v2, "ScreenOnAlways"

    .line 390
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->screenOn:Z

    const-string v2, "TransVisibilityChb"

    .line 392
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->TafsirVisibility:Ljava/lang/Boolean;

    const/4 v2, 0x1

    const-string v3, "ArabVisibilityChb"

    .line 393
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ArabVisibility:Ljava/lang/Boolean;

    const-string v3, "PerevodVisibilityChb"

    .line 394
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    const-string v3, "PNGVisibilityChb"

    .line 395
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->pngVisibility:Ljava/lang/Boolean;

    const-string v3, "ArabReshapeChb"

    .line 396
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ArabReshape:Ljava/lang/Boolean;

    const-string v3, "fon_listmix"

    const-string v4, "back_24"

    .line 401
    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 402
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "drawable"

    const-string v6, "ing.galgaev.quran"

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    sput v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->backDrawId:I

    const-string v3, "Style_Number_Arabic"

    .line 405
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->numeratorDigits:Ljava/lang/Boolean;

    const-string v3, "Podkrashivat_za_chtecom"

    .line 408
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->podkrashivat_chitaemoe:Z

    const-string v3, "nightRead"

    .line 409
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->nightRead:Z

    .line 411
    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->sura:Ljava/lang/String;

    .line 412
    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Perevod"

    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->perevod:Ljava/lang/String;

    const-string v3, "colorDividerCentr"

    const v4, -0x1b1b1c

    .line 416
    invoke-interface {p1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorDividerC:I

    const v3, -0x1b1b20

    const-string v4, "colorDividerLeft"

    .line 417
    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    sput v4, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorDividerL:I

    const-string v4, "colorDividerRight"

    .line 418
    invoke-interface {p1, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorDividerR:I

    const-string v3, "heightDivider"

    .line 419
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    sput v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->heightDivider:I

    const-string v3, "Fonts_style_on_off"

    .line 423
    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    sput-boolean v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italic_ON:Z

    .line 425
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ListMix: bold_italic_ON "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v4, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italic_ON:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "typeFont_Arab"

    .line 427
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicArabic:I

    const-string v0, "typeFont_Tafsir"

    .line 428
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicTafsir:I

    const-string v0, "typeFont_Perevod"

    .line 429
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicPerevod:I

    const/4 v0, 0x3

    const-string v2, "typeFont_Numerator"

    .line 430
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->bold_italicNumerator:I

    const-string v2, "sizeFont_arab"

    const/16 v3, 0x12

    .line 432
    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmArabic:I

    .line 433
    sget v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmArabic:I

    add-int/2addr v2, v0

    invoke-static {p0, v2}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmArabic:I

    const/16 v0, 0xf

    const-string v2, "sizeFont_Perevod"

    .line 435
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmPerevod:I

    const-string v2, "sizeFont_Tafsir"

    const/16 v3, 0x10

    .line 436
    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    sput v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmTafsir:I

    const-string v2, "sizeFont_Numerator"

    .line 437
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->rzmNum:I

    const-string v0, "ArabCentre"

    .line 439
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ArabInCentre:I

    const-string v0, "TransCentre"

    .line 440
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->TafsirInCentre:I

    const-string v0, "PerevodCentre"

    .line 441
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->PerevodInCentre:I

    const-string v0, "NumeratorCentre"

    .line 442
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->NumeratorInCentre:I

    const v0, -0xcdcdce

    const-string v1, "colorFont_arab"

    .line 444
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorArabic:I

    const-string v1, "colorFont_Perevod"

    .line 445
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorPerevod:I

    const-string v1, "colorFont_Tafsir"

    .line 446
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorTafsir:I

    const-string v1, "colorFont_Numerator"

    .line 447
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->colorNum:I

    const-string v0, "sizeInterval_arab"

    const/16 v1, 0xe

    .line 451
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->intervalArabic:F

    const/16 v0, 0xa

    const-string v2, "sizeInterval_Perevod"

    .line 452
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    sput v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->intervalPerevod:F

    const-string v2, "sizeInterval_Tafsir"

    .line 453
    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->intervalTafsir:F

    .line 456
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    const-string v1, "ChooseFont_Arab"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 457
    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->isLongAlifFont(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->isAlifLong:Z

    .line 458
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2, v0}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    sput v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->idFontTL:I

    .line 461
    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {p0, p1, v1, v0}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftArabic:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    const-string v1, "ChooseFont_Perevod"

    .line 462
    invoke-static {p0, p1, v1, v0}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    sput-object v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    const-string v1, "ChooseFont_Tafsir"

    .line 463
    invoke-static {p0, p1, v1, v0}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    sput-object v1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftTafsir:Landroid/graphics/Typeface;

    .line 464
    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->FONT_KEY_NUMERATOR:Ljava/lang/String;

    invoke-static {p0, p1, v1, v0}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->shriftNum:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 173
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->deti:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 41
    check-cast p1, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;I)V
    .locals 5

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ayaConterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const-string v1, ""

    const/16 v2, 0x8

    if-lez v0, :cond_1

    .line 130
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$000(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const v3, 0x1869f

    if-lt v0, v3, :cond_0

    .line 132
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$000(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    const-string v3, "\u221e"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 134
    :cond_0
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$000(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 136
    :cond_1
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$000(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 139
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->deti:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Stars_Child;

    .line 141
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result v3

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v0, v3, v4}, Ling/galgaev/quran/common/KoranResInst;->setSura_AyaPos(II)V

    .line 143
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 147
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Lcom/mta/tehreer/widget/TLabel;

    move-result-object v0

    sget-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    sget-boolean v4, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->isAlifLong:Z

    invoke-virtual {v3, v4}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 149
    :cond_2
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 150
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :cond_3
    sget-object v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->TafsirVisibility:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 153
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$400(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v3, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getStringTAFSIR()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    :cond_4
    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getComment()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 156
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$500(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 158
    :cond_5
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;->access$500(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getComment()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;
    .locals 2

    .line 100
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00c7

    const/4 v1, 0x0

    .line 101
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 103
    sget p2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->backDrawId:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 105
    new-instance p2, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public refreshAdapter(Ling/galgaev/quran/objects/Stars_Group;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ling/galgaev/quran/objects/Stars_Group;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->oneGroup:Ling/galgaev/quran/objects/Stars_Group;

    .line 111
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->deti:Ljava/util/List;

    .line 113
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ayaConterArray:Ljava/util/ArrayList;

    .line 114
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setCounter(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->ayaConterArray:Ljava/util/ArrayList;

    return-void
.end method
