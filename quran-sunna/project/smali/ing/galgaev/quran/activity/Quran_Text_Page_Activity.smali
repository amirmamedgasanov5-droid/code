.class public Ling/galgaev/quran/activity/Quran_Text_Page_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Quran_Text_Page_Activity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;


# static fields
.field public static final DIRECTION_TXT_PAGE:Ljava/lang/String; = "Quran_direction"

.field public static final MODE_TXT_PAGE:Ljava/lang/String; = "Quran_txt_mode"

.field public static final PAGE_NUM:Ljava/lang/String; = "page"

.field public static final PREF_TXT_PAGE:Ljava/lang/String; = "pref_txtpageQuran"

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field private appBar:Lcom/google/android/material/appbar/AppBarLayout;

.field collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

.field private coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field private digQPage:Ling/galgaev/quran/common/UtilsQPage;

.field isMovingDetectCount:I

.field private isQuranDirection:Z

.field private isTxtListMode:Z

.field private mTitle:Landroid/widget/TextView;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private nomerAya:I

.field private nomerSuri:I

.field private pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

.field private playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

.field prishol_Ot:Ljava/lang/String;

.field propuskTochChangeFontSize:I

.field sPref:Landroid/content/SharedPreferences;

.field start_X:F

.field start_Y:F

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0410\u0440\u0430\u0431."

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "\u0420\u0443\u0441."

    aput-object v4, v1, v3

    const-string v4, ""

    const/4 v5, 0x2

    aput-object v4, v1, v5

    .line 53
    sput-object v1, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431c\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440e\u0432o\u0434"

    aput-object v1, v0, v3

    aput-object v4, v0, v5

    .line 54
    sput-object v0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/Quran_Text_Page_Activity;)Landroid/widget/TextView;
    .locals 0

    .line 41
    iget-object p0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method private checkOnPageSuraAya(II)I
    .locals 1

    .line 356
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/UtilsQPage;->getPageNumBySuraAya(II)I

    move-result p1

    .line 357
    iget-boolean p2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    if-eqz p2, :cond_0

    .line 358
    iget-object p2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/common/UtilsQPage;->reverseNumPager(I)I

    move-result p1

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    :goto_0
    return p1
.end method

.method private crutimDownActions()V
    .locals 0

    return-void
.end method

.method private crutimUpActions()V
    .locals 0

    return-void
.end method

.method private fontSizeChange(F)V
    .locals 1

    .line 506
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->fontSizeTwoFingers(F)V

    return-void
.end method

.method private getPagePos(I)I
    .locals 1

    .line 217
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->reverseNumPager(I)I

    move-result p1

    :cond_0
    return p1
.end method

.method private getPagePos_OPEN(I)I
    .locals 1

    .line 210
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    if-nez v0, :cond_0

    .line 211
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->reverseNumPager(I)I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    :cond_0
    return p1
.end method

.method private refreshAdapterData(I)V
    .locals 3

    .line 323
    new-instance v0, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    invoke-direct {v0, p0, v1, v2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;-><init>(Landroid/content/Context;Ling/galgaev/quran/common/PlayQuran_ListMiX;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    .line 324
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->setMode(Z)V

    .line 325
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 326
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method private refreshAdapterLite()V
    .locals 3

    .line 347
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    .line 348
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    invoke-virtual {v1, v2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->setMode(Z)V

    .line 349
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->changeVISIBILITY()V

    .line 350
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-virtual {v1, v2}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 351
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method


# virtual methods
.method public audioBottom_Next(I)V
    .locals 0

    return-void
.end method

.method public audioBottom_Previous(I)V
    .locals 0

    return-void
.end method

.method public audioError(I)V
    .locals 0

    return-void
.end method

.method public audioNextStep(III)V
    .locals 3

    .line 369
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "verTXT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " playerPosSura "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " playerPosAya "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    invoke-direct {p0, p2, p3}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->checkOnPageSuraAya(II)I

    move-result p1

    .line 374
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-virtual {v0, p1, p2, p3}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->playingNow(III)V

    .line 383
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->appBar:Lcom/google/android/material/appbar/AppBarLayout;

    const/4 p2, 0x0

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Lcom/google/android/material/appbar/AppBarLayout;->setExpanded(ZZ)V

    return-void
.end method

.method public audioStop(II)V
    .locals 2

    .line 388
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->checkOnPageSuraAya(II)I

    move-result p2

    .line 389
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    const/4 v1, -0x1

    invoke-virtual {v0, p2, p1, v1}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;->playingNow(III)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 417
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->y:F

    .line 418
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->x:F

    .line 419
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 420
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_5

    .line 424
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v1, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 437
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->start_Y:F

    iget v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->y:F

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->start_X:F

    iget v5, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->x:F

    invoke-static {p1, v0, v1, v5}, Ling/galgaev/quran/common/FingerDirection;->get(FFFF)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 442
    sget-object v0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity$2;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    invoke-virtual {p1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/high16 v0, 0x42480000    # 50.0f

    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_2

    goto :goto_0

    .line 445
    :cond_1
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->start_Y:F

    sub-float/2addr p1, v0

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->y:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 446
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->crutimUpActions()V

    .line 449
    :cond_2
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->start_Y:F

    add-float/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->y:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_8

    .line 450
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->crutimDownActions()V

    goto :goto_0

    .line 459
    :cond_3
    iput v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isMovingDetectCount:I

    goto :goto_0

    .line 431
    :cond_4
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->y:F

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->start_Y:F

    .line 432
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->x:F

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->start_X:F

    goto :goto_0

    :cond_5
    if-ne v1, v2, :cond_8

    .line 465
    iget v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isMovingDetectCount:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isMovingDetectCount:I

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6

    return v4

    .line 468
    :cond_6
    iget v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->propuskTochChangeFontSize:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->propuskTochChangeFontSize:I

    .line 469
    iget v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->propuskTochChangeFontSize:I

    if-le v1, v3, :cond_7

    .line 470
    iput v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->propuskTochChangeFontSize:I

    return v4

    :cond_7
    and-int/lit8 v1, v0, 0x8

    .line 475
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v0, v2, :cond_8

    const/4 v0, -0x1

    if-eq v1, v0, :cond_8

    .line 482
    :try_start_1
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->fontSizeChange(F)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 485
    :catch_1
    sget-object p1, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    const-string v0, ", IllegalArgumentException"

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return v4
.end method

.method public getPageName(I)Ljava/lang/String;
    .locals 2

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "c\u0442\u0440. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getPagePos(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 98
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 100
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const p1, 0x7f0c00cb

    .line 103
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->setContentView(I)V

    const p1, 0x7f090045

    .line 105
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->appBar:Lcom/google/android/material/appbar/AppBarLayout;

    const p1, 0x7f0900bd

    .line 106
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    const p1, 0x7f090003

    .line 107
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const p1, 0x7f090329

    .line 108
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 109
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const v0, 0x7f09032b

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mTitle:Landroid/widget/TextView;

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 112
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_13:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 113
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mTitle:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 p1, 0x0

    const-string v0, "pref_txtpageQuran"

    .line 126
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Quran_direction"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    .line 130
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v2, -0x1

    const-string v3, "page"

    .line 131
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "otKogoPrishel"

    .line 132
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    .line 133
    iget-object v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    if-nez v4, :cond_0

    const-string v4, ""

    .line 134
    iput-object v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    .line 136
    :cond_0
    iget-object v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v5, "pref_QuranPapper"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 137
    iput-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    goto :goto_0

    .line 138
    :cond_1
    iget-object v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    const-string v5, "ing.galgaev.quran_preferences"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 139
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    .line 141
    :cond_2
    :goto_0
    new-instance v4, Ling/galgaev/quran/common/UtilsQPage;

    invoke-direct {v4, p0}, Ling/galgaev/quran/common/UtilsQPage;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    if-eq v3, v2, :cond_3

    .line 144
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    invoke-virtual {v0, v3}, Ling/galgaev/quran/common/UtilsQPage;->getStartSuraAyaOnPage(I)[I

    move-result-object v0

    .line 146
    aget p1, v0, p1

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerSuri:I

    .line 147
    aget p1, v0, v1

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerAya:I

    goto :goto_1

    :cond_3
    const-string p1, "nomerSuri"

    .line 149
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerSuri:I

    const-string p1, "nomerAya"

    .line 150
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerAya:I

    .line 154
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " OnCreate nomerSuri = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerSuri:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " nomerAya = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerAya:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    new-instance p1, Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->nomerAya:I

    invoke-direct {p1, p0, v0, v2, p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;-><init>(Landroid/app/Activity;IILing/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    .line 159
    new-instance p1, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->prishol_Ot:Ljava/lang/String;

    invoke-direct {p1, p0, v0, v2}, Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;-><init>(Landroid/content/Context;Ling/galgaev/quran/common/PlayQuran_ListMiX;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    const p1, 0x7f0900be

    .line 161
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 164
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->pageAdapter:Ling/galgaev/quran/adapters/QTxtPageObjectAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 165
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-direct {p0, v3}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getPagePos_OPEN(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 169
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v0, "fon_listmix"

    const-string v2, "back_24"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 170
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v2, "drawable"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v2, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 171
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    .line 175
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-virtual {p0, v3}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getPageName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setTitle(Ljava/lang/CharSequence;)V

    .line 178
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity$1;-><init>(Ling/galgaev/quran/activity/Quran_Text_Page_Activity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 201
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mTitle:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "c\u0442\u0440. "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    invoke-virtual {v2, v3}, Ling/galgaev/quran/common/UtilsQPage;->reverseNumPager(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Lcom/ToxicBakery/viewpager/transforms/CubeOutTransformer;

    invoke-direct {v0}, Lcom/ToxicBakery/viewpager/transforms/CubeOutTransformer;-><init>()V

    invoke-virtual {p1, v1, v0}, Landroidx/viewpager/widget/ViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 204
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 238
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0017

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090143

    .line 239
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    const v0, 0x7f09015e

    .line 240
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 241
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 0

    .line 80
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 14

    .line 248
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const-string v1, "pref_txtpageQuran"

    const-string v2, "otKogoPrishel"

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_1

    .line 293
    :sswitch_0
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    xor-int/2addr v0, v3

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    .line 294
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isTxtListMode:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 295
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->refreshAdapterLite()V

    goto/16 :goto_1

    .line 259
    :sswitch_1
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto/16 :goto_1

    .line 300
    :sswitch_2
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Quran_direction"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v3

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    .line 301
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 303
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->reverseNumPager(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    .line 308
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->isQuranDirection:Z

    if-nez v1, :cond_0

    .line 309
    new-instance v2, Ling/galgaev/quran/saview/VaiToast;

    const/16 v5, 0x11

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-string v4, "\u041b\u0438\u0441\u0442\u0430\u043d\u0438\u0435 \u043d\u0430\u043f\u0440\u0430\u0432\u043e (\u043f\u0440\u0438\u0432\u044b\u0447\u043d\u043e\u0435)"

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    goto :goto_0

    .line 311
    :cond_0
    new-instance v8, Ling/galgaev/quran/saview/VaiToast;

    const/16 v11, 0x11

    const/4 v12, 0x0

    const/4 v13, 0x1

    const-string v10, "\u041b\u0438\u0441\u0442\u0430\u043d\u0438\u0435 \u043d\u0430\u043b\u0435\u0432\u043e (\u041a\u043e\u0440\u0430\u043d)"

    move-object v9, p0

    invoke-direct/range {v8 .. v13}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    .line 313
    :goto_0
    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->refreshAdapterData(I)V

    goto :goto_1

    .line 265
    :sswitch_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 266
    const-class v3, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 267
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    sget-object v1, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 269
    sget-object v1, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 270
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 280
    :sswitch_4
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 281
    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 282
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 283
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->startActivity(Landroid/content/Intent;)V

    .line 318
    :goto_1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :sswitch_data_0
    .sparse-switch
        0x7f09013f -> :sswitch_4
        0x7f090141 -> :sswitch_3
        0x7f090143 -> :sswitch_2
        0x7f090148 -> :sswitch_1
        0x7f09015e -> :sswitch_0
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 0

    .line 86
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 91
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Krepost onSharedPreferenceChanged  key = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->refreshAdapterLite()V

    const-string v0, "fon_listmix"

    .line 337
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "back_24"

    .line 338
    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 339
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const-string v0, "drawable"

    const-string v1, "ing.galgaev.quran"

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 340
    iget-object p2, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {p2, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 68
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->bindServicePlayer()V

    .line 69
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->unBindService()V

    .line 75
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method reverseNumPager(I)I
    .locals 0

    add-int/lit16 p1, p1, -0x25d

    mul-int/lit8 p1, p1, -0x1

    return p1
.end method
