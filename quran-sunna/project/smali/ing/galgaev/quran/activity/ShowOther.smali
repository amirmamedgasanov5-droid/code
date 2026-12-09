.class public Ling/galgaev/quran/activity/ShowOther;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ShowOther.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field private static LOG_TAG:Ljava/lang/String; = "myLogs"

.field private static final REQUEST_EXTERNAL_STORAGE_RESULT:I = 0x3


# instance fields
.field private flBaseBack:Landroid/widget/FrameLayout;

.field private mViewPager:Ling/galgaev/quran/saview/SaViewPager;

.field nomerAya:I

.field nomerSuri:I

.field private pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

.field pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field pageNum:I

.field private prishol_Ot:Ljava/lang/String;

.field private sPref:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 263
    new-instance v0, Ling/galgaev/quran/activity/ShowOther$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/ShowOther$1;-><init>(Ling/galgaev/quran/activity/ShowOther;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-void
.end method

.method private activityWindowParams()V
    .locals 4

    .line 286
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 287
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 288
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 289
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 294
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_0

    .line 295
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f0600f4

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 303
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 306
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 308
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->isLandScape()Z

    move-result v2

    const v3, 0x3f666666    # 0.9f

    int-to-float v0, v0

    mul-float v0, v0, v3

    float-to-int v0, v0

    const/4 v2, -0x2

    .line 317
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 318
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 322
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 324
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 327
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 v0, 0x1

    .line 330
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->setFinishOnTouchOutside(Z)V

    return-void
.end method

.method private checkPermissonsAndPlay(I)V
    .locals 3

    .line 162
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 163
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 164
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->play(I)V

    goto :goto_0

    .line 166
    :cond_0
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 167
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v2, "\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043d\u0430 \u0437\u0430\u043f\u0438\u0441\u044c"

    invoke-static {p1, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    aput-object v0, p1, v1

    const/4 v0, 0x3

    .line 169
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/activity/ShowOther;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 172
    :cond_2
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->play(I)V

    :goto_0
    return-void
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

    .line 756
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->fontSizeTwoFingers(F)V

    return-void
.end method

.method private getTextFromAdapter()Ljava/lang/String;
    .locals 3

    .line 591
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 592
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]\n \n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 593
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->getShareText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private perviiPuskCheck()V
    .locals 3

    .line 344
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "perviipusk_4"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 346
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    .line 347
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 349
    invoke-static {v0}, Ling/galgaev/quran/activity/ShowOther;->setDefaultPrefsValue(Landroid/content/SharedPreferences$Editor;)V

    .line 351
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Constant;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Constant;->findBadSampleRate()V

    :cond_0
    return-void
.end method

.method private restartPagerAdapter()V
    .locals 2

    .line 420
    new-instance v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    .line 421
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/saview/SaViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 422
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/saview/SaViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public static setDefaultPrefsValue(Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    .line 357
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v1, "Choose_Quran_text"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const v0, -0x59595a

    const-string v1, "colorFont_arab"

    .line 360
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "colorFont_Perevod"

    .line 361
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "colorFont_Tafsir"

    .line 362
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "fon_listmix"

    const v1, -0xe8e8e9

    .line 363
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v0, "nightRead"

    const/4 v1, 0x1

    .line 364
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 374
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf;->MULTI_TEXTS_DEF:Ljava/lang/String;

    const-string v1, "Text_On_arr"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 375
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private sharePagePic()V
    .locals 4

    .line 599
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->getViewGroupTextContainer()Landroid/view/View;

    move-result-object v0

    .line 601
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 602
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 603
    invoke-virtual {v0, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const-string v0, "other_share.png"

    .line 605
    invoke-static {p0, v1, v0}, Ling/galgaev/quran/common/SharingCommon;->sharePic(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    return-void
.end method

.method private showBookmark()V
    .locals 3

    .line 242
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 243
    const-class v1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 244
    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 245
    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    add-int/lit8 v1, v1, 0x1

    const-string v2, "nomerAya"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 246
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->startActivity(Landroid/content/Intent;)V

    .line 248
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    return-void
.end method

.method private showPrefSettings()V
    .locals 3

    .line 254
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 255
    const-class v1, Ling/galgaev/quran/activity/Show_other_pref;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 256
    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 257
    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    add-int/lit8 v1, v1, 0x1

    const-string v2, "nomerAya"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 258
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private showQuranPagePopup(Landroid/app/Activity;[I)V
    .locals 4

    const-string v0, "layout_inflater"

    .line 468
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0c00af

    const/4 v2, 0x0

    .line 469
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 472
    new-instance v1, Landroid/widget/PopupWindow;

    invoke-direct {v1, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    const/4 p1, -0x2

    .line 474
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 475
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setHeight(I)V

    const/4 p1, 0x1

    .line 476
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    const/4 v2, 0x0

    .line 486
    aget v3, p2, v2

    add-int/2addr v3, v2

    aget p1, p2, p1

    add-int/2addr p1, v2

    invoke-virtual {v1, v0, v2, v3, p1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 488
    new-instance p1, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;

    invoke-direct {p1, p0, v1}, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$0RLyD20Ycm_oNUFa-2MBaqWdgdg;-><init>(Ling/galgaev/quran/activity/ShowOther;Landroid/widget/PopupWindow;)V

    const p2, 0x7f090179

    .line 513
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090184

    .line 514
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showSharePopup(Landroid/app/Activity;[I)V
    .locals 4

    const-string v0, "layout_inflater"

    .line 522
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x7f0c00b0

    const/4 v2, 0x0

    .line 523
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 526
    new-instance v1, Landroid/widget/PopupWindow;

    invoke-direct {v1, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 527
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    const/4 p1, -0x2

    .line 528
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 529
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setHeight(I)V

    const/4 p1, 0x1

    .line 530
    invoke-virtual {v1, p1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    const/4 v2, 0x0

    .line 540
    aget v3, p2, v2

    add-int/2addr v3, v2

    aget p1, p2, p1

    add-int/2addr p1, v2

    invoke-virtual {v1, v0, v2, v3, p1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 541
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {p1}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    .line 542
    new-instance p1, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$3J7PbTcLpRx5aYuYL9wYDkZ9YWs;

    invoke-direct {p1, p0, v1}, Ling/galgaev/quran/activity/-$$Lambda$ShowOther$3J7PbTcLpRx5aYuYL9wYDkZ9YWs;-><init>(Ling/galgaev/quran/activity/ShowOther;Landroid/widget/PopupWindow;)V

    const p2, 0x7f09017f

    .line 582
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090172

    .line 583
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f09017d

    .line 584
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090180

    .line 585
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090173

    .line 586
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f09017e

    .line 587
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public isLandScape()Z
    .locals 3

    const-string v0, "window"

    .line 402
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method

.method public synthetic lambda$showQuranPagePopup$0$ShowOther(Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 2

    .line 489
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {v0}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    .line 490
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    const v0, 0x7f090179

    if-eq p2, v0, :cond_1

    const v0, 0x7f090184

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 496
    :cond_0
    new-instance p2, Ling/galgaev/quran/common/UtilsQPage;

    invoke-direct {p2, p0}, Ling/galgaev/quran/common/UtilsQPage;-><init>(Landroid/content/Context;)V

    .line 498
    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    invoke-virtual {p2, v0, v1}, Ling/galgaev/quran/common/UtilsQPage;->getPageNumBySuraAya(II)I

    move-result v0

    .line 499
    invoke-virtual {p2, v0}, Ling/galgaev/quran/common/UtilsQPage;->reverseNumPager(I)I

    move-result p2

    .line 501
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 502
    const-class v1, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "page"

    .line 503
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 504
    iget-object p2, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    const-string v1, "otKogoPrishel"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 505
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 492
    :cond_1
    iget p2, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    invoke-static {p0, p2, v0}, Ling/galgaev/quran/Q_ListMiX;->showPapperPage(Landroid/content/Context;II)V

    .line 509
    :goto_0
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 510
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    return-void
.end method

.method public synthetic lambda$showSharePopup$1$ShowOther(Landroid/widget/PopupWindow;Landroid/view/View;)V
    .locals 2

    .line 543
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    const-string v0, "ing.galgaev.quran_preferences"

    const/4 v1, 0x1

    packed-switch p2, :pswitch_data_0

    packed-switch p2, :pswitch_data_1

    goto :goto_0

    .line 546
    :pswitch_0
    iget-object p2, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 547
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/MyApp;

    iget-object p2, p2, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    add-int/2addr v0, v1

    invoke-virtual {p2, v0, v1}, Ling/galgaev/quran/Q_ListMiX;->showDialogShareRange(II)V

    .line 549
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    goto :goto_0

    .line 567
    :pswitch_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->getTextFromAdapter()Ljava/lang/String;

    move-result-object p2

    const-string v0, "tema"

    const-string v1, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"

    invoke-static {p0, v0, p2, v1}, Ling/galgaev/quran/common/SharingCommon;->share(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 560
    :pswitch_2
    iget-object p2, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 561
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/MyApp;

    iget-object p2, p2, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    add-int/2addr v0, v1

    const/4 v1, 0x3

    invoke-virtual {p2, v0, v1}, Ling/galgaev/quran/Q_ListMiX;->showDialogShareRange(II)V

    .line 563
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    goto :goto_0

    .line 575
    :pswitch_3
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->sharePagePic()V

    goto :goto_0

    .line 553
    :pswitch_4
    iget-object p2, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 554
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/MyApp;

    iget-object p2, p2, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    add-int/2addr v0, v1

    const/4 v1, 0x2

    invoke-virtual {p2, v0, v1}, Ling/galgaev/quran/Q_ListMiX;->showDialogShareRange(II)V

    .line 556
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    goto :goto_0

    .line 571
    :pswitch_5
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->getTextFromAdapter()Ljava/lang/String;

    move-result-object p2

    const-string v0, "\u041a\u043e\u0440\u0430\u043d - \u0422\u0430\u0444\u0441\u0438\u0440"

    invoke-static {p0, v0, p2}, Ling/galgaev/quran/common/SharingCommon;->copy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    :goto_0
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f090172
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f09017d
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 2

    .line 631
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->stopReadingData()V

    .line 632
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 633
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onBackPressed()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 178
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {v0}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    .line 179
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x2

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 195
    :sswitch_0
    iget p1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    invoke-static {p0, p1, v0}, Ling/galgaev/quran/Q_ListMiX;->showRememberAya(Landroid/content/Context;II)V

    .line 196
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    goto :goto_0

    .line 218
    :sswitch_1
    iget p1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    invoke-static {p0, p1, v0}, Ling/galgaev/quran/Q_ListMiX;->showVisualAya(Landroid/content/Context;II)V

    .line 219
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    goto :goto_0

    .line 233
    :sswitch_2
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->showPrefSettings()V

    goto :goto_0

    :sswitch_3
    new-array v0, v1, [I

    .line 210
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 211
    invoke-direct {p0, p0, v0}, Ling/galgaev/quran/activity/ShowOther;->showSharePopup(Landroid/app/Activity;[I)V

    goto :goto_0

    :sswitch_4
    new-array v0, v1, [I

    .line 225
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 226
    invoke-direct {p0, p0, v0}, Ling/galgaev/quran/activity/ShowOther;->showQuranPagePopup(Landroid/app/Activity;[I)V

    goto :goto_0

    .line 182
    :sswitch_5
    iget p1, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->checkPermissonsAndPlay(I)V

    goto :goto_0

    .line 189
    :sswitch_6
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->showBookmark()V

    .line 190
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    goto :goto_0

    .line 201
    :sswitch_7
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    .line 202
    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/KoranResInst;->setAyaIndex(I)V

    .line 203
    iget v0, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {p1, v2}, Ling/galgaev/quran/common/KoranResInst;->getSurTitleOne_Perevod(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, v1, p1}, Ling/galgaev/quran/Q_ListMiX;->showAddReminder(Landroid/content/Context;IILjava/lang/String;)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090040 -> :sswitch_7
        0x7f0900d4 -> :sswitch_6
        0x7f0901df -> :sswitch_5
        0x7f090210 -> :sswitch_4
        0x7f0902ba -> :sswitch_3
        0x7f0902bd -> :sswitch_2
        0x7f0903bf -> :sswitch_1
        0x7f0903c4 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 75
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->activityWindowParams()V

    const p1, 0x7f0c00f2

    .line 81
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->setContentView(I)V

    .line 83
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    const-string v1, "nomerSuri"

    .line 85
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    const/4 v1, 0x0

    const-string v2, "nomerAya"

    .line 86
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    const-string v2, "otKogoPrishel"

    .line 88
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    .line 89
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, " "

    .line 90
    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->prishol_Ot:Ljava/lang/String;

    :cond_0
    const-string p1, "shower_pref"

    .line 93
    invoke-virtual {p0, p1, v1}, Ling/galgaev/quran/activity/ShowOther;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    .line 94
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->perviiPuskCheck()V

    .line 96
    new-instance p1, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerSuri:I

    invoke-direct {p1, p0, v1}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    const p1, 0x7f0900ef

    .line 98
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->flBaseBack:Landroid/widget/FrameLayout;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    const v1, -0xe8e8e9

    const-string v2, "fon_listmix"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 101
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->setGradientBack(I)V

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const p1, 0x7f090272

    .line 105
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/saview/SaViewPager;

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    .line 107
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOther;->pageAdapter:Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;

    invoke-virtual {p1, v1}, Ling/galgaev/quran/saview/SaViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 108
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOther;->nomerAya:I

    invoke-virtual {p1, v1}, Ling/galgaev/quran/saview/SaViewPager;->setCurrentItem(I)V

    .line 110
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    new-instance v1, Lcom/ToxicBakery/viewpager/transforms/BackgroundToForegroundTransformer;

    invoke-direct {v1}, Lcom/ToxicBakery/viewpager/transforms/BackgroundToForegroundTransformer;-><init>()V

    invoke-virtual {p1, v0, v1}, Ling/galgaev/quran/saview/SaViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 112
    iget-object p1, p0, Ling/galgaev/quran/activity/ShowOther;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/saview/SaViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 115
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object p1

    instance-of p1, p1, Ling/galgaev/quran/MyApp;

    const v0, 0x7f0902ba

    const v1, 0x7f0901df

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iget-object p1, p1, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-nez p1, :cond_1

    .line 117
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 119
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 121
    :cond_1
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    const p1, 0x7f090040

    .line 126
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900d4

    .line 127
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903c4

    .line 128
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0903bf

    .line 129
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090210

    .line 130
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0902bd

    .line 131
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 65
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onDestroy"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 69
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 645
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther: onPause()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 646
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 151
    aget p2, p3, p1

    if-nez p2, :cond_0

    .line 152
    iget p1, p0, Ling/galgaev/quran/activity/ShowOther;->pageNum:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->play(I)V

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u041d\u0435\u0442 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u043d\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0444\u0430\u0439\u043b\u0430, \u0410\u0443\u0434\u0438\u043e \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043e"

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 157
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method protected onRestart()V
    .locals 2

    .line 617
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onRestart()V

    .line 618
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther: onRestart()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 638
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 640
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onResume()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 611
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 612
    sget-object p1, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v0, "ShowOther onSaveInstanceState"

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    .line 428
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ShowOther onSharedPreferenceChanged "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    invoke-static {p2}, Ling/galgaev/quran/activity/PrefFastFonts;->isLocalWorkPref(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "fon_listmix"

    .line 433
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0802a6

    .line 434
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOther;->setGradientBack(I)V

    return-void

    .line 438
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOther;->restartPagerAdapter()V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 624
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 625
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther: onStart()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 651
    sget-object v0, Ling/galgaev/quran/activity/ShowOther;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onSTOP()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method play(I)V
    .locals 1

    .line 138
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/Q_ListMiX;->playAudio(I)V

    .line 141
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->finish()V

    return-void
.end method

.method public setGradientBack(I)V
    .locals 6

    .line 445
    invoke-static {p1}, Ling/galgaev/quran/activity/PrefColorChoose;->convertRGBtoHSV(I)[F

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x0

    .line 447
    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v3, 0x1

    aget v4, v0, v3

    aput v4, v1, v3

    const/4 v4, 0x2

    aget v0, v0, v4

    const v5, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v5

    aput v0, v1, v4

    .line 449
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 451
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v4, v4, [I

    aput v0, v4, v2

    aput p1, v4, v3

    invoke-direct {v1, v5, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v0, 0x425c0000    # 55.0f

    .line 454
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v0, -0x1000000

    .line 455
    invoke-virtual {v1, v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 458
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->flBaseBack:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 460
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOther;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fon_listmix"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method tozheRabotaet()V
    .locals 5

    const/4 v0, 0x1

    .line 381
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->setFinishOnTouchOutside(Z)V

    const v0, 0x7f0c00f2

    .line 382
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->setContentView(I)V

    .line 385
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 388
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->isLandScape()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 389
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v1, v1

    const-wide v3, 0x3fe6666666666666L    # 0.7

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0

    .line 391
    :cond_0
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v1, v1

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    :goto_0
    mul-double v1, v1, v3

    double-to-int v1, v1

    .line 395
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOther;->setContentView(I)V

    .line 398
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOther;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    return-void
.end method
