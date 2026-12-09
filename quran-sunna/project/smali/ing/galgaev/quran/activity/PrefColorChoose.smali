.class public Ling/galgaev/quran/activity/PrefColorChoose;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "PrefColorChoose.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# static fields
.field static final KEY_COLOR_CHANGE:Ljava/lang/String; = "newColorView"


# instance fields
.field colorPreview:Landroid/view/View;

.field defSaturation:F

.field hsvColor:[F

.field keyColor:Ljava/lang/String;

.field nowColor:I

.field private nowSaturation:F

.field private nowValue:F

.field sPref:Landroid/content/SharedPreferences;

.field saturationView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 20
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/16 v0, 0xb3

    .line 64
    iput v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->nowColor:I

    const v0, 0x3f59999a    # 0.85f

    .line 65
    iput v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->defSaturation:F

    .line 66
    iget v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->defSaturation:F

    iput v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->nowSaturation:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 67
    iput v1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->nowValue:F

    const/4 v2, 0x3

    new-array v2, v2, [F

    const/4 v3, 0x0

    const/high16 v4, 0x432e0000    # 174.0f

    aput v4, v2, v3

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v0, 0x2

    aput v1, v2, v0

    .line 69
    iput-object v2, p0, Ling/galgaev/quran/activity/PrefColorChoose;->hsvColor:[F

    return-void
.end method

.method public static convertRGBtoHSV(I)[F
    .locals 3

    .line 152
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 153
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 154
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const/4 v2, 0x3

    new-array v2, v2, [F

    .line 157
    invoke-static {v0, v1, p0, v2}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    return-object v2
.end method

.method public static loadBitmapFromView(Landroid/view/View;)Landroid/graphics/Bitmap;
    .locals 3

    .line 141
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 142
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 144
    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 29
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0026

    .line 30
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setContentView(I)V

    const/4 p1, 0x1

    .line 31
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setFinishOnTouchOutside(Z)V

    .line 33
    invoke-virtual {p0}, Ling/galgaev/quran/activity/PrefColorChoose;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    .line 34
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "newColorView"

    .line 35
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->keyColor:Ljava/lang/String;

    const/4 p1, 0x0

    .line 37
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->sPref:Landroid/content/SharedPreferences;

    const p1, 0x7f0903b0

    .line 42
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->colorPreview:Landroid/view/View;

    const p1, 0x7f0903b5

    .line 45
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->saturationView:Landroid/view/View;

    .line 46
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->saturationView:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 48
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->sPref:Landroid/content/SharedPreferences;

    iget-object v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->keyColor:Ljava/lang/String;

    const/high16 v1, -0x1000000

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->nowColor:I

    .line 49
    iget p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->nowColor:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setPreviewColorUI(I)V

    .line 50
    iget p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->nowColor:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setSaturationGradientUI(I)V

    const p1, 0x7f0903ae

    .line 53
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 54
    new-instance v0, Ling/galgaev/quran/activity/PrefColorChoose$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/PrefColorChoose$1;-><init>(Ling/galgaev/quran/activity/PrefColorChoose;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 75
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 76
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 77
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v2, 0x1

    if-eqz p2, :cond_1

    if-eq p2, v2, :cond_1

    const/4 v3, 0x2

    if-eq p2, v3, :cond_0

    const/4 p1, 0x5

    if-eq p2, p1, :cond_1

    const/4 p1, 0x6

    goto :goto_0

    .line 97
    :cond_0
    sget-object p2, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " X - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    div-int/2addr p2, v3

    const/4 p2, 0x0

    cmpl-float v3, v0, p2

    if-lez v3, :cond_1

    cmpl-float p2, v1, p2

    if-lez p2, :cond_1

    .line 120
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    int-to-float p2, p2

    cmpg-float p2, v0, p2

    if-gez p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    int-to-float p2, p2

    cmpg-float p2, v1, p2

    if-gez p2, :cond_1

    .line 122
    invoke-static {p1}, Ling/galgaev/quran/activity/PrefColorChoose;->loadBitmapFromView(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object p1

    float-to-int p2, v0

    float-to-int v0, v1

    .line 123
    invoke-virtual {p1, p2, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    .line 124
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setColorFromSaturationLine(I)V

    :cond_1
    :goto_0
    return v2
.end method

.method public saveToPref(I)V
    .locals 2

    .line 180
    invoke-static {p1}, Ling/galgaev/quran/activity/PrefColorChoose;->convertRGBtoHSV(I)[F

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->hsvColor:[F

    .line 181
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 182
    iget-object v1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->keyColor:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 183
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public setColorFromColorsLine(I)V
    .locals 0

    .line 173
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setSaturationGradientUI(I)V

    .line 174
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setPreviewColorUI(I)V

    .line 175
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->saveToPref(I)V

    return-void
.end method

.method public setColorFromSaturationLine(I)V
    .locals 0

    .line 169
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setPreviewColorUI(I)V

    .line 170
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->saveToPref(I)V

    return-void
.end method

.method public setPreviewColorUI(I)V
    .locals 1

    .line 189
    iget-object v0, p0, Ling/galgaev/quran/activity/PrefColorChoose;->colorPreview:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public setSaturationGradientUI(I)V
    .locals 5

    .line 193
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x3

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/high16 v4, -0x1000000

    aput v4, v2, v3

    const/4 v3, 0x1

    aput p1, v2, v3

    const/4 p1, 0x2

    const/4 v3, -0x1

    aput v3, v2, p1

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 197
    iget-object p1, p0, Ling/galgaev/quran/activity/PrefColorChoose;->saturationView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
