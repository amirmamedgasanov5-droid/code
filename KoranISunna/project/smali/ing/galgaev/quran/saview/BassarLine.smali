.class public Ling/galgaev/quran/saview/BassarLine;
.super Landroid/view/View;
.source "BassarLine.java"


# instance fields
.field bmHeight:D

.field bmWidth:D

.field colors:[I

.field paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 31
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x7

    new-array p1, p1, [I

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 22
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x0

    aput v1, p1, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_1

    .line 23
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x1

    aput v1, p1, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_2

    .line 24
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x2

    aput v1, p1, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_3

    .line 25
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    aput v1, p1, v0

    new-array v1, v0, [F

    fill-array-data v1, :array_4

    .line 26
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x4

    aput v1, p1, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_5

    .line 27
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x5

    aput v1, p1, v3

    new-array v0, v0, [F

    fill-array-data v0, :array_6

    .line 28
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    const/4 v1, 0x6

    aput v0, p1, v1

    iput-object p1, p0, Ling/galgaev/quran/saview/BassarLine;->colors:[I

    const/4 p1, 0x0

    .line 32
    invoke-direct {p0, p1, v2}, Ling/galgaev/quran/saview/BassarLine;->init(Landroid/util/AttributeSet;I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x42700000    # 60.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x42f00000    # 120.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x43700000    # 240.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x43960000    # 300.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x43b40000    # 360.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x7

    new-array p1, p1, [I

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 22
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x0

    aput v1, p1, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_1

    .line 23
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x1

    aput v1, p1, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_2

    .line 24
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x2

    aput v1, p1, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_3

    .line 25
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    aput v1, p1, v0

    new-array v1, v0, [F

    fill-array-data v1, :array_4

    .line 26
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x4

    aput v1, p1, v3

    new-array v1, v0, [F

    fill-array-data v1, :array_5

    .line 27
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v3, 0x5

    aput v1, p1, v3

    new-array v0, v0, [F

    fill-array-data v0, :array_6

    .line 28
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    const/4 v1, 0x6

    aput v0, p1, v1

    iput-object p1, p0, Ling/galgaev/quran/saview/BassarLine;->colors:[I

    .line 37
    invoke-direct {p0, p2, v2}, Ling/galgaev/quran/saview/BassarLine;->init(Landroid/util/AttributeSet;I)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x42700000    # 60.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x42f00000    # 120.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x43700000    # 240.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x43960000    # 300.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x43b40000    # 360.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 41
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x7

    new-array p1, p1, [I

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 22
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x0

    aput v1, p1, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_1

    .line 23
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x1

    aput v1, p1, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_2

    .line 24
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x2

    aput v1, p1, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_3

    .line 25
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    aput v1, p1, v0

    new-array v1, v0, [F

    fill-array-data v1, :array_4

    .line 26
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x4

    aput v1, p1, v2

    new-array v1, v0, [F

    fill-array-data v1, :array_5

    .line 27
    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const/4 v2, 0x5

    aput v1, p1, v2

    new-array v0, v0, [F

    fill-array-data v0, :array_6

    .line 28
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    const/4 v1, 0x6

    aput v0, p1, v1

    iput-object p1, p0, Ling/galgaev/quran/saview/BassarLine;->colors:[I

    .line 42
    invoke-direct {p0, p2, p3}, Ling/galgaev/quran/saview/BassarLine;->init(Landroid/util/AttributeSet;I)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x42700000    # 60.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x42f00000    # 120.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x43340000    # 180.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x43700000    # 240.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x43960000    # 300.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_6
    .array-data 4
        0x43b40000    # 360.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private createShader()Landroid/graphics/Shader;
    .locals 9

    .line 56
    new-instance v8, Landroid/graphics/LinearGradient;

    invoke-virtual {p0}, Ling/galgaev/quran/saview/BassarLine;->getHeight()I

    move-result v0

    int-to-float v4, v0

    iget-object v5, p0, Ling/galgaev/quran/saview/BassarLine;->colors:[I

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v8
.end method

.method private getColorView(FFZ)V
    .locals 1

    const/4 p3, 0x0

    cmpl-float v0, p1, p3

    if-lez v0, :cond_0

    cmpl-float p3, p2, p3

    if-lez p3, :cond_0

    .line 106
    invoke-virtual {p0}, Ling/galgaev/quran/saview/BassarLine;->getWidth()I

    move-result p3

    int-to-float p3, p3

    cmpg-float p3, p1, p3

    if-gez p3, :cond_0

    invoke-virtual {p0}, Ling/galgaev/quran/saview/BassarLine;->getHeight()I

    move-result p3

    int-to-float p3, p3

    cmpg-float p3, p2, p3

    if-gez p3, :cond_0

    .line 107
    invoke-static {p0}, Ling/galgaev/quran/saview/BassarLine;->loadBitmapFromView(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object p3

    float-to-int p1, p1

    float-to-int p2, p2

    .line 108
    invoke-virtual {p3, p1, p2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    .line 109
    invoke-virtual {p0}, Ling/galgaev/quran/saview/BassarLine;->getContext()Landroid/content/Context;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/activity/PrefColorChoose;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/activity/PrefColorChoose;->setColorFromColorsLine(I)V

    :cond_0
    return-void
.end method

.method private init(Landroid/util/AttributeSet;I)V
    .locals 0

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ling/galgaev/quran/saview/BassarLine;->paint:Landroid/graphics/Paint;

    return-void
.end method

.method public static loadBitmapFromView(Landroid/view/View;)Landroid/graphics/Bitmap;
    .locals 3

    .line 123
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 124
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 126
    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 62
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 73
    iget-object v0, p0, Ling/galgaev/quran/saview/BassarLine;->paint:Landroid/graphics/Paint;

    invoke-direct {p0}, Ling/galgaev/quran/saview/BassarLine;->createShader()Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 74
    invoke-virtual {p0}, Ling/galgaev/quran/saview/BassarLine;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Ling/galgaev/quran/saview/BassarLine;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Ling/galgaev/quran/saview/BassarLine;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 84
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 85
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 87
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    if-eq p1, v2, :cond_0

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1

    goto :goto_0

    .line 95
    :cond_0
    invoke-direct {p0, v0, v1, v2}, Ling/galgaev/quran/saview/BassarLine;->getColorView(FFZ)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 91
    invoke-direct {p0, v0, v1, p1}, Ling/galgaev/quran/saview/BassarLine;->getColorView(FFZ)V

    :goto_0
    return v2
.end method
