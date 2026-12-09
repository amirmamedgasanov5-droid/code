.class public Ling/galgaev/quran/activity/Krepost_UserContentActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Krepost_UserContentActivity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final IC_SHOW_STARS_OFF:I = 0x1080075

.field private static final IC_SHOW_STARS_ON:I = 0x1080074

.field public static final PREF_ADD_DUA:Ljava/lang/String; = "pref_addua"

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field chetkiPage:[I

.field private coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field curentPagePos:I

.field private fabs:Ling/galgaev/quran/common/FABS_Common;

.field fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field glavi:[Ljava/lang/String;

.field imenaResKreposti:[Ljava/lang/String;

.field private isMovingDetectCount:I

.field private isShowOnlyStars:Z

.field private krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private menu:Landroid/view/Menu;

.field playerPanel:Landroid/widget/RelativeLayout;

.field propuskTochChangeFontSize:I

.field sPref:Landroid/content/SharedPreferences;

.field shareAzkarBuild:Ljava/lang/StringBuilder;

.field starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

.field start_X:F

.field start_Y:F

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

.field vibrator:Landroid/os/Vibrator;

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

    const/4 v4, 0x2

    const-string v5, "\u0422\u0440\u0430\u043d\u0441\u043b."

    aput-object v5, v1, v4

    .line 45
    sput-object v1, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431\u0441\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    const-string v1, "\u0422\u0440\u0430\u043d\u0441\u043b\u0438\u0442\u0435\u0440\u0430\u0301\u0446\u0438\u044f"

    aput-object v1, v0, v4

    .line 46
    sput-object v0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 40
    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private crutimDownActions()V
    .locals 1

    .line 403
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollShow()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 1

    .line 396
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollClose()V

    return-void
.end method

.method private fontSizeChange(F)V
    .locals 0

    return-void
.end method

.method private refreshAdapterData()V
    .locals 2

    .line 271
    new-instance v0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    .line 272
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 275
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    if-nez v0, :cond_0

    .line 276
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->curentPagePos:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_0
    return-void
.end method

.method private savePagerPosition(I)V
    .locals 2

    .line 409
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "start_page_pos"

    .line 410
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 411
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private setupStandartPager()V
    .locals 3

    .line 136
    new-instance v0, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    const v0, 0x7f0900be

    .line 137
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 138
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 139
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->curentPagePos:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 140
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/ToxicBakery/viewpager/transforms/RotateUpTransformer;

    invoke-direct {v1}, Lcom/ToxicBakery/viewpager/transforms/RotateUpTransformer;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroidx/viewpager/widget/ViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 143
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ling/galgaev/quran/activity/Krepost_UserContentActivity$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity$1;-><init>(Ling/galgaev/quran/activity/Krepost_UserContentActivity;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private shareApp()V
    .locals 0

    .line 267
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    return-void
.end method

.method private shareAskar()V
    .locals 3

    .line 288
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 290
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    .line 291
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getShareTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\u25e2"

    .line 292
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 293
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0410\u0437\u043a\u0430\u0440"

    const-string v2, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f - \u0410\u0437\u043a\u0430\u0440"

    .line 294
    invoke-static {p0, v1, v0, v2}, Ling/galgaev/quran/common/SharingCommon;->share(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 433
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->y:F

    .line 434
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->x:F

    .line 435
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 436
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_5

    .line 440
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v1, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 455
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->start_Y:F

    iget v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->y:F

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->start_X:F

    iget v5, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->x:F

    invoke-static {p1, v0, v1, v5}, Ling/galgaev/quran/common/FingerDirection;->get(FFFF)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 460
    sget-object v0, Ling/galgaev/quran/activity/Krepost_UserContentActivity$2;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    invoke-virtual {p1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/high16 v0, 0x42480000    # 50.0f

    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_2

    goto :goto_0

    .line 463
    :cond_1
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->start_Y:F

    sub-float/2addr p1, v0

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->y:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 464
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->crutimUpActions()V

    .line 467
    :cond_2
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->start_Y:F

    add-float/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->y:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_8

    .line 468
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->crutimDownActions()V

    goto :goto_0

    .line 477
    :cond_3
    iput v4, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isMovingDetectCount:I

    goto :goto_0

    .line 449
    :cond_4
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->y:F

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->start_Y:F

    .line 450
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->x:F

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->start_X:F

    goto :goto_0

    :cond_5
    if-ne v1, v2, :cond_8

    .line 483
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isMovingDetectCount:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isMovingDetectCount:I

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6

    return v4

    .line 486
    :cond_6
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->propuskTochChangeFontSize:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->propuskTochChangeFontSize:I

    .line 487
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->propuskTochChangeFontSize:I

    if-le v1, v3, :cond_7

    .line 488
    iput v4, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->propuskTochChangeFontSize:I

    return v4

    :cond_7
    and-int/lit8 v1, v0, 0x8

    .line 493
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v0, v2, :cond_8

    const/4 v0, -0x1

    if-eq v1, v0, :cond_8

    .line 501
    :try_start_1
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fontSizeChange(F)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    const-string p1, "myLogs"

    const-string v0, ", IllegalArgumentException"

    .line 504
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return v4
.end method

.method public getShareTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;
    .locals 6

    .line 301
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 304
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 305
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 308
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f0903c3

    const-string v5, "\n \n"

    if-ne v3, v4, :cond_0

    .line 310
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2

    .line 311
    iget-object v3, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 314
    :cond_0
    iget-object v3, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 317
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 318
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getShareTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 322
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onBackPressed()V
    .locals 0

    .line 364
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 514
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 553
    :pswitch_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->shareAskar()V

    goto :goto_0

    .line 548
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto :goto_0

    .line 523
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 526
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    if-eqz v0, :cond_0

    .line 527
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarCorrectedNum(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const/4 p1, 0x0

    .line 529
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    .line 530
    new-instance p1, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    .line 531
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    goto :goto_0

    :cond_0
    move v0, p1

    .line 536
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/common/PrefStarsCommon;->addOrRemoveStar(I)V

    .line 538
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    if-eqz v0, :cond_2

    .line 539
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->refreshAdapterData()V

    .line 540
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_2
    :goto_0
    :pswitch_3
    return-void

    :pswitch_data_0
    .packed-switch 0x7f0900e6
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 69
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 73
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const-string v0, "vibrator"

    .line 75
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->vibrator:Landroid/os/Vibrator;

    const v0, 0x7f0c0078

    .line 77
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->setContentView(I)V

    const v0, 0x7f090003

    .line 79
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v0, 0x7f090329

    .line 81
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 82
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    const v0, 0x7f090218

    .line 84
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->playerPanel:Landroid/widget/RelativeLayout;

    .line 85
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->playerPanel:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    if-eqz p1, :cond_0

    const-string v0, "OnlyStars"

    .line 89
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 90
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    .line 93
    :cond_0
    new-instance p1, Ling/galgaev/quran/common/FABS_Common;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/FABS_Common;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    .line 95
    new-instance p1, Ling/galgaev/quran/common/ThemeFontsConfig;

    const-string v0, "pref_addua"

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    const/4 p1, 0x0

    .line 97
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->sPref:Landroid/content/SharedPreferences;

    const v2, 0x7f090064

    .line 99
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 100
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 102
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "fon_listmix"

    const-string v3, "back_24"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 105
    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v2, v1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    .line 107
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "page"

    .line 108
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->curentPagePos:I

    .line 110
    new-instance p1, Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 112
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335f8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->glavi:[Ljava/lang/String;

    .line 113
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335f9

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->chetkiPage:[I

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0337ae

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->imenaResKreposti:[Ljava/lang/String;

    .line 120
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->setupStandartPager()V

    .line 123
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 124
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->curentPagePos:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->savePagerPosition(I)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 172
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0007

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090140

    .line 174
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 175
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 177
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    if-eqz v1, :cond_0

    const v1, 0x1080074

    .line 178
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 182
    :cond_0
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->menu:Landroid/view/Menu;

    .line 183
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 0

    .line 389
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 6

    .line 190
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090144

    if-eq v0, v1, :cond_5

    const v1, 0x7f090148

    if-eq v0, v1, :cond_4

    const-string v1, "pref_addua"

    const-string v2, "otKogoPrishel"

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 230
    :pswitch_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 231
    const-class v3, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 232
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 233
    sget-object v1, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 234
    sget-object v1, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 235
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 194
    :pswitch_1
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    if-nez v0, :cond_0

    .line 195
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->savePagerPosition(I)V

    .line 197
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    .line 199
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    const v1, 0x1080075

    if-eqz v0, :cond_2

    .line 201
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0, v3}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarCorrectedNum(I)I

    move-result v0

    const/4 v2, -0x1

    const/16 v4, 0x96

    const/16 v5, 0x30

    if-ne v0, v2, :cond_1

    .line 203
    iput-boolean v3, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    .line 204
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const-string v2, "\u0423 \u0432\u0430\u0441 \u043d\u0435\u0442 \u0417\u0430\u043a\u043b\u0430\u0434\u043e\u043a"

    invoke-direct {v0, p0, v2, v5, v4}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 205
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    .line 208
    :cond_1
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const-string v1, "\u0422\u043e\u043b\u044c\u043a\u043e \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u044b\u0435 \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    invoke-direct {v0, p0, v1, v5, v4}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    const v0, 0x1080074

    .line 209
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    .line 213
    :cond_2
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 216
    :goto_0
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 218
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->refreshAdapterData()V

    goto :goto_1

    .line 241
    :pswitch_2
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "nightRead"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 242
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    .line 245
    :cond_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 246
    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 247
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 224
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->shareApp()V

    goto :goto_1

    .line 258
    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/activity/ReminderAll_List_Activity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 259
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->startActivity(Landroid/content/Intent;)V

    .line 263
    :goto_1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x7f09013f
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onPause()V
    .locals 1

    .line 379
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 381
    iget v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->curentPagePos:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->savePagerPosition(I)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 368
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 373
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "onSaveInstanceState"

    .line 281
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->isShowOnlyStars:Z

    const-string v1, "OnlyStars"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 283
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 6

    const-string v0, "start_page_pos"

    .line 328
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "fon_listmix"

    .line 331
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "ing.galgaev.quran"

    const-string v3, "drawable"

    const-string v4, "back_9"

    if-eqz v1, :cond_1

    .line 332
    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 333
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 334
    iget-object v5, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v5, v1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    :cond_1
    const/4 v1, 0x0

    const-string v5, "Group_Loading"

    .line 339
    invoke-interface {p1, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 343
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PREF_ADD_DUA onSharedPreferenceChanged  key = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "myLogs"

    invoke-static {v5, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 346
    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 347
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 348
    iget-object p2, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {p2, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    .line 352
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;->changeVISIBILITY()V

    .line 354
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 355
    iget-object p2, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostUserPageObjectAdapter;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 356
    iget-object p2, p0, Ling/galgaev/quran/activity/Krepost_UserContentActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
