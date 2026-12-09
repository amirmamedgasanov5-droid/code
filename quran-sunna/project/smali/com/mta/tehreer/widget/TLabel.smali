.class public Lcom/mta/tehreer/widget/TLabel;
.super Landroid/view/View;
.source "TLabel.java"


# instance fields
.field private mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

.field private mGravity:I

.field private mLayoutRect:Landroid/graphics/RectF;

.field private mNeedsTypesetter:Z

.field private mRenderer:Lcom/mta/tehreer/graphics/Renderer;

.field private mResolver:Lcom/mta/tehreer/layout/FrameResolver;

.field private mSpanned:Landroid/text/Spanned;

.field private mText:Ljava/lang/String;

.field private mTextHeight:I

.field private mTextWidth:I

.field private mTypesetter:Lcom/mta/tehreer/layout/Typesetter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 73
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 56
    new-instance v0, Lcom/mta/tehreer/graphics/Renderer;

    invoke-direct {v0}, Lcom/mta/tehreer/graphics/Renderer;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    .line 57
    new-instance v0, Lcom/mta/tehreer/layout/FrameResolver;

    invoke-direct {v0}, Lcom/mta/tehreer/layout/FrameResolver;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    const v0, 0x800033

    .line 59
    iput v0, p0, Lcom/mta/tehreer/widget/TLabel;->mGravity:I

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    .line 62
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    .line 63
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    .line 66
    iput v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextWidth:I

    .line 67
    iput v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextHeight:I

    .line 69
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/mta/tehreer/widget/TLabel;->mLayoutRect:Landroid/graphics/RectF;

    .line 70
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    .line 74
    invoke-direct {p0, p1, v0, v1}, Lcom/mta/tehreer/widget/TLabel;->setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 78
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    new-instance v0, Lcom/mta/tehreer/graphics/Renderer;

    invoke-direct {v0}, Lcom/mta/tehreer/graphics/Renderer;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    .line 57
    new-instance v0, Lcom/mta/tehreer/layout/FrameResolver;

    invoke-direct {v0}, Lcom/mta/tehreer/layout/FrameResolver;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    const v0, 0x800033

    .line 59
    iput v0, p0, Lcom/mta/tehreer/widget/TLabel;->mGravity:I

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    .line 62
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    .line 63
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    .line 66
    iput v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextWidth:I

    .line 67
    iput v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextHeight:I

    .line 69
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/mta/tehreer/widget/TLabel;->mLayoutRect:Landroid/graphics/RectF;

    .line 70
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    .line 79
    invoke-direct {p0, p1, p2, v1}, Lcom/mta/tehreer/widget/TLabel;->setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 83
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 56
    new-instance v0, Lcom/mta/tehreer/graphics/Renderer;

    invoke-direct {v0}, Lcom/mta/tehreer/graphics/Renderer;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    .line 57
    new-instance v0, Lcom/mta/tehreer/layout/FrameResolver;

    invoke-direct {v0}, Lcom/mta/tehreer/layout/FrameResolver;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    const v0, 0x800033

    .line 59
    iput v0, p0, Lcom/mta/tehreer/widget/TLabel;->mGravity:I

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    .line 62
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    .line 63
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    .line 66
    iput v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextWidth:I

    .line 67
    iput v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextHeight:I

    .line 69
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/mta/tehreer/widget/TLabel;->mLayoutRect:Landroid/graphics/RectF;

    .line 70
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/mta/tehreer/widget/TLabel;->setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private setTypeface(Ljava/lang/Object;)V
    .locals 0

    .line 445
    invoke-static {p1}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    return-void
.end method

.method private setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    if-eqz p2, :cond_0

    .line 89
    invoke-direct {p0, p1, p2, p3}, Lcom/mta/tehreer/widget/TLabel;->setupAttributes(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    :cond_0
    return-void
.end method

.method private setupAttributes(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 94
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lcom/mta/tehreer/R$styleable;->TLabel:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 98
    :try_start_0
    sget p2, Lcom/mta/tehreer/R$styleable;->TLabel_truncationMode:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    const/4 p3, 0x1

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    if-eq p2, p3, :cond_0

    move-object p2, v0

    goto :goto_0

    .line 104
    :cond_0
    sget-object p2, Lcom/mta/tehreer/layout/BreakMode;->CHARACTER:Lcom/mta/tehreer/layout/BreakMode;

    goto :goto_0

    .line 100
    :cond_1
    sget-object p2, Lcom/mta/tehreer/layout/BreakMode;->LINE:Lcom/mta/tehreer/layout/BreakMode;

    .line 109
    :goto_0
    sget v2, Lcom/mta/tehreer/R$styleable;->TLabel_truncationPlace:I

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    if-eq v2, p3, :cond_4

    const/4 p3, 0x2

    if-eq v2, p3, :cond_3

    const/4 p3, 0x3

    if-eq v2, p3, :cond_2

    goto :goto_1

    .line 119
    :cond_2
    sget-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->START:Lcom/mta/tehreer/layout/TruncationPlace;

    goto :goto_1

    .line 115
    :cond_3
    sget-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->MIDDLE:Lcom/mta/tehreer/layout/TruncationPlace;

    goto :goto_1

    .line 111
    :cond_4
    sget-object v0, Lcom/mta/tehreer/layout/TruncationPlace;->END:Lcom/mta/tehreer/layout/TruncationPlace;

    .line 123
    :goto_1
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_gravity:I

    const v2, 0x800033

    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setGravity(I)V

    .line 124
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_maxLines:I

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setMaxLines(I)V

    .line 125
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_extraLineSpacing:I

    const/4 v2, 0x0

    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setExtraLineSpacing(F)V

    .line 126
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_lineHeightMultiplier:I

    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setLineHeightMultiplier(F)V

    .line 127
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_shadowRadius:I

    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setShadowRadius(F)V

    .line 128
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_shadowDx:I

    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setShadowDx(F)V

    .line 129
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_shadowDy:I

    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setShadowDy(F)V

    .line 130
    sget p3, Lcom/mta/tehreer/R$styleable;->TLabel_shadowColor:I

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/mta/tehreer/widget/TLabel;->setShadowColor(I)V

    .line 131
    invoke-virtual {p0, p2}, Lcom/mta/tehreer/widget/TLabel;->setTruncationMode(Lcom/mta/tehreer/layout/BreakMode;)V

    .line 132
    invoke-virtual {p0, v0}, Lcom/mta/tehreer/widget/TLabel;->setTruncationPlace(Lcom/mta/tehreer/layout/TruncationPlace;)V

    .line 133
    sget p2, Lcom/mta/tehreer/R$styleable;->TLabel_textColor:I

    const/high16 p3, -0x1000000

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    .line 134
    sget p2, Lcom/mta/tehreer/R$styleable;->TLabel_textSize:I

    const/high16 p3, 0x41800000    # 16.0f

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    invoke-virtual {p0, p2}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 135
    sget p2, Lcom/mta/tehreer/R$styleable;->TLabel_typeface:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 136
    sget p2, Lcom/mta/tehreer/R$styleable;->TLabel_typeface:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Ljava/lang/Object;)V

    .line 139
    :cond_5
    sget p2, Lcom/mta/tehreer/R$styleable;->TLabel_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    .line 140
    instance-of p3, p2, Landroid/text/Spanned;

    if-eqz p3, :cond_6

    .line 141
    check-cast p2, Landroid/text/Spanned;

    invoke-virtual {p0, p2}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    goto :goto_2

    :cond_6
    if-eqz p2, :cond_7

    .line 143
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/mta/tehreer/widget/TLabel;->setText(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    :cond_7
    :goto_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 147
    throw p2
.end method

.method private updateFrame(FFFF)V
    .locals 4

    const/4 v0, 0x0

    .line 193
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    const/4 v0, 0x0

    .line 194
    iput v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTextWidth:I

    .line 195
    iput v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTextHeight:I

    .line 197
    iget-object v1, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    if-eqz v1, :cond_0

    .line 198
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 200
    iget-object v3, p0, Lcom/mta/tehreer/widget/TLabel;->mLayoutRect:Landroid/graphics/RectF;

    invoke-virtual {v3, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 202
    iget-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    iget-object p2, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/layout/FrameResolver;->setTypesetter(Lcom/mta/tehreer/layout/Typesetter;)V

    .line 203
    iget-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    iget-object p2, p0, Lcom/mta/tehreer/widget/TLabel;->mLayoutRect:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/layout/FrameResolver;->setFrameBounds(Landroid/graphics/RectF;)V

    .line 205
    iget-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    iget-object p2, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    invoke-virtual {p2}, Lcom/mta/tehreer/layout/Typesetter;->getSpanned()Landroid/text/Spanned;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Spanned;->length()I

    move-result p2

    invoke-virtual {p1, v0, p2}, Lcom/mta/tehreer/layout/FrameResolver;->createFrame(II)Lcom/mta/tehreer/layout/ComposedFrame;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    .line 207
    iget-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedFrame;->getWidth()F

    move-result p1

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextWidth:I

    .line 208
    iget-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedFrame;->getHeight()F

    move-result p1

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextHeight:I

    .line 210
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    .line 211
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Time taken to resolve frame: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr p1, v1

    long-to-double p1, p1

    const-wide v0, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, v0

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Tehreer"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private updateTypesetter()V
    .locals 6

    .line 216
    iget-boolean v0, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 220
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    .line 222
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 224
    iget-object v2, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 225
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getTypeface()Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 226
    iget-object v3, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 227
    new-instance v3, Lcom/mta/tehreer/layout/Typesetter;

    iget-object v4, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getTextSize()F

    move-result v5

    invoke-direct {v3, v4, v2, v5}, Lcom/mta/tehreer/layout/Typesetter;-><init>(Ljava/lang/String;Lcom/mta/tehreer/graphics/Typeface;F)V

    iput-object v3, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    goto :goto_0

    .line 229
    :cond_1
    iget-object v2, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    if-eqz v2, :cond_3

    .line 230
    invoke-interface {v2}, Landroid/text/Spanned;->length()I

    move-result v2

    if-lez v2, :cond_3

    .line 231
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 232
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getTypeface()Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v3

    .line 233
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getTextSize()F

    move-result v4

    if-eqz v3, :cond_2

    .line 236
    new-instance v5, Lcom/mta/tehreer/layout/style/TypefaceSpan;

    invoke-direct {v5, v3}, Lcom/mta/tehreer/layout/style/TypefaceSpan;-><init>(Lcom/mta/tehreer/graphics/Typeface;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    :cond_2
    new-instance v3, Lcom/mta/tehreer/layout/style/TypeSizeSpan;

    invoke-direct {v3, v4}, Lcom/mta/tehreer/layout/style/TypeSizeSpan;-><init>(F)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    new-instance v3, Lcom/mta/tehreer/layout/Typesetter;

    iget-object v4, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    invoke-direct {v3, v4, v2}, Lcom/mta/tehreer/layout/Typesetter;-><init>(Landroid/text/Spanned;Ljava/util/List;)V

    iput-object v3, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    .line 244
    :cond_3
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 245
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Time taken to create typesetter: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr v2, v0

    long-to-double v0, v2

    const-wide v2, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tehreer"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 248
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method


# virtual methods
.method public getComposedFrame()Lcom/mta/tehreer/layout/ComposedFrame;
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    return-object v0
.end method

.method public getExtraLineSpacing()F
    .locals 1

    .line 587
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver;->getExtraLineSpacing()F

    move-result v0

    return v0
.end method

.method public getGravity()I
    .locals 1

    .line 291
    iget v0, p0, Lcom/mta/tehreer/widget/TLabel;->mGravity:I

    return v0
.end method

.method public getLineHeightMultiplier()F
    .locals 1

    .line 613
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver;->getLineHeightMultiplier()F

    move-result v0

    return v0
.end method

.method public getMaxLines()I
    .locals 1

    .line 564
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver;->getMaxLines()I

    move-result v0

    return v0
.end method

.method public getShadowColor()I
    .locals 1

    .line 699
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getShadowColor()I

    move-result v0

    return v0
.end method

.method public getShadowDx()F
    .locals 1

    .line 661
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getShadowDx()F

    move-result v0

    return v0
.end method

.method public getShadowDy()F
    .locals 1

    .line 680
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getShadowDy()F

    move-result v0

    return v0
.end method

.method public getShadowRadius()F
    .locals 1

    .line 639
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getShadowRadius()F

    move-result v0

    return v0
.end method

.method public getSpanned()Landroid/text/Spanned;
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 458
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    return-object v0
.end method

.method public getTextColor()I
    .locals 1

    .line 502
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getFillColor()I

    move-result v0

    return v0
.end method

.method public getTextSize()F
    .locals 1

    .line 483
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getTypeSize()F

    move-result v0

    return v0
.end method

.method public getTruncationMode()Lcom/mta/tehreer/layout/BreakMode;
    .locals 1

    .line 522
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver;->getTruncationMode()Lcom/mta/tehreer/layout/BreakMode;

    move-result-object v0

    return-object v0
.end method

.method public getTruncationPlace()Lcom/mta/tehreer/layout/TruncationPlace;
    .locals 1

    .line 542
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver;->getTruncationPlace()Lcom/mta/tehreer/layout/TruncationPlace;

    move-result-object v0

    return-object v0
.end method

.method public getTypeface()Lcom/mta/tehreer/graphics/Typeface;
    .locals 1

    .line 431
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Renderer;->getTypeface()Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method public getTypesetter()Lcom/mta/tehreer/layout/Typesetter;
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    return-object v0
.end method

.method public hitTestPosition(FF)I
    .locals 3

    .line 261
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/ComposedFrame;->getOriginX()F

    move-result v0

    sub-float/2addr p1, v0

    .line 262
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/ComposedFrame;->getOriginY()F

    move-result v0

    sub-float/2addr p2, v0

    .line 264
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {v0, p1, p2}, Lcom/mta/tehreer/layout/ComposedFrame;->getLineIndexForPosition(FF)I

    move-result p2

    .line 265
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/ComposedFrame;->getLines()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mta/tehreer/layout/ComposedLine;

    .line 266
    invoke-virtual {p2}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginX()F

    move-result v0

    .line 267
    invoke-virtual {p2}, Lcom/mta/tehreer/layout/ComposedLine;->getWidth()F

    move-result v1

    add-float/2addr v1, v0

    cmpl-float v2, p1, v0

    if-ltz v2, :cond_1

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_1

    sub-float/2addr p1, v0

    .line 271
    invoke-virtual {p2, p1}, Lcom/mta/tehreer/layout/ComposedLine;->computeNearestCharIndex(F)I

    move-result p1

    .line 272
    invoke-virtual {p2}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-le p1, p2, :cond_0

    move p1, p2

    :cond_0
    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 176
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 178
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 180
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 182
    iget-object v2, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    if-eqz v2, :cond_0

    .line 183
    iget-object v3, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v2}, Lcom/mta/tehreer/layout/ComposedFrame;->getOriginX()F

    move-result v4

    iget-object v5, p0, Lcom/mta/tehreer/widget/TLabel;->mComposedFrame:Lcom/mta/tehreer/layout/ComposedFrame;

    invoke-virtual {v5}, Lcom/mta/tehreer/layout/ComposedFrame;->getOriginY()F

    move-result v5

    invoke-virtual {v2, v3, p1, v4, v5}, Lcom/mta/tehreer/layout/ComposedFrame;->draw(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;FF)V

    .line 186
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 188
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 189
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Time taken to render label: "

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr v2, v0

    long-to-double v0, v2

    const-wide v2, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Tehreer"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onMeasure(II)V
    .locals 10

    .line 152
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 153
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 154
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 155
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 157
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getPaddingLeft()I

    move-result v2

    .line 158
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getPaddingTop()I

    move-result v3

    .line 159
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getPaddingRight()I

    move-result v4

    .line 160
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->getPaddingBottom()I

    move-result v5

    add-int/2addr v4, v2

    add-int/2addr v5, v3

    const/high16 v6, 0x7f800000    # Float.POSITIVE_INFINITY

    if-nez v0, :cond_0

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v4

    int-to-float p1, p1

    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    sub-int/2addr p2, v5

    int-to-float v6, p2

    .line 167
    :goto_1
    iget-object p2, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    if-eq v0, v9, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p2, v0}, Lcom/mta/tehreer/layout/FrameResolver;->setFitsHorizontally(Z)V

    .line 168
    iget-object p2, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    if-eq v1, v9, :cond_3

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :goto_3
    invoke-virtual {p2, v7}, Lcom/mta/tehreer/layout/FrameResolver;->setFitsVertically(Z)V

    int-to-float p2, v2

    int-to-float v0, v3

    .line 169
    invoke-direct {p0, p2, v0, p1, v6}, Lcom/mta/tehreer/widget/TLabel;->updateFrame(FFFF)V

    .line 171
    iget p1, p0, Lcom/mta/tehreer/widget/TLabel;->mTextWidth:I

    add-int/2addr p1, v4

    iget p2, p0, Lcom/mta/tehreer/widget/TLabel;->mTextHeight:I

    add-int/2addr p2, v5

    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/widget/TLabel;->setMeasuredDimension(II)V

    return-void
.end method

.method public setExtraLineSpacing(F)V
    .locals 1

    .line 599
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/layout/FrameResolver;->setExtraLineSpacing(F)V

    .line 600
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 601
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setGravity(I)V
    .locals 2

    .line 301
    iput p1, p0, Lcom/mta/tehreer/widget/TLabel;->mGravity:I

    .line 303
    iget p1, p0, Lcom/mta/tehreer/widget/TLabel;->mGravity:I

    const v0, 0x800007

    and-int/2addr v0, p1

    and-int/lit8 p1, p1, 0x70

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    const v1, 0x800005

    if-eq v0, v1, :cond_0

    .line 328
    sget-object v0, Lcom/mta/tehreer/layout/TextAlignment;->INTRINSIC:Lcom/mta/tehreer/layout/TextAlignment;

    goto :goto_0

    .line 324
    :cond_0
    sget-object v0, Lcom/mta/tehreer/layout/TextAlignment;->EXTRINSIC:Lcom/mta/tehreer/layout/TextAlignment;

    goto :goto_0

    .line 316
    :cond_1
    sget-object v0, Lcom/mta/tehreer/layout/TextAlignment;->RIGHT:Lcom/mta/tehreer/layout/TextAlignment;

    goto :goto_0

    .line 312
    :cond_2
    sget-object v0, Lcom/mta/tehreer/layout/TextAlignment;->LEFT:Lcom/mta/tehreer/layout/TextAlignment;

    goto :goto_0

    .line 320
    :cond_3
    sget-object v0, Lcom/mta/tehreer/layout/TextAlignment;->CENTER:Lcom/mta/tehreer/layout/TextAlignment;

    :goto_0
    const/16 v1, 0x30

    if-eq p1, v1, :cond_5

    const/16 v1, 0x50

    if-eq p1, v1, :cond_4

    .line 343
    sget-object p1, Lcom/mta/tehreer/layout/VerticalAlignment;->MIDDLE:Lcom/mta/tehreer/layout/VerticalAlignment;

    goto :goto_1

    .line 339
    :cond_4
    sget-object p1, Lcom/mta/tehreer/layout/VerticalAlignment;->BOTTOM:Lcom/mta/tehreer/layout/VerticalAlignment;

    goto :goto_1

    .line 335
    :cond_5
    sget-object p1, Lcom/mta/tehreer/layout/VerticalAlignment;->TOP:Lcom/mta/tehreer/layout/VerticalAlignment;

    .line 347
    :goto_1
    iget-object v1, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v1, v0}, Lcom/mta/tehreer/layout/FrameResolver;->setTextAlignment(Lcom/mta/tehreer/layout/TextAlignment;)V

    .line 348
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/layout/FrameResolver;->setVerticalAlignment(Lcom/mta/tehreer/layout/VerticalAlignment;)V

    .line 350
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 351
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setLineHeightMultiplier(F)V
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/layout/FrameResolver;->setLineHeightMultiplier(F)V

    .line 629
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 630
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setMaxLines(I)V
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/layout/FrameResolver;->setMaxLines(I)V

    .line 574
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 575
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setShadowColor(I)V
    .locals 1

    .line 708
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setShadowColor(I)V

    .line 709
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setShadowDx(F)V
    .locals 1

    .line 670
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setShadowDx(F)V

    .line 671
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setShadowDy(F)V
    .locals 1

    .line 689
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setShadowDy(F)V

    .line 690
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setShadowRadius(F)V
    .locals 2

    .line 651
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setShadowRadius(F)V

    .line 652
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setSpanned(Landroid/text/Spanned;)V
    .locals 1

    const/4 v0, 0x0

    .line 419
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    .line 420
    iput-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    const/4 p1, 0x0

    .line 421
    iput-boolean p1, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    .line 422
    invoke-direct {p0}, Lcom/mta/tehreer/widget/TLabel;->updateTypesetter()V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 471
    :cond_0
    iput-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    const/4 p1, 0x0

    .line 472
    iput-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    const/4 p1, 0x0

    .line 473
    iput-boolean p1, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    .line 474
    invoke-direct {p0}, Lcom/mta/tehreer/widget/TLabel;->updateTypesetter()V

    return-void
.end method

.method public setTextColor(I)V
    .locals 1

    .line 511
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setFillColor(I)V

    .line 512
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setTextSize(F)V
    .locals 2

    .line 492
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setTypeSize(F)V

    .line 493
    invoke-direct {p0}, Lcom/mta/tehreer/widget/TLabel;->updateTypesetter()V

    return-void
.end method

.method public setTruncationMode(Lcom/mta/tehreer/layout/BreakMode;)V
    .locals 1

    .line 531
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    if-nez p1, :cond_0

    sget-object p1, Lcom/mta/tehreer/layout/BreakMode;->LINE:Lcom/mta/tehreer/layout/BreakMode;

    :cond_0
    invoke-virtual {v0, p1}, Lcom/mta/tehreer/layout/FrameResolver;->setTruncationMode(Lcom/mta/tehreer/layout/BreakMode;)V

    .line 532
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 533
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setTruncationPlace(Lcom/mta/tehreer/layout/TruncationPlace;)V
    .locals 1

    .line 553
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mResolver:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/layout/FrameResolver;->setTruncationPlace(Lcom/mta/tehreer/layout/TruncationPlace;)V

    .line 554
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 555
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method

.method public setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 1

    .line 440
    iget-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mRenderer:Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/graphics/Renderer;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 441
    invoke-direct {p0}, Lcom/mta/tehreer/widget/TLabel;->updateTypesetter()V

    return-void
.end method

.method public setTypesetter(Lcom/mta/tehreer/layout/Typesetter;)V
    .locals 1

    const/4 v0, 0x0

    .line 385
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mText:Ljava/lang/String;

    .line 386
    iput-object v0, p0, Lcom/mta/tehreer/widget/TLabel;->mSpanned:Landroid/text/Spanned;

    .line 387
    iput-object p1, p0, Lcom/mta/tehreer/widget/TLabel;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    const/4 p1, 0x1

    .line 388
    iput-boolean p1, p0, Lcom/mta/tehreer/widget/TLabel;->mNeedsTypesetter:Z

    .line 390
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->requestLayout()V

    .line 391
    invoke-virtual {p0}, Lcom/mta/tehreer/widget/TLabel;->invalidate()V

    return-void
.end method
