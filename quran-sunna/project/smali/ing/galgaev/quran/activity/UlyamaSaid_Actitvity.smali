.class public Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "UlyamaSaid_Actitvity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ling/galgaev/quran/intrface/DetectSwipeDirectionActivity;


# static fields
.field private static LOG_TAG:Ljava/lang/String; = "myLogs"

.field public static TXT_INX_EXTRA:Ljava/lang/String; = "txt_inx"


# instance fields
.field private arrPhrase:[Ljava/lang/String;

.field private flBaseBack:Landroid/widget/FrameLayout;

.field private gestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

.field inxTxt:I

.field private root:Landroid/widget/RelativeLayout;

.field private sPref:Landroid/content/SharedPreferences;

.field private tvUlyama:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->gestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->setNewText()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->sharePic()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;)Landroid/widget/TextView;
    .locals 0

    .line 41
    iget-object p0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->tvUlyama:Landroid/widget/TextView;

    return-object p0
.end method

.method private activityWindowParams()V
    .locals 4

    .line 198
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 199
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 200
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 201
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 206
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_0

    .line 207
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f0600f4

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 215
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 218
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 220
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->isLandScape()Z

    move-result v2

    const v3, 0x3f666666    # 0.9f

    int-to-float v0, v0

    mul-float v0, v0, v3

    float-to-int v0, v0

    const/4 v2, -0x2

    .line 229
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 230
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 234
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 236
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 239
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 v0, 0x1

    .line 242
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->setFinishOnTouchOutside(Z)V

    return-void
.end method

.method private static getRandomInt(I)I
    .locals 1

    .line 177
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 178
    invoke-virtual {v0, p0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    return p0
.end method

.method private setNewText()V
    .locals 2

    .line 136
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->arrPhrase:[Ljava/lang/String;

    array-length v1, v0

    invoke-static {v1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getRandomInt(I)I

    move-result v1

    aget-object v0, v0, v1

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    .line 137
    iget-object v1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->tvUlyama:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private sharePic()V
    .locals 4

    .line 167
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->root:Landroid/widget/RelativeLayout;

    .line 168
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 169
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 170
    invoke-virtual {v0, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const-string v0, "ulyama_share.png"

    .line 172
    invoke-static {p0, v1, v0}, Ling/galgaev/quran/common/SharingCommon;->sharePic(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public doubleTap()V
    .locals 0

    .line 153
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->sharePic()V

    return-void
.end method

.method public isLandScape()Z
    .locals 3

    const-string v0, "window"

    .line 248
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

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

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 185
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 67
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 69
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->activityWindowParams()V

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 73
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->TXT_INX_EXTRA:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->inxTxt:I

    const p1, 0x7f0c0107

    .line 75
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->setContentView(I)V

    const p1, 0x7f09026d

    .line 77
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->root:Landroid/widget/RelativeLayout;

    .line 79
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335db

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->arrPhrase:[Ljava/lang/String;

    const p1, 0x7f090355

    .line 83
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->tvUlyama:Landroid/widget/TextView;

    .line 84
    invoke-virtual {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 85
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->tvUlyama:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 86
    iget-object p1, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->tvUlyama:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const p1, 0x7f09017b

    .line 89
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 90
    new-instance v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$1;-><init>(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->setNewText()V

    .line 101
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->tvUlyama:Landroid/widget/TextView;

    new-instance v1, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity$2;-><init>(Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 54
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onDestroy"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 331
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther: onPause()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onRestart()V
    .locals 2

    .line 306
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onRestart()V

    .line 307
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther: onRestart()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 325
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 326
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onResume()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 300
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 301
    sget-object p1, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "ShowOther onSaveInstanceState"

    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    .line 267
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-+-+-+- ShowOther onSharedPreferenceChanged "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    invoke-static {p2}, Ling/galgaev/quran/activity/PrefFastFonts;->isLocalWorkPref(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "fon_listmix"

    .line 272
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0802a6

    .line 273
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->setGradientBack(I)V

    :cond_1
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 313
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 314
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther: onStart()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 337
    sget-object v0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ShowOther onSTOP()"

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public setGradientBack(I)V
    .locals 6

    .line 280
    invoke-static {p1}, Ling/galgaev/quran/activity/PrefColorChoose;->convertRGBtoHSV(I)[F

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x0

    .line 282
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

    .line 284
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 286
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    new-array v4, v4, [I

    aput v0, v4, v2

    aput p1, v4, v3

    invoke-direct {v1, v5, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v0, 0x425c0000    # 55.0f

    .line 289
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v0, -0x1000000

    .line 290
    invoke-virtual {v1, v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 292
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->flBaseBack:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 294
    iget-object v0, p0, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "fon_listmix"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public singleTap()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->sharePic()V

    return-void
.end method

.method public swipe()V
    .locals 0

    .line 143
    invoke-direct {p0}, Ling/galgaev/quran/activity/UlyamaSaid_Actitvity;->setNewText()V

    return-void
.end method
