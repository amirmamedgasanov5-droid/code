.class public Ling/galgaev/quran/adapters/QuranNaizustListAdapter;
.super Landroid/widget/BaseAdapter;
.source "QuranNaizustListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field public static NONE_SELECTED:I = -0x5a878788

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field public static SELECTED:I = 0x0

.field static final STRING_EMPTY:Ljava/lang/String; = ""

.field public static final STRING_TAB:Ljava/lang/String; = "    "

.field public static final UNDERSCORE:Ljava/lang/String; = "_"

.field private static ssilkaToch:Landroid/view/View$OnTouchListener;

.field public static ssilkaTochTL:Landroid/view/View$OnTouchListener;


# instance fields
.field private ArabVisibility:Ljava/lang/Boolean;

.field private Arabic:[Ljava/lang/String;

.field private final PNG:Ljava/lang/String;

.field private PerevodVisibility:Ljava/lang/Boolean;

.field public final QURAN_ZUBRI:Ljava/lang/String;

.field private RUS:[Ljava/lang/String;

.field private Trans:[Ljava/lang/String;

.field private TransVisibility:Ljava/lang/Boolean;

.field private arabInCentre:I

.field private ayaConterArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field private colorArabic:I

.field private colorNum:I

.field private colorPerevod:I

.field private colorTrans:I

.field ctx:Landroid/content/Context;

.field private dynamicTheme:Z

.field private intervalArabic:F

.field private intervalPerevod:F

.field private intervalTrans:F

.field private isEveryWord:Z

.field private isQFormat:Z

.field private mInflater:Landroid/view/LayoutInflater;

.field private nightRead:Z

.field private options:Landroid/graphics/BitmapFactory$Options;

.field private perevod:Ljava/lang/String;

.field private playAya:I

.field private pngVisibility:Ljava/lang/Boolean;

.field private podkrashivat_chitaemoe:Z

.field res:Landroid/content/res/Resources;

.field private final resInst:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmNum:I

.field private rzmPerevod:I

.field private rzmTrans:I

.field sPref:Landroid/content/SharedPreferences;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftNum:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTrans:Landroid/graphics/Typeface;

.field private sura:Ljava/lang/String;

.field private suraNum:I

.field private tFontID:Ljava/lang/Integer;

.field private tipNumShrift:I

.field private trans:Ljava/lang/String;

.field private final vaiFolder:Ljava/lang/String;

.field private final vaiFolderPNG:Ljava/lang/String;

.field words:Ling/galgaev/quran/common/WordByWordTahrir;

.field wordsMushafVer:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 341
    new-instance v0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$1;

    invoke-direct {v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$1;-><init>()V

    sput-object v0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    .line 376
    new-instance v0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$2;

    invoke-direct {v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$2;-><init>()V

    sput-object v0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ssilkaToch:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;I)V"
        }
    .end annotation

    .line 89
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const-string v0, "pref_Quran_Zubri"

    .line 62
    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->QURAN_ZUBRI:Ljava/lang/String;

    const/4 v1, -0x1

    .line 74
    iput v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->playAya:I

    const-string v1, ".png"

    .line 75
    iput-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->PNG:Ljava/lang/String;

    .line 91
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 92
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    .line 93
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ayaConterArray:Ljava/util/ArrayList;

    .line 94
    iput p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->suraNum:I

    .line 96
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->res:Landroid/content/res/Resources;

    const/4 p2, 0x0

    .line 98
    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 99
    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->vaiFolder:Ljava/lang/String;

    .line 100
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->vaiFolder:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/png/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->vaiFolderPNG:Ljava/lang/String;

    .line 102
    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 103
    new-instance p2, Ling/galgaev/quran/common/WordByWordTahrir;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->suraNum:I

    invoke-direct {p2, p1, v0, v1, v2}, Ling/galgaev/quran/common/WordByWordTahrir;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/view/LayoutInflater;I)V

    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    .line 104
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->zagruz()V

    .line 106
    invoke-virtual {p0, p3}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->getSuraFromResourcesToString(I)V

    .line 108
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    .line 109
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    sget-object p2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    iput-object p2, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    return-void
.end method

.method private adrPicString(I)Ljava/lang/String;
    .locals 2

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->vaiFolderPNG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->suraNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".png"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private ayaCor(I)I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private checkTransliteration()V
    .locals 6

    .line 562
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->PT_TRANSLITER_ENG:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->trans:Ljava/lang/String;

    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "dbx/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->trans:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 565
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 567
    iget-object v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->TransVisibility:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    .line 568
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->TransVisibility:Ljava/lang/Boolean;

    .line 570
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 571
    new-instance v1, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->trans:Ljava/lang/String;

    invoke-static {v4}, Ling/galgaev/quran/dialog/DialogMushaf;->isZipFile(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-direct {v1, v3, v0, v4}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 573
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://s757007813.onlinehome.us/txt/dbx/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->trans:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-virtual {v1, v0}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 574
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public static doInvert(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 7

    .line 595
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 596
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 598
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 599
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 600
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 602
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v4, 0x0

    .line 603
    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 605
    new-instance v5, Landroid/graphics/ColorMatrix;

    invoke-direct {v5}, Landroid/graphics/ColorMatrix;-><init>()V

    const/16 v6, 0x14

    new-array v6, v6, [F

    .line 606
    fill-array-data v6, :array_0

    invoke-virtual {v5, v6}, Landroid/graphics/ColorMatrix;->set([F)V

    .line 613
    invoke-virtual {v5, v3}, Landroid/graphics/ColorMatrix;->preConcat(Landroid/graphics/ColorMatrix;)V

    .line 615
    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v3, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 616
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 617
    invoke-virtual {v1, p0, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0

    nop

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x437f0000    # 255.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method static replaceHarf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "\u0631\u064e\u0670"

    const-string v1, "\u0631\u064e\u200c\u0670"

    .line 415
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0632\u064e\u0670"

    const-string v1, "\u0632\u064e\u200c\u0670"

    .line 416
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u062f\u064e\u0670"

    const-string v1, "\u062f\u064e\u200c\u0670"

    .line 417
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0630\u064e\u0670"

    const-string v1, "\u0630\u064e\u200c\u0670"

    .line 418
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0648\u064e\u0670"

    const-string v1, "\u0648\u064e\u200c\u0670"

    .line 419
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0631\u0651\u064e\u0670"

    const-string v1, "\u0631\u0651\u064e\u200b\u0670"

    .line 420
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0632\u0651\u064e\u0670"

    const-string v1, "\u0632\u0651\u064e\u200b\u0670"

    .line 421
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u062f\u0651\u064e\u0670"

    const-string v1, "\u062f\u0651\u064e\u200b\u0670"

    .line 422
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0630\u0651\u064e\u0670"

    const-string v1, "\u0630\u0651\u064e\u200b\u0670"

    .line 423
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0648\u0651\u064e\u0670"

    const-string v1, "\u0648\u0651\u064e\u200b\u0670"

    .line 424
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u064e\u0670"

    const-string v1, "\u064e\u0640\u0670"

    .line 425
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public changeVISIBILITY()V
    .locals 0

    .line 122
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->zagruz()V

    return-void
.end method

.method public convertSpToPixels(F)I
    .locals 2

    .line 579
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->res:Landroid/content/res/Resources;

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public getCount()I
    .locals 1

    .line 117
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->RUS:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 128
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getSuraFromResourcesToString(I)V
    .locals 3

    .line 460
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 466
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->perevod:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->RUS:[Ljava/lang/String;

    .line 468
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->TransVisibility:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 469
    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->trans:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->Trans:[Ljava/lang/String;

    .line 471
    :cond_0
    iget-boolean p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->isEveryWord:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 473
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sura:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 474
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->Arabic:[Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    const/4 p3, 0x0

    const/4 v0, 0x1

    if-nez p2, :cond_1

    .line 167
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00d9

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 169
    new-instance v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;

    invoke-direct {v1}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;-><init>()V

    const v2, 0x7f090348

    .line 171
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Counter:Landroid/widget/TextView;

    const v2, 0x7f09033e

    .line 172
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Number:Landroid/widget/TextView;

    const v2, 0x7f090185

    .line 175
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    const v2, 0x7f09033a

    .line 178
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    const v2, 0x7f0901a8

    .line 182
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/nex3z/flowlayout/FlowLayout;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    .line 184
    iget v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->arabInCentre:I

    if-ne v2, v0, :cond_0

    .line 185
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    const/high16 v3, -0x10000

    invoke-virtual {v2, v3}, Lcom/nex3z/flowlayout/FlowLayout;->setChildSpacing(I)V

    .line 187
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {v2}, Lcom/mta/tehreer/widget/TLabel;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v3, 0xb

    .line 188
    invoke-virtual {v2, v3, p3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v3, 0xe

    .line 189
    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 190
    iget-object v3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Lcom/mta/tehreer/widget/TLabel;->setGravity(I)V

    .line 191
    iget-object v3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    invoke-virtual {v3, v2}, Lcom/mta/tehreer/widget/TLabel;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    :cond_0
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorArabic:I

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 203
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 204
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    iget-object v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->tFontID:Ljava/lang/Integer;

    invoke-static {v3}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 205
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->intervalArabic:F

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setExtraLineSpacing(F)V

    .line 206
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    sget-object v3, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v2, 0x7f09036d

    .line 217
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    .line 218
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorTrans:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmTrans:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 220
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    iget-object v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftTrans:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 221
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->intervalTrans:F

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const v2, 0x7f09035e

    .line 224
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    .line 225
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorPerevod:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 228
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmPerevod:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 229
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    iget-object v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 230
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    iget v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->intervalPerevod:F

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 232
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 234
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;

    .line 240
    :goto_0
    iget v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->playAya:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    sub-int/2addr v2, v0

    if-ne p1, v2, :cond_2

    goto :goto_1

    .line 242
    :cond_2
    sget v2, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->NONE_SELECTED:I

    invoke-virtual {p2, v2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_2

    .line 241
    :cond_3
    :goto_1
    sget v2, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->SELECTED:I

    invoke-virtual {p2, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 249
    :goto_2
    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ayaConterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v2

    const-string v3, ""

    const/16 v4, 0x8

    if-lez v2, :cond_5

    .line 252
    iget-object v5, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Counter:Landroid/widget/TextView;

    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setVisibility(I)V

    const p3, 0x1869f

    if-lt v2, p3, :cond_4

    .line 254
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Counter:Landroid/widget/TextView;

    const-string v2, "\u221e"

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 256
    :cond_4
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Counter:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 258
    :cond_5
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Counter:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 267
    :goto_3
    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->pngVisibility:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_7

    add-int/lit8 p3, p1, 0x1

    .line 268
    invoke-direct {p0, p3}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->adrPicString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    invoke-static {p3, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_7

    .line 271
    iget-boolean v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->nightRead:Z

    if-eqz v2, :cond_6

    .line 272
    invoke-static {p3}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->doInvert(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 274
    :cond_6
    iget-object v2, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_pic:Landroid/widget/ImageView;

    invoke-virtual {v2, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 280
    :cond_7
    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ArabVisibility:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_c

    .line 281
    iget-boolean p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->isEveryWord:Z

    if-eqz p3, :cond_a

    .line 283
    iget p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->wordsMushafVer:I

    const/4 v2, 0x2

    if-eq p3, v2, :cond_9

    if-ne p3, v0, :cond_8

    goto :goto_4

    :cond_8
    const/4 v0, 0x3

    if-ne p3, v0, :cond_c

    .line 286
    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    iget-object v0, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->wordFrame:Lcom/nex3z/flowlayout/FlowLayout;

    add-int/lit8 v2, p1, 0x1

    iget v5, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->suraNum:I

    invoke-virtual {p3, v0, v2, v5}, Ling/galgaev/quran/common/WordByWordTahrir;->setWords(Lcom/nex3z/flowlayout/FlowLayout;II)V

    goto :goto_6

    .line 284
    :cond_9
    :goto_4
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    add-int/lit8 v2, p1, 0x1

    iget v5, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->suraNum:I

    invoke-virtual {v0, v2, v5}, Ling/galgaev/quran/common/WordByWordTahrir;->collectSpanAya(II)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    goto :goto_6

    .line 290
    :cond_a
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ar_TL:Lcom/mta/tehreer/widget/TLabel;

    iget-boolean v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->isQFormat:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->Arabic:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->replaceHarf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_b
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->Arabic:[Ljava/lang/String;

    aget-object v0, v0, p1

    :goto_5
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 296
    :cond_c
    :goto_6
    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_d

    .line 297
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->RUS:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7

    .line 299
    :cond_d
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Ru:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 302
    :goto_7
    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->TransVisibility:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_e

    .line 303
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->Trans:[Ljava/lang/String;

    aget-object v0, v0, p1

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 305
    :cond_e
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Trans:Landroid/widget/TextView;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 307
    :goto_8
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Number:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ayaCor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object p3, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Counter:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ayaConterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 320
    iget-object p1, v1, Ling/galgaev/quran/adapters/QuranNaizustListAdapter$ViewHolder;->Aya_Number:Landroid/widget/TextView;

    iget-object p3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ayaConterArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-object p2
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

    .line 440
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ayaConterArray:Ljava/util/ArrayList;

    .line 441
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setPlayingAyaNow(I)V
    .locals 0

    .line 446
    iput p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->playAya:I

    return-void
.end method

.method public setWordIndx(II)V
    .locals 0

    .line 451
    iput p1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->playAya:I

    return-void
.end method

.method public zagruz()V
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "ListMix zagruz"

    .line 486
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 487
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "PNGVisibilityChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->pngVisibility:Ljava/lang/Boolean;

    .line 488
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "ArabVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ArabVisibility:Ljava/lang/Boolean;

    .line 489
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "TransVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->TransVisibility:Ljava/lang/Boolean;

    .line 490
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "PerevodVisibilityChb"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->PerevodVisibility:Ljava/lang/Boolean;

    .line 492
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ArabReshapeChb"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->isQFormat:Z

    .line 494
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ArabCentre"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->arabInCentre:I

    .line 497
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->podkrashivat_chitaemoe:Z

    .line 498
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "nightRead"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->nightRead:Z

    .line 500
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sura:Ljava/lang/String;

    .line 502
    invoke-direct {p0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->checkTransliteration()V

    .line 503
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->words:Ling/galgaev/quran/common/WordByWordTahrir;

    invoke-virtual {v0}, Ling/galgaev/quran/common/WordByWordTahrir;->zagruz()V

    .line 505
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Perevod"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->perevod:Ljava/lang/String;

    .line 511
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v3, 0x3

    const-string v4, "typeFont_Numerator"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->tipNumShrift:I

    .line 513
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "sizeFont_arab"

    const/16 v5, 0x1a

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmArabic:I

    .line 514
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v4, 0xf

    const-string v5, "sizeFont_Perevod"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmPerevod:I

    .line 515
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "sizeFont_Numerator"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmNum:I

    .line 516
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "sizeFont_Tafsir"

    const/16 v5, 0x11

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmTrans:I

    .line 518
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const v4, -0xcdcdce

    const-string v5, "colorFont_arab"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorArabic:I

    .line 519
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "colorFont_Perevod"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorPerevod:I

    .line 520
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "colorFont_Numerator"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorNum:I

    .line 521
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "colorFont_Tafsir"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->colorTrans:I

    .line 523
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const/16 v4, 0xa

    const-string v5, "sizeInterval_arab"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v5, 0x41200000    # 10.0f

    div-float/2addr v0, v5

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->intervalArabic:F

    .line 524
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v6, "sizeInterval_Perevod"

    invoke-interface {v0, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->intervalPerevod:F

    .line 525
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v6, "sizeInterval_Tafsir"

    invoke-interface {v0, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->intervalTrans:F

    .line 528
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v6, "ChooseFont_Arab"

    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->tFontID:Ljava/lang/Integer;

    .line 531
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v5, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {v0, v4, v6, v5}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftArabic:Landroid/graphics/Typeface;

    .line 532
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v5, 0x0

    const-string v6, "ChooseFont_Perevod"

    invoke-static {v0, v4, v6, v5}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    .line 533
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v6, "ChooseFont_Tafsir"

    invoke-static {v0, v4, v6, v5}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftTrans:Landroid/graphics/Typeface;

    .line 534
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->ctx:Landroid/content/Context;

    iget-object v4, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sPref:Landroid/content/SharedPreferences;

    sget-object v6, Ling/galgaev/quran/menu/MenuF_Fonts;->FONT_KEY_NUMERATOR:Ljava/lang/String;

    invoke-static {v0, v4, v6, v5}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftNum:Landroid/graphics/Typeface;

    .line 536
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "QuranNaizustAdapter Font "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    iput-boolean v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->isEveryWord:Z

    .line 540
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sura:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 541
    iput-boolean v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->isEveryWord:Z

    .line 542
    iput v2, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->wordsMushafVer:I

    .line 546
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sura:Ljava/lang/String;

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 547
    iput v1, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->wordsMushafVer:I

    goto :goto_0

    .line 548
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->sura:Ljava/lang/String;

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 549
    iput v3, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->wordsMushafVer:I

    .line 550
    iget v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmPerevod:I

    add-int/2addr v0, v1

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmPerevod:I

    .line 557
    :cond_1
    :goto_0
    iget v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmArabic:I

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->convertSpToPixels(F)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/QuranNaizustListAdapter;->rzmArabic:I

    return-void
.end method
