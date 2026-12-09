.class public Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "PapperAyaPageObjectAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;
    }
.end annotation


# static fields
.field static final IN_DIR:Ljava/lang/String; = "/"

.field private static isNightMode:Z = true

.field static vaiPNGdir:Ljava/lang/String;


# instance fields
.field private bitmapHeightAfterScaling:I

.field private final client:Lokhttp3/OkHttpClient;

.field private ctx:Landroid/content/Context;

.field private disHeight:I

.field private disWidth:I

.field private downloadWork:Landroid/widget/ProgressBar;

.field private fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field frameLayBack:Landroid/widget/FrameLayout;

.field private ivStranica:Landroid/widget/ImageView;

.field private leftPage:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

.field private mushaf_ver:I

.field private myRects:[Landroid/graphics/RectF;

.field rectHafsDB:Ling/galgaev/quran/database/DB_RectForHafsMushaf;

.field rectWarshDB:Ling/galgaev/quran/database/DB_RectForWarshMushaf;

.field res:Ling/galgaev/quran/common/KoranResInst;

.field private rightPage:Landroid/view/View;

.field sPref:Landroid/content/SharedPreferences;

.field private tvNum:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 145
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    .line 72
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->client:Lokhttp3/OkHttpClient;

    .line 146
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v0, "myLogs"

    const-string v1, "Papper Aya Page Object Adapter \u0421\u043e\u0437\u0434\u0430\u043d"

    .line 148
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const-string v1, "pref_QuranPapper"

    .line 150
    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 151
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 153
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const v1, 0x7f0900c0

    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/Q_PaperPage$Content;

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    .line 155
    invoke-direct {p0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->fileModel()V

    .line 157
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "night_mode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    sput-boolean p1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->isNightMode:Z

    .line 159
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 160
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 161
    invoke-virtual {p1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 162
    iget p1, v0, Landroid/graphics/Point;->x:I

    iput p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->disWidth:I

    .line 163
    iget p1, v0, Landroid/graphics/Point;->y:I

    iput p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->disHeight:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 58
    iget-object p0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 58
    sget-boolean v0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->isNightMode:Z

    return v0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I
    .locals 0

    .line 58
    iget p0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I
    .locals 0

    .line 58
    iget p0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->disWidth:I

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)I
    .locals 0

    .line 58
    iget p0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->disHeight:I

    return p0
.end method

.method static synthetic access$502(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;I)I
    .locals 0

    .line 58
    iput p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->bitmapHeightAfterScaling:I

    return p1
.end method

.method static synthetic access$600(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->selectPlayingAya(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$700(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->selectPlayingAyaOldHighlight(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 4

    .line 407
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 408
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 411
    iget-object p0, p0, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    .line 412
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "imageType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "myLogs"

    invoke-static {v2, p0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    if-gt v0, p2, :cond_0

    if-le v1, p1, :cond_1

    .line 420
    :cond_0
    div-int/lit8 v0, v0, 0x2

    .line 421
    div-int/lit8 v1, v1, 0x2

    .line 426
    :goto_0
    div-int v3, v0, p0

    if-le v3, p2, :cond_1

    div-int v3, v1, p0

    if-le v3, p1, :cond_1

    mul-int/lit8 p0, p0, 0x2

    goto :goto_0

    .line 432
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "calculateInSampleSize NOW = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method public static decodeSampledBitmapFromResource(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 3

    .line 373
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 374
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 375
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 376
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    const/4 v1, 0x0

    .line 380
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 383
    :try_start_1
    invoke-static {v0, p1, p2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p1

    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 p1, 0x0

    .line 386
    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 389
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    move-object v2, v1

    .line 394
    :goto_0
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    move-object p0, v2

    :goto_1
    return-object p0
.end method

.method private dobavit(I)V
    .locals 5

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "position "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit16 v0, p1, -0x25d

    mul-int/lit8 v0, v0, -0x1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 309
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->tvNum:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->fileExist(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 314
    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->inetCheck_download(II)V

    goto :goto_0

    .line 321
    :cond_0
    new-instance v2, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;

    iget-object v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ivStranica:Landroid/widget/ImageView;

    invoke-direct {v2, p0, v3, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;-><init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/widget/ImageView;I)V

    new-array p1, v1, [Ljava/lang/Integer;

    const/4 v1, 0x0

    .line 322
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, v1

    invoke-virtual {v2, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_0
    return-void
.end method

.method private fileExist(I)Z
    .locals 4

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 511
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const-string p1, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0444\u0430\u0439\u043b \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 514
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private fileModel()V
    .locals 3

    .line 167
    new-instance v0, Ling/galgaev/quran/download/MyFileChecker;

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "mushaf_ver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    .line 172
    iget v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    if-ne v0, v1, :cond_0

    .line 173
    new-instance v0, Ling/galgaev/quran/database/DB_RectForHafsMushaf;

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_RectForHafsMushaf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->rectHafsDB:Ling/galgaev/quran/database/DB_RectForHafsMushaf;

    goto :goto_0

    :cond_0
    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 175
    new-instance v0, Ling/galgaev/quran/database/DB_RectForWarshMushaf;

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_RectForWarshMushaf;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->rectWarshDB:Ling/galgaev/quran/database/DB_RectForWarshMushaf;

    .line 177
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->setMushafDirectory(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    .line 180
    new-instance v0, Ljava/io/File;

    sget-object v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    .line 182
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_2
    return-void
.end method

.method private inetCheck_download(II)V
    .locals 2

    .line 330
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 331
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 332
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 335
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 340
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->downloadWork:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 342
    invoke-static {p2}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object v0

    .line 343
    iget v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    invoke-static {v1, p2}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeUrlDownload(II)Ljava/lang/String;

    move-result-object v1

    .line 346
    :try_start_0
    invoke-direct {p0, v1, v0, p1, p2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->okHttp(Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 348
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 354
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$2;-><init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public static invertColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 10

    .line 476
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 481
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 482
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_0

    .line 488
    invoke-virtual {p0, v5, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v6

    .line 490
    invoke-static {v6}, Landroid/graphics/Color;->alpha(I)I

    move-result v7

    .line 492
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v8

    rsub-int v8, v8, 0xff

    .line 493
    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v9

    rsub-int v9, v9, 0xff

    .line 494
    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    rsub-int v6, v6, 0xff

    .line 496
    invoke-static {v7, v8, v9, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v0, v5, v4, v6}, Landroid/graphics/Bitmap;->setPixel(III)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private okHttp(Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->vaiPNGdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 523
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 524
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance v0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;

    invoke-direct {v0, p0, p2, p3, p4}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$3;-><init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Ljava/lang/String;II)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

.method private selectPlayingAya(Landroid/graphics/Bitmap;)V
    .locals 8

    .line 656
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 664
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x0

    .line 665
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 666
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 668
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 669
    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 670
    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 672
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 673
    iget-object v4, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    if-eqz v4, :cond_2

    .line 674
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 675
    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 676
    :goto_0
    iget-object v5, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    array-length v6, v5

    if-ge v1, v6, :cond_1

    .line 677
    aget-object v5, v5, v1

    iget v5, v5, Landroid/graphics/RectF;->top:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-nez v5, :cond_0

    iget-object v5, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v5, v5, v1

    iget v5, v5, Landroid/graphics/RectF;->left:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_0

    iget-object v5, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v5, v5, v1

    iget v5, v5, Landroid/graphics/RectF;->right:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_0

    iget-object v5, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v5, v5, v1

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    cmpl-float v5, v5, v6

    if-nez v5, :cond_0

    goto :goto_1

    .line 682
    :cond_0
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 683
    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 684
    iget-object v6, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v6, v6, v1

    sget-object v7, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 685
    sget-object v6, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 689
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 690
    invoke-virtual {v2, v4}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 691
    sget-object v1, Landroid/graphics/Path$FillType;->INVERSE_EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v2, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 692
    invoke-virtual {v0, v4, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 693
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 694
    invoke-virtual {v0, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    const/high16 p1, -0x5a000000

    .line 695
    invoke-virtual {v0, p1}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_2
    return-void
.end method

.method private selectPlayingAyaOldHighlight(Landroid/graphics/Bitmap;)V
    .locals 5

    .line 635
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 637
    new-instance p1, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 638
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, -0xbbbbbc

    .line 639
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v1, 0x1f

    .line 640
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 641
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    if-eqz v1, :cond_2

    .line 642
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 643
    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    const/4 v2, 0x0

    .line 644
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 645
    aget-object v3, v3, v2

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    iget-object v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v3, v3, v2

    iget v3, v3, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    iget-object v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v3, v3, v2

    iget v3, v3, Landroid/graphics/RectF;->right:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    iget-object v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v3, v3, v2

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_0

    goto :goto_1

    .line 648
    :cond_0
    iget-object v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    aget-object v3, v3, v2

    sget-object v4, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 650
    :cond_1
    invoke-virtual {v0, v1, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_2
    return-void
.end method

.method private setPageSide(I)V
    .locals 1

    .line 292
    rem-int/lit8 p1, p1, 0x2

    const/16 v0, 0x8

    if-nez p1, :cond_0

    .line 293
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->rightPage:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 295
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->leftPage:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public ChangeBackViewPagerLogic(I)V
    .locals 5

    .line 709
    sget-boolean p1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->isNightMode:Z

    if-eqz p1, :cond_0

    return-void

    .line 712
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v0, "fon_listmix"

    const-string v1, "back_30"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 713
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 715
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v0

    .line 717
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "framePage"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ling/galgaev/quran/Q_PaperPage$Content;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_1

    .line 719
    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 721
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ling/galgaev/quran/Q_PaperPage$Content;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_2

    .line 723
    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 725
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ling/galgaev/quran/Q_PaperPage$Content;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    .line 727
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    :cond_3
    return-void
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 205
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroid/widget/ScrollView;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    const/16 v0, 0x25c

    return v0
.end method

.method public getDisplayHeight()I
    .locals 1

    .line 103
    iget v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->disHeight:I

    return v0
.end method

.method public getImageHeight()I
    .locals 1

    .line 99
    iget v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->bitmapHeightAfterScaling:I

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 200
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 6

    .line 216
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 217
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    const v2, 0x7f0c00d2

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 221
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "myQuranPage"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v2, 0x7f090007

    .line 237
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    iput-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->frameLayBack:Landroid/widget/FrameLayout;

    const v2, 0x7f090194

    .line 239
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->leftPage:Landroid/view/View;

    const v2, 0x7f09025e

    .line 240
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->rightPage:Landroid/view/View;

    const v2, 0x7f09035c

    .line 241
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->tvNum:Landroid/widget/TextView;

    .line 243
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->setPageSide(I)V

    .line 245
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->frameLayBack:Landroid/widget/FrameLayout;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "framePage"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    const v2, 0x7f090178

    .line 247
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ivStranica:Landroid/widget/ImageView;

    .line 248
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ivStranica:Landroid/widget/ImageView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ivPage"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 251
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ivPage Tag = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ivStranica:Landroid/widget/ImageView;

    new-instance v3, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$1;

    invoke-direct {v3, p0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$1;-><init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f090215

    .line 270
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->downloadWork:Landroid/widget/ProgressBar;

    .line 271
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->downloadWork:Landroid/widget/ProgressBar;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "progressPage"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setTag(Ljava/lang/Object;)V

    .line 273
    sget-boolean v2, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->isNightMode:Z

    if-eqz v2, :cond_0

    .line 274
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->frameLayBack:Landroid/widget/FrameLayout;

    const v2, 0x7f0800ec

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_2

    .line 276
    :cond_0
    iget v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    const/4 v5, 0x6

    if-eq v3, v5, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    and-int/2addr v2, v3

    iget v3, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    const/4 v5, 0x4

    if-eq v3, v5, :cond_3

    const/4 v1, 0x1

    :cond_3
    and-int/2addr v1, v2

    if-eqz v1, :cond_4

    .line 277
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "fon_listmix"

    const-string v3, "back_30"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 278
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 279
    iget-object v2, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->frameLayBack:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 283
    :cond_4
    :goto_2
    invoke-direct {p0, p2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->dobavit(I)V

    .line 285
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public invert(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 7

    .line 437
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 438
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 440
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 441
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 442
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 444
    new-instance v3, Landroid/graphics/ColorMatrix;

    invoke-direct {v3}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v4, 0x0

    .line 445
    invoke-virtual {v3, v4}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 447
    new-instance v5, Landroid/graphics/ColorMatrix;

    invoke-direct {v5}, Landroid/graphics/ColorMatrix;-><init>()V

    const/16 v6, 0x14

    new-array v6, v6, [F

    .line 448
    fill-array-data v6, :array_0

    invoke-virtual {v5, v6}, Landroid/graphics/ColorMatrix;->set([F)V

    .line 463
    invoke-virtual {v5, v3}, Landroid/graphics/ColorMatrix;->preConcat(Landroid/graphics/ColorMatrix;)V

    .line 465
    new-instance v3, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v3, v5}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 466
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 468
    invoke-virtual {v1, p1, v4, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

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

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 210
    check-cast p2, Landroid/widget/ScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public kill_PrepareForGarbageCollector()V
    .locals 1

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 90
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 91
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 92
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->res:Ling/galgaev/quran/common/KoranResInst;

    .line 93
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    .line 94
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->frameLayBack:Landroid/widget/FrameLayout;

    .line 95
    iput-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->downloadWork:Landroid/widget/ProgressBar;

    return-void
.end method

.method public synthetic lambda$refreshPage$0$PapperAyaPageObjectAdapter(II)V
    .locals 3

    .line 558
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ivPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_PaperPage$Content;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 559
    new-instance v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;

    invoke-direct {v1, p0, v0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;-><init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;Landroid/widget/ImageView;I)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Integer;

    const/4 v0, 0x0

    .line 560
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v0

    invoke-virtual {v1, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter$BitmapWorkerTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 563
    :catch_0
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->notifyDataSetChanged()V

    :goto_0
    return-void
.end method

.method public notifyDataSetChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Krepost notifyDataSetChanged"

    .line 194
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public playingNow(III)[Landroid/graphics/RectF;
    .locals 7

    const/4 v0, 0x1

    new-array v1, v0, [Landroid/graphics/RectF;

    .line 109
    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, -0x1

    if-ne p3, v2, :cond_0

    return-object v1

    .line 113
    :cond_0
    iput-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    const/4 v1, 0x0

    .line 116
    iget v4, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->mushaf_ver:I

    if-ne v4, v0, :cond_1

    .line 117
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->rectHafsDB:Ling/galgaev/quran/database/DB_RectForHafsMushaf;

    invoke-virtual {v1, p1, p2, p3}, Ling/galgaev/quran/database/DB_RectForHafsMushaf;->getRectForAyah(III)Landroid/database/Cursor;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v5, 0x6

    if-ne v4, v5, :cond_2

    .line 119
    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->rectWarshDB:Ling/galgaev/quran/database/DB_RectForWarshMushaf;

    invoke-virtual {v1, p1, p2, p3}, Ling/galgaev/quran/database/DB_RectForWarshMushaf;->getRectForAyah(III)Landroid/database/Cursor;

    move-result-object v1

    :cond_2
    :goto_0
    if-eqz v1, :cond_4

    .line 123
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result p1

    if-lez p1, :cond_4

    .line 124
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result p1

    new-array p1, p1, [Landroid/graphics/RectF;

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    .line 125
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 127
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0414\u0430\u043d\u043d\u044b\u0435, rowid: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/2addr v2, v0

    .line 129
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    int-to-float p3, p3

    const/4 v4, 0x2

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x3

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x4

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {p2, p3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    aput-object p2, p1, v2

    .line 131
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-nez p1, :cond_3

    .line 132
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :cond_4
    if-eqz v1, :cond_5

    .line 135
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 139
    :cond_5
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->myRects:[Landroid/graphics/RectF;

    return-object p1
.end method

.method refreshPage(II)V
    .locals 2

    .line 556
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;

    invoke-direct {v1, p0, p1, p2}, Ling/galgaev/quran/adapters/-$$Lambda$PapperAyaPageObjectAdapter$p_6VgOCeQKDkaj6yH5zAelNmp_c;-><init>(Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;II)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public selectAudioAya(I)V
    .locals 3

    add-int/lit16 v0, p1, -0x25d

    mul-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, -0x1

    .line 702
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "selectAyaOnThePage = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->refreshPage(II)V

    return-void
.end method
