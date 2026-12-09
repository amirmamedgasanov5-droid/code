.class Lcom/example/android/common/view/SlidingTabStrip;
.super Landroid/widget/LinearLayout;
.source "SlidingTabStrip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;
    }
.end annotation


# static fields
.field private static final DEFAULT_BOTTOM_BORDER_COLOR_ALPHA:B = 0x26t

.field private static final DEFAULT_BOTTOM_BORDER_THICKNESS_DIPS:I = 0x0

.field private static final SELECTED_INDICATOR_THICKNESS_DIPS:I = 0x4


# instance fields
.field private final mBottomBorderPaint:Landroid/graphics/Paint;

.field private final mBottomBorderThickness:I

.field private mCustomTabColorizer:Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;

.field private final mDefaultTabColorizer:Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;

.field private final mSelectedIndicatorPaint:Landroid/graphics/Paint;

.field private final mSelectedIndicatorThickness:I

.field private mSelectedPosition:I

.field private mSelectionOffset:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/example/android/common/view/SlidingTabStrip;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    .line 54
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 55
    invoke-virtual {p0, p2}, Lcom/example/android/common/view/SlidingTabStrip;->setWillNotDraw(Z)V

    .line 57
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabStrip;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 59
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 60
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    const v4, 0x1010030

    invoke-virtual {v2, v4, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 61
    iget v2, v1, Landroid/util/TypedValue;->data:I

    const/16 v4, 0x26

    .line 63
    invoke-static {v2, v4}, Lcom/example/android/common/view/SlidingTabStrip;->setColorAlpha(IB)I

    move-result v2

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v4, 0x7f0401e6

    invoke-virtual {p1, v4, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 67
    iget p1, v1, Landroid/util/TypedValue;->data:I

    .line 69
    new-instance v1, Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;-><init>(Lcom/example/android/common/view/SlidingTabStrip$1;)V

    iput-object v1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mDefaultTabColorizer:Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;

    .line 70
    iget-object v1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mDefaultTabColorizer:Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;

    new-array v3, v3, [I

    aput p1, v3, p2

    invoke-virtual {v1, v3}, Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;->setIndicatorColors([I)V

    const/4 p1, 0x0

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 72
    iput p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mBottomBorderThickness:I

    .line 73
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    .line 74
    iget-object p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x40800000    # 4.0f

    mul-float v0, v0, p1

    float-to-int p1, v0

    .line 76
    iput p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedIndicatorThickness:I

    .line 77
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private static blendColors(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 152
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    .line 153
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    .line 154
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float p0, p0, p2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float p1, p1, v0

    add-float/2addr p0, p1

    float-to-int p1, v1

    float-to-int p2, v2

    float-to-int p0, p0

    .line 155
    invoke-static {p1, p2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static setColorAlpha(IB)I
    .locals 2

    .line 141
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/example/android/common/view/SlidingTabStrip;->getHeight()I

    move-result v1

    .line 101
    invoke-virtual/range {p0 .. p0}, Lcom/example/android/common/view/SlidingTabStrip;->getChildCount()I

    move-result v2

    .line 102
    iget-object v3, v0, Lcom/example/android/common/view/SlidingTabStrip;->mCustomTabColorizer:Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v3, v0, Lcom/example/android/common/view/SlidingTabStrip;->mDefaultTabColorizer:Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;

    :goto_0
    if-lez v2, :cond_3

    .line 108
    iget v2, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {v0, v2}, Lcom/example/android/common/view/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 109
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v4

    .line 110
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    .line 111
    iget v5, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedPosition:I

    invoke-interface {v3, v5}, Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;->getIndicatorColor(I)I

    move-result v5

    .line 113
    iget v6, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectionOffset:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_2

    iget v6, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual/range {p0 .. p0}, Lcom/example/android/common/view/SlidingTabStrip;->getChildCount()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ge v6, v7, :cond_2

    .line 114
    iget v6, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v6, v6, 0x1

    invoke-interface {v3, v6}, Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;->getIndicatorColor(I)I

    move-result v3

    if-eq v5, v3, :cond_1

    .line 116
    iget v6, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectionOffset:F

    invoke-static {v3, v5, v6}, Lcom/example/android/common/view/SlidingTabStrip;->blendColors(IIF)I

    move-result v3

    move v5, v3

    .line 120
    :cond_1
    iget v3, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Lcom/example/android/common/view/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 121
    iget v6, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectionOffset:F

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v7

    int-to-float v7, v7

    mul-float v6, v6, v7

    iget v7, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectionOffset:F

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v9, v8, v7

    int-to-float v4, v4

    mul-float v9, v9, v4

    add-float/2addr v6, v9

    float-to-int v4, v6

    .line 123
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    int-to-float v3, v3

    mul-float v7, v7, v3

    iget v3, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectionOffset:F

    sub-float/2addr v8, v3

    int-to-float v2, v2

    mul-float v8, v8, v2

    add-float/2addr v7, v8

    float-to-int v2, v7

    .line 127
    :cond_2
    iget-object v3, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v7, v4

    .line 129
    iget v3, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedIndicatorThickness:I

    sub-int v3, v1, v3

    int-to-float v8, v3

    int-to-float v9, v2

    int-to-float v10, v1

    iget-object v11, v0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    const/4 v13, 0x0

    .line 134
    iget v2, v0, Lcom/example/android/common/view/SlidingTabStrip;->mBottomBorderThickness:I

    sub-int v2, v1, v2

    int-to-float v14, v2

    invoke-virtual/range {p0 .. p0}, Lcom/example/android/common/view/SlidingTabStrip;->getWidth()I

    move-result v2

    int-to-float v15, v2

    int-to-float v1, v1

    iget-object v2, v0, Lcom/example/android/common/view/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move/from16 v16, v1

    move-object/from16 v17, v2

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method onViewPagerPageChanged(IF)V
    .locals 0

    .line 93
    iput p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectedPosition:I

    .line 94
    iput p2, p0, Lcom/example/android/common/view/SlidingTabStrip;->mSelectionOffset:F

    .line 95
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method setCustomTabColorizer(Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabStrip;->mCustomTabColorizer:Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;

    .line 82
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method varargs setSelectedIndicatorColors([I)V
    .locals 1

    const/4 v0, 0x0

    .line 87
    iput-object v0, p0, Lcom/example/android/common/view/SlidingTabStrip;->mCustomTabColorizer:Lcom/example/android/common/view/SlidingTabLayout$TabColorizer;

    .line 88
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabStrip;->mDefaultTabColorizer:Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;

    invoke-virtual {v0, p1}, Lcom/example/android/common/view/SlidingTabStrip$SimpleTabColorizer;->setIndicatorColors([I)V

    .line 89
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabStrip;->invalidate()V

    return-void
.end method
