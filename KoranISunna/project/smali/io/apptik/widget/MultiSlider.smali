.class public Lio/apptik/widget/MultiSlider;
.super Landroid/view/View;
.source "MultiSlider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/apptik/widget/MultiSlider$VirtualTreeProvider;,
        Lio/apptik/widget/MultiSlider$SimpleChangeListener;,
        Lio/apptik/widget/MultiSlider$Thumb;,
        Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;,
        Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;
    }
.end annotation


# static fields
.field private static final NO_ALPHA:I = 0xff


# instance fields
.field private final a:Landroid/content/res/TypedArray;

.field private defRangeColor:I

.field private defRangeDrawable:Landroid/graphics/drawable/Drawable;

.field private defThumbColor:I

.field private defThumbDrawable:Landroid/graphics/drawable/Drawable;

.field exactTouched:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lio/apptik/widget/MultiSlider$Thumb;",
            ">;"
        }
    .end annotation
.end field

.field private mAccessibilityNodeProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

.field private mAttached:Z

.field private mDisabledAlpha:F

.field private mDraggingThumbs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/apptik/widget/MultiSlider$Thumb;",
            ">;"
        }
    .end annotation
.end field

.field private mDrawThumbsApart:Z

.field private mInDrawing:Z

.field mIsUserSeekable:Z

.field private mKeyProgressIncrement:I

.field mMaxHeight:I

.field mMaxWidth:I

.field mMinHeight:I

.field mMinWidth:I

.field mMirrorForRtl:Z

.field private mNoInvalidate:Z

.field private mOnThumbValueChangeListener:Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;

.field private mOnTrackingChangeListener:Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;

.field private mRefreshIsPosted:Z

.field private mScaleMax:I

.field private mScaleMin:I

.field private mScaledTouchSlop:I

.field private mStep:I

.field private mStepsThumbsApart:I

.field private mThumbs:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lio/apptik/widget/MultiSlider$Thumb;",
            ">;"
        }
    .end annotation
.end field

.field private mTouchDownX:F

.field private mTrack:Landroid/graphics/drawable/Drawable;

.field private mUiThreadId:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 376
    invoke-direct {p0, p1, v0}, Lio/apptik/widget/MultiSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 380
    sget v0, Lio/apptik/widget/mslider/R$attr;->multiSliderStyle:I

    invoke-direct {p0, p1, p2, v0}, Lio/apptik/widget/MultiSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 384
    invoke-direct {p0, p1, p2, p3, v0}, Lio/apptik/widget/MultiSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 6

    .line 388
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    .line 115
    iput-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    .line 124
    iput-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mIsUserSeekable:Z

    .line 130
    iput v0, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    const/high16 v1, 0x3f000000    # 0.5f

    .line 133
    iput v1, p0, Lio/apptik/widget/MultiSlider;->mDisabledAlpha:F

    .line 138
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    const/4 v1, 0x0

    .line 140
    iput-object v1, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    const/4 v1, 0x0

    .line 144
    iput v1, p0, Lio/apptik/widget/MultiSlider;->defThumbColor:I

    .line 146
    iput v1, p0, Lio/apptik/widget/MultiSlider;->defRangeColor:I

    .line 389
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v2, v3, :cond_0

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_0

    .line 390
    sget v2, Lio/apptik/widget/mslider/R$drawable;->control_background_multi_material:I

    invoke-virtual {p0, v2}, Lio/apptik/widget/MultiSlider;->setBackgroundResource(I)V

    .line 393
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    iput-wide v4, p0, Lio/apptik/widget/MultiSlider;->mUiThreadId:J

    .line 395
    sget-object v2, Lio/apptik/widget/mslider/R$styleable;->MultiSlider:[I

    invoke-virtual {p1, p2, v2, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    iput-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    .line 397
    iput-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mNoInvalidate:Z

    .line 398
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_thumbNumber:I

    const/4 p4, 0x2

    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 399
    invoke-direct {p0, p2}, Lio/apptik/widget/MultiSlider;->initMultiSlider(I)V

    .line 401
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_android_track:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-nez p2, :cond_1

    .line 404
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lio/apptik/widget/mslider/R$drawable;->multislider_track_material:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 409
    :cond_1
    iget-object p3, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget v2, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_trackColor:I

    invoke-virtual {p3, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    invoke-direct {p0, p2, p3}, Lio/apptik/widget/MultiSlider;->getTintedDrawable(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, p2}, Lio/apptik/widget/MultiSlider;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 420
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_scaleStep:I

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lio/apptik/widget/MultiSlider;->setStep(I)V

    .line 421
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_stepsThumbsApart:I

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lio/apptik/widget/MultiSlider;->setStepsThumbsApart(I)V

    .line 424
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_drawThumbsApart:I

    iget-boolean v2, p0, Lio/apptik/widget/MultiSlider;->mDrawThumbsApart:Z

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    invoke-virtual {p0, p2}, Lio/apptik/widget/MultiSlider;->setDrawThumbsApart(Z)V

    .line 427
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_scaleMax:I

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2, v0}, Lio/apptik/widget/MultiSlider;->setMax(IZ)V

    .line 429
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_scaleMin:I

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2, v0}, Lio/apptik/widget/MultiSlider;->setMin(IZ)V

    .line 433
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_mirrorForRTL:I

    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    .line 438
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_android_thumb:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 441
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_3

    .line 442
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v3, :cond_2

    .line 443
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lio/apptik/widget/mslider/R$drawable;->multislider_thumb_material_anim:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 446
    :cond_2
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lio/apptik/widget/mslider/R$drawable;->multislider_thumb_material:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 451
    :cond_3
    :goto_0
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_range:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lio/apptik/widget/MultiSlider;->defRangeDrawable:Landroid/graphics/drawable/Drawable;

    .line 453
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->defRangeDrawable:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_4

    .line 454
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lio/apptik/widget/mslider/R$drawable;->multislider_range_material:I

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lio/apptik/widget/MultiSlider;->defRangeDrawable:Landroid/graphics/drawable/Drawable;

    .line 459
    :cond_4
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_range1:I

    invoke-virtual {p2, p3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 461
    iget-object p3, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget v0, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_range2:I

    invoke-virtual {p3, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 465
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget v2, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_rangeColor:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lio/apptik/widget/MultiSlider;->defRangeColor:I

    .line 466
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget v2, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_thumbColor:I

    invoke-virtual {v0, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lio/apptik/widget/MultiSlider;->defThumbColor:I

    .line 467
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lio/apptik/widget/MultiSlider;->defRangeDrawable:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v0, v2, p2, p3}, Lio/apptik/widget/MultiSlider;->setThumbDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 473
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget p3, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_android_thumbOffset:I

    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    .line 474
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    div-int/2addr v0, p4

    .line 473
    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    .line 475
    invoke-virtual {p0, p2}, Lio/apptik/widget/MultiSlider;->setThumbOffset(I)V

    .line 477
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->repositionThumbs()V

    .line 479
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lio/apptik/widget/MultiSlider;->mScaledTouchSlop:I

    .line 480
    iput-boolean v1, p0, Lio/apptik/widget/MultiSlider;->mNoInvalidate:Z

    .line 481
    iget-object p1, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method static synthetic access$000(Lio/apptik/widget/MultiSlider;)I
    .locals 0

    .line 52
    iget p0, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    return p0
.end method

.method static synthetic access$100(Lio/apptik/widget/MultiSlider;)I
    .locals 0

    .line 52
    iget p0, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    return p0
.end method

.method static synthetic access$200(Lio/apptik/widget/MultiSlider;)Ljava/util/LinkedList;
    .locals 0

    .line 52
    iget-object p0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    return-object p0
.end method

.method static synthetic access$300(Lio/apptik/widget/MultiSlider;)I
    .locals 0

    .line 52
    iget p0, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    return p0
.end method

.method static synthetic access$400(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;IZ)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    return-void
.end method

.method private attemptClaimDrag()V
    .locals 2

    .line 1650
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1651
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_0
    return-void
.end method

.method private getAvailable()I
    .locals 2

    .line 1354
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1355
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 1356
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isLayoutRtl()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    if-eqz v1, :cond_0

    .line 1357
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {p0, v1}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v1

    goto :goto_0

    .line 1359
    :cond_0
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {p0, v1}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v1

    :goto_0
    sub-int/2addr v0, v1

    :cond_1
    return v0
.end method

.method private getClosestThumb(I)Ljava/util/LinkedList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/LinkedList<",
            "Lio/apptik/widget/MultiSlider$Thumb;",
            ">;"
        }
    .end annotation

    .line 1374
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 1376
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->getAvailable()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 1378
    iget-object v2, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1379
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled()Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    .line 1380
    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 1382
    :cond_1
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    sub-int v5, p1, v5

    .line 1383
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v6

    add-int/2addr v6, p1

    .line 1384
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerX()I

    move-result v7

    if-lt v7, v5, :cond_2

    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 1385
    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    if-gt v5, v6, :cond_2

    .line 1388
    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1389
    :cond_2
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    sub-int/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v1, :cond_0

    .line 1390
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    sub-int/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ne v5, v1, :cond_3

    .line 1391
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    if-le p1, v5, :cond_0

    goto :goto_1

    .line 1399
    :cond_3
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 1400
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    sub-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    :goto_1
    move-object v3, v4

    goto/16 :goto_0

    .line 1407
    :cond_4
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    if-eqz v3, :cond_5

    .line 1408
    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_5
    return-object v0
.end method

.method private getMostMovable(Ljava/util/LinkedList;Landroid/view/MotionEvent;)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lio/apptik/widget/MultiSlider$Thumb;",
            ">;",
            "Landroid/view/MotionEvent;",
            ")",
            "Lio/apptik/widget/MultiSlider$Thumb;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 1416
    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 1417
    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v1

    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {p0, p2, v2}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v2

    if-ne v1, v2, :cond_0

    return-object v0

    .line 1419
    :cond_0
    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1420
    invoke-virtual {v3}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    .line 1421
    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 1422
    :cond_2
    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {p0, p2, v4}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v4

    invoke-virtual {v3}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v5

    if-le v4, v5, :cond_3

    iget v4, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    goto :goto_1

    :cond_3
    iget v4, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    .line 1424
    :goto_1
    invoke-virtual {v3}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v5

    invoke-direct {p0, v3, v4}, Lio/apptik/widget/MultiSlider;->optThumbValue(Lio/apptik/widget/MultiSlider$Thumb;I)I

    move-result v4

    sub-int/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-le v4, v2, :cond_1

    move-object v0, v3

    move v2, v4

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private getMostMovableThumb(Landroid/view/MotionEvent;)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 2

    .line 1435
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 1437
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 1438
    iget-object p1, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/apptik/widget/MultiSlider$Thumb;

    return-object p1

    .line 1440
    :cond_1
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    invoke-direct {p0, v0, p1}, Lio/apptik/widget/MultiSlider;->getMostMovable(Ljava/util/LinkedList;Landroid/view/MotionEvent;)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getTintedDrawable(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    .locals 0

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 1798
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1799
    invoke-static {p1, p2}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    :cond_0
    return-object p1
.end method

.method private getValue(Landroid/view/MotionEvent;ILio/apptik/widget/MultiSlider$Thumb;)I
    .locals 5

    .line 1611
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getWidth()I

    move-result v0

    .line 1612
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->getAvailable()I

    move-result v1

    .line 1614
    invoke-virtual {p0, p3}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result p3

    .line 1616
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    float-to-int p1, p1

    .line 1618
    iget p2, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    int-to-float p2, p2

    .line 1619
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isLayoutRtl()Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    if-eqz v2, :cond_2

    .line 1620
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v2

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 1622
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v0

    if-ge p1, v0, :cond_1

    goto :goto_2

    :cond_1
    sub-int p1, v1, p1

    .line 1625
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    add-int/2addr p1, p3

    int-to-float p1, p1

    int-to-float p2, v1

    div-float v3, p1, p2

    .line 1627
    iget p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    goto :goto_1

    .line 1630
    :cond_2
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v2

    if-ge p1, v2, :cond_3

    :goto_0
    const/4 v3, 0x0

    goto :goto_2

    .line 1632
    :cond_3
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v2

    sub-int/2addr v0, v2

    if-le p1, v0, :cond_4

    goto :goto_2

    .line 1635
    :cond_4
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p1, p2

    sub-int/2addr p1, p3

    int-to-float p1, p1

    int-to-float p2, v1

    div-float v3, p1, p2

    .line 1636
    iget p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    :goto_1
    int-to-float p2, p1

    .line 1640
    :goto_2
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result p1

    int-to-float p1, p1

    mul-float v3, v3, p1

    add-float/2addr p2, v3

    .line 1642
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private getValue(Landroid/view/MotionEvent;Lio/apptik/widget/MultiSlider$Thumb;)I
    .locals 1

    .line 1582
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-direct {p0, p1, v0, p2}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;ILio/apptik/widget/MultiSlider$Thumb;)I

    move-result p1

    return p1
.end method

.method private hasOnThumbValueChangeListener()Z
    .locals 1

    .line 1693
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mOnThumbValueChangeListener:Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private hasOnTrackingChangeListener()Z
    .locals 1

    .line 1699
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mOnTrackingChangeListener:Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private initMultiSlider(I)V
    .locals 5

    const/4 v0, 0x1

    .line 577
    iput v0, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    const/4 v0, 0x0

    .line 578
    iput v0, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    .line 579
    iput-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mDrawThumbsApart:Z

    .line 580
    iput v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    const/16 v1, 0x64

    .line 581
    iput v1, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    const/16 v1, 0x18

    .line 582
    iput v1, p0, Lio/apptik/widget/MultiSlider;->mMinWidth:I

    const/16 v2, 0x30

    .line 583
    iput v2, p0, Lio/apptik/widget/MultiSlider;->mMaxWidth:I

    .line 584
    iput v1, p0, Lio/apptik/widget/MultiSlider;->mMinHeight:I

    .line 585
    iput v2, p0, Lio/apptik/widget/MultiSlider;->mMaxHeight:I

    .line 586
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    :goto_0
    if-ge v0, p1, :cond_0

    .line 589
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    new-instance v2, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {v2, p0}, Lio/apptik/widget/MultiSlider$Thumb;-><init>(Lio/apptik/widget/MultiSlider;)V

    iget v3, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    invoke-virtual {v2, v3}, Lio/apptik/widget/MultiSlider$Thumb;->setMin(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v2

    iget v3, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    invoke-virtual {v2, v3}, Lio/apptik/widget/MultiSlider$Thumb;->setMax(I)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "thumb "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/apptik/widget/MultiSlider$Thumb;->setTag(Ljava/lang/String;)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private optThumbValue(Lio/apptik/widget/MultiSlider$Thumb;I)I
    .locals 5

    if-eqz p1, :cond_5

    .line 791
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 792
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 795
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v2, v0, 0x1

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v1

    iget v3, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    iget v4, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    mul-int v3, v3, v4

    sub-int/2addr v1, v3

    if-le p2, v1, :cond_1

    .line 797
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {p2, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {p2}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result p2

    iget v1, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    mul-int v1, v1, v2

    sub-int/2addr p2, v1

    :cond_1
    if-lez v0, :cond_2

    .line 800
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v1

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    iget v3, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    mul-int v2, v2, v3

    add-int/2addr v1, v2

    if-ge p2, v1, :cond_2

    .line 802
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {p2, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {p2}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result p2

    iget v0, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    iget v1, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    mul-int v0, v0, v1

    add-int/2addr p2, v0

    .line 805
    :cond_2
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    sub-int v1, p2, v0

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_3

    sub-int v0, p2, v0

    .line 806
    rem-int/2addr v0, v2

    sub-int/2addr v2, v0

    add-int/2addr p2, v2

    .line 809
    :cond_3
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getMin()I

    move-result v0

    if-ge p2, v0, :cond_4

    .line 810
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getMin()I

    move-result p2

    .line 813
    :cond_4
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getMax()I

    move-result v0

    if-le p2, v0, :cond_5

    .line 814
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getMax()I

    move-result p2

    :cond_5
    :goto_0
    return p2
.end method

.method private setHotspot(FFLio/apptik/widget/MultiSlider$Thumb;)V
    .locals 3

    if-eqz p3, :cond_1

    .line 1586
    invoke-virtual {p3}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1587
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 1588
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    if-eqz v0, :cond_1

    .line 1589
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable;->setHotspot(FF)V

    .line 1590
    invoke-virtual {p3}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 1591
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result p2

    .line 1592
    iget p3, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, p2

    iget v2, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, p2

    invoke-virtual {v0, p3, v1, v2, p1}, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V

    :cond_1
    :goto_0
    return-void
.end method

.method private setRangeDrawable(Lio/apptik/widget/MultiSlider$Thumb;Landroid/graphics/drawable/Drawable;I)V
    .locals 0

    .line 942
    invoke-static {p2}, Lio/apptik/widget/Util;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 943
    invoke-direct {p0, p2, p3}, Lio/apptik/widget/MultiSlider;->getTintedDrawable(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 944
    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setRange(Landroid/graphics/drawable/Drawable;)Lio/apptik/widget/MultiSlider$Thumb;

    return-void
.end method

.method private setThumbDrawable(Lio/apptik/widget/MultiSlider$Thumb;Landroid/graphics/drawable/Drawable;I)V
    .locals 1

    .line 914
    invoke-static {p2}, Lio/apptik/widget/Util;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 915
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0, p3}, Lio/apptik/widget/MultiSlider;->getTintedDrawable(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 917
    invoke-virtual {p3, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 922
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    invoke-virtual {p1, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setThumbOffset(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 925
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 926
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    if-ne p2, v0, :cond_0

    .line 927
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    if-eq p2, v0, :cond_1

    .line 928
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->requestLayout()V

    .line 930
    :cond_1
    invoke-virtual {p1, p3}, Lio/apptik/widget/MultiSlider$Thumb;->setThumb(Landroid/graphics/drawable/Drawable;)Lio/apptik/widget/MultiSlider$Thumb;

    .line 932
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    if-eqz p3, :cond_2

    .line 933
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 936
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getDrawableState()[I

    move-result-object p1

    .line 937
    invoke-virtual {p3, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_2
    return-void
.end method

.method private setThumbDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 890
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/apptik/widget/MultiSlider$Thumb;

    const/4 v5, 0x1

    add-int/2addr v3, v5

    .line 892
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eq p1, v6, :cond_1

    .line 893
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_1
    if-ne v3, v5, :cond_2

    if-eqz p3, :cond_2

    .line 897
    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget v6, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_range1Color:I

    invoke-virtual {v5, v6, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    move v6, v5

    move-object v5, p3

    goto :goto_1

    :cond_2
    const/4 v5, 0x2

    if-ne v3, v5, :cond_3

    if-eqz p4, :cond_3

    .line 900
    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->a:Landroid/content/res/TypedArray;

    sget v6, Lio/apptik/widget/mslider/R$styleable;->MultiSlider_range2Color:I

    invoke-virtual {v5, v6, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    move v6, v5

    move-object v5, p4

    goto :goto_1

    .line 903
    :cond_3
    iget v5, p0, Lio/apptik/widget/MultiSlider;->defRangeColor:I

    move v6, v5

    move-object v5, p2

    .line 906
    :goto_1
    invoke-direct {p0, v4, v5, v6}, Lio/apptik/widget/MultiSlider;->setRangeDrawable(Lio/apptik/widget/MultiSlider$Thumb;Landroid/graphics/drawable/Drawable;I)V

    .line 907
    iget v5, p0, Lio/apptik/widget/MultiSlider;->defThumbColor:I

    invoke-direct {p0, v4, p1, v5}, Lio/apptik/widget/MultiSlider;->setThumbDrawable(Lio/apptik/widget/MultiSlider$Thumb;Landroid/graphics/drawable/Drawable;I)V

    .line 908
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_0

    .line 910
    :cond_4
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result p1

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result p2

    invoke-virtual {p0, v2, p1, v2, p2}, Lio/apptik/widget/MultiSlider;->setPadding(IIII)V

    return-void
.end method

.method private setThumbPos(IILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FIII)V
    .locals 4

    .line 1225
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->getAvailable()I

    move-result p1

    .line 1226
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p8

    .line 1227
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    .line 1232
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result v1

    if-lez v1, :cond_0

    iget v1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    int-to-float v2, p1

    mul-float p6, p6, v2

    mul-float v1, v1, v2

    sub-float/2addr p6, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p6, v1

    float-to-int p6, p6

    const/high16 v1, -0x80000000

    if-ne p7, v1, :cond_1

    .line 1238
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p7

    .line 1239
    iget v0, p7, Landroid/graphics/Rect;->top:I

    .line 1240
    iget p7, p7, Landroid/graphics/Rect;->bottom:I

    move v3, v0

    move v0, p7

    move p7, v3

    goto :goto_1

    :cond_1
    add-int/2addr v0, p7

    .line 1246
    :goto_1
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isLayoutRtl()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    if-eqz v1, :cond_2

    sub-int p6, p1, p6

    :cond_2
    add-int/2addr p6, p9

    add-int/2addr p8, p6

    .line 1249
    invoke-virtual {p3, p6, p7, p8, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1251
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result p3

    sub-int/2addr p2, p3

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result p3

    add-int/2addr p2, p3

    .line 1254
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isLayoutRtl()Z

    move-result p3

    const/4 p7, 0x0

    if-eqz p3, :cond_3

    iget-boolean p3, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    if-eqz p3, :cond_3

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    if-eqz p4, :cond_4

    .line 1258
    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->left:I

    :cond_4
    if-eqz p5, :cond_6

    .line 1261
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isLayoutRtl()Z

    move-result p3

    if-eqz p3, :cond_5

    iget-boolean p3, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    if-eqz p3, :cond_5

    add-int/2addr p1, p9

    .line 1262
    invoke-virtual {p5, p6, p7, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_3

    .line 1264
    :cond_5
    invoke-virtual {p5, p1, p7, p6, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1268
    :cond_6
    :goto_3
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    return-void
.end method

.method private declared-synchronized setThumbValue(IIZ)V
    .locals 1

    monitor-enter p0

    .line 844
    :try_start_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {p0, p1, p2, p3}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 845
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_3

    .line 829
    :try_start_0
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 831
    :cond_0
    invoke-direct {p0, p1, p2}, Lio/apptik/widget/MultiSlider;->optThumbValue(Lio/apptik/widget/MultiSlider$Thumb;I)I

    move-result p2

    .line 833
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result p3

    if-eq p2, p3, :cond_1

    .line 834
    iput p2, p1, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    .line 836
    :cond_1
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->hasOnThumbValueChangeListener()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 837
    iget-object p2, p0, Lio/apptik/widget/MultiSlider;->mOnThumbValueChangeListener:Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;

    iget-object p3, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {p3, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result p3

    .line 838
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v0

    .line 837
    invoke-interface {p2, p0, p1, p3, v0}, Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;->onValueChanged(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;II)V

    .line 840
    :cond_2
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getWidth()I

    move-result p2

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getHeight()I

    move-result p3

    invoke-direct {p0, p1, p2, p3}, Lio/apptik/widget/MultiSlider;->updateThumb(Lio/apptik/widget/MultiSlider$Thumb;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 841
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 829
    :cond_3
    :goto_0
    monitor-exit p0

    return-void
.end method

.method private updateThumb(Lio/apptik/widget/MultiSlider$Thumb;II)V
    .locals 16

    move-object/from16 v10, p0

    move-object/from16 v0, p1

    const/4 v11, 0x0

    if-nez v0, :cond_0

    const/4 v12, 0x0

    goto :goto_0

    .line 1168
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    move v12, v1

    .line 1171
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v1

    sub-int v1, p3, v1

    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result v2

    sub-int v13, v1, v2

    .line 1173
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result v1

    const/4 v14, 0x0

    if-lez v1, :cond_1

    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    move v6, v1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    const/4 v1, 0x0

    .line 1176
    iget-object v2, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v15

    if-lez v15, :cond_2

    .line 1178
    iget-object v1, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    add-int/lit8 v2, v15, -0x1

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_2
    move-object v4, v1

    if-le v12, v13, :cond_4

    if-eqz v0, :cond_3

    .line 1183
    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getRange()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/4 v7, 0x0

    .line 1184
    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v8

    invoke-virtual/range {p0 .. p1}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v9

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    .line 1183
    invoke-direct/range {v0 .. v9}, Lio/apptik/widget/MultiSlider;->setThumbPos(IILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FIII)V

    :cond_3
    sub-int v0, v12, v13

    .line 1186
    div-int/lit8 v0, v0, 0x2

    .line 1187
    iget-object v1, v10, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_6

    .line 1190
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v2

    sub-int v2, p2, v2

    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result v3

    sub-int v3, p3, v3

    sub-int/2addr v3, v0

    .line 1192
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v4

    sub-int/2addr v3, v4

    .line 1189
    invoke-virtual {v1, v11, v0, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_2

    .line 1195
    :cond_4
    iget-object v1, v10, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_5

    .line 1197
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v2

    sub-int v2, p2, v2

    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v2, v3

    .line 1198
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result v3

    sub-int v3, p3, v3

    .line 1199
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v5

    sub-int/2addr v3, v5

    .line 1197
    invoke-virtual {v1, v11, v11, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_5
    sub-int v1, v13, v12

    .line 1201
    div-int/lit8 v7, v1, 0x2

    if-eqz v0, :cond_6

    .line 1203
    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getRange()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 1204
    invoke-virtual/range {p1 .. p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v8

    invoke-virtual/range {p0 .. p1}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v9

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    .line 1203
    invoke-direct/range {v0 .. v9}, Lio/apptik/widget/MultiSlider;->setThumbPos(IILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FIII)V

    :cond_6
    :goto_2
    add-int/lit8 v15, v15, 0x1

    .line 1209
    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-ge v15, v0, :cond_8

    sub-int v0, v13, v12

    .line 1210
    div-int/lit8 v7, v0, 0x2

    .line 1211
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result v0

    if-lez v0, :cond_7

    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v0}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v0

    int-to-float v0, v0

    .line 1212
    invoke-virtual/range {p0 .. p0}, Lio/apptik/widget/MultiSlider;->getScaleSize()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    move v6, v0

    goto :goto_3

    :cond_7
    const/4 v6, 0x0

    .line 1213
    :goto_3
    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v0}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    add-int/lit8 v1, v15, -0x1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v0}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    .line 1214
    invoke-virtual {v0, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v0}, Lio/apptik/widget/MultiSlider$Thumb;->getRange()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v0}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v8

    iget-object v0, v10, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    .line 1215
    invoke-virtual {v0, v15}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v10, v0}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v9

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    .line 1213
    invoke-direct/range {v0 .. v9}, Lio/apptik/widget/MultiSlider;->setThumbPos(IILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;FIII)V

    goto :goto_2

    :cond_8
    return-void
.end method

.method private updateTrackBounds(II)V
    .locals 2

    .line 850
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v0

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 851
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    sub-int/2addr p2, v0

    .line 858
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 859
    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_0
    return-void
.end method

.method private updateTrackState()V
    .locals 2

    .line 864
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getDrawableState()[I

    move-result-object v0

    .line 866
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 867
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public addThumb()Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 675
    new-instance v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {v0, p0}, Lio/apptik/widget/MultiSlider$Thumb;-><init>(Lio/apptik/widget/MultiSlider;)V

    .line 676
    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->addThumb(Lio/apptik/widget/MultiSlider$Thumb;)Z

    return-object v0
.end method

.method public addThumb(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 663
    new-instance v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {v0, p0}, Lio/apptik/widget/MultiSlider$Thumb;-><init>(Lio/apptik/widget/MultiSlider;)V

    .line 664
    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->addThumb(Lio/apptik/widget/MultiSlider$Thumb;)Z

    .line 665
    invoke-virtual {v0, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    return-object v0
.end method

.method public addThumb(Lio/apptik/widget/MultiSlider$Thumb;)Z
    .locals 1

    .line 629
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lio/apptik/widget/MultiSlider;->addThumbOnPos(Lio/apptik/widget/MultiSlider$Thumb;I)Z

    move-result p1

    return p1
.end method

.method public addThumbOnPos(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 700
    new-instance v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {v0, p0}, Lio/apptik/widget/MultiSlider$Thumb;-><init>(Lio/apptik/widget/MultiSlider;)V

    .line 701
    invoke-virtual {p0, v0, p1}, Lio/apptik/widget/MultiSlider;->addThumbOnPos(Lio/apptik/widget/MultiSlider$Thumb;I)Z

    return-object v0
.end method

.method public addThumbOnPos(II)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 687
    new-instance v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-direct {v0, p0}, Lio/apptik/widget/MultiSlider$Thumb;-><init>(Lio/apptik/widget/MultiSlider;)V

    .line 688
    invoke-virtual {p0, v0, p1}, Lio/apptik/widget/MultiSlider;->addThumbOnPos(Lio/apptik/widget/MultiSlider$Thumb;I)Z

    .line 689
    invoke-virtual {v0, p2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    return-object v0
.end method

.method public addThumbOnPos(Lio/apptik/widget/MultiSlider$Thumb;I)Z
    .locals 5

    .line 639
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 642
    :cond_0
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    .line 643
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->defThumbDrawable:Landroid/graphics/drawable/Drawable;

    iget v2, p0, Lio/apptik/widget/MultiSlider;->defThumbColor:I

    invoke-direct {p0, p1, v0, v2}, Lio/apptik/widget/MultiSlider;->setThumbDrawable(Lio/apptik/widget/MultiSlider$Thumb;Landroid/graphics/drawable/Drawable;I)V

    .line 645
    :cond_1
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 646
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v2

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 647
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result v4

    invoke-virtual {p0, v0, v3, v2, v4}, Lio/apptik/widget/MultiSlider;->setPadding(IIII)V

    .line 649
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getRange()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_2

    .line 650
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->defRangeDrawable:Landroid/graphics/drawable/Drawable;

    iget v2, p0, Lio/apptik/widget/MultiSlider;->defRangeColor:I

    invoke-direct {p0, p1, v0, v2}, Lio/apptik/widget/MultiSlider;->setRangeDrawable(Lio/apptik/widget/MultiSlider$Thumb;Landroid/graphics/drawable/Drawable;I)V

    .line 652
    :cond_2
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p2, p1}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    .line 653
    iget p2, p1, Lio/apptik/widget/MultiSlider$Thumb;->value:I

    invoke-direct {p0, p1, p2, v1}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    const/4 p1, 0x1

    return p1
.end method

.method public clearThumbs()V
    .locals 1

    .line 737
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 738
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 739
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    return-void
.end method

.method protected drawableStateChanged()V
    .locals 8

    .line 1129
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 1130
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    const v1, 0x101009e

    const v2, -0x101009e

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1131
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getDrawableState()[I

    move-result-object v0

    .line 1132
    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1133
    invoke-virtual {v6}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 1134
    invoke-virtual {v6}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_0

    .line 1136
    :cond_1
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1137
    iget-object v6, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 1138
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1139
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1140
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    new-array v6, v4, [I

    aput v1, v6, v3

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_1

    .line 1142
    :cond_3
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    new-array v6, v4, [I

    aput v2, v6, v3

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_1

    .line 1147
    :cond_4
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1148
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1149
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1150
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    new-array v6, v4, [I

    aput v1, v6, v3

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_2

    .line 1152
    :cond_6
    invoke-virtual {v5}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    new-array v6, v4, [I

    aput v2, v6, v3

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_2

    :cond_7
    return-void
.end method

.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    .line 1730
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mAccessibilityNodeProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

    if-nez v0, :cond_0

    .line 1731
    new-instance v0, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;

    invoke-direct {v0, p0}, Lio/apptik/widget/MultiSlider$VirtualTreeProvider;-><init>(Lio/apptik/widget/MultiSlider;)V

    iput-object v0, p0, Lio/apptik/widget/MultiSlider;->mAccessibilityNodeProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

    .line 1733
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mAccessibilityNodeProvider:Landroid/view/accessibility/AccessibilityNodeProvider;

    return-object v0
.end method

.method public getKeyProgressIncrement()I
    .locals 1

    .line 976
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    return v0
.end method

.method public getMax()I
    .locals 1

    .line 1042
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    return v0
.end method

.method public getMin()I
    .locals 1

    .line 1108
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    return v0
.end method

.method public getScaleSize()I
    .locals 2

    .line 517
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    iget v1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getStep()I
    .locals 1

    .line 503
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    return v0
.end method

.method public getStepsThumbsApart()I
    .locals 1

    .line 488
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    return v0
.end method

.method public getThumb(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 1

    .line 954
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/apptik/widget/MultiSlider$Thumb;

    return-object p1
.end method

.method getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I
    .locals 3

    .line 1598
    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mDrawThumbsApart:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_5

    .line 1599
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 1600
    :cond_1
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 1601
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isLayoutRtl()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lio/apptik/widget/MultiSlider;->mMirrorForRtl:Z

    if-eqz v2, :cond_3

    .line 1602
    iget-object v2, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v0, v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v0

    .line 1603
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    add-int v1, v0, p1

    :goto_0
    return v1

    :cond_3
    if-nez v0, :cond_4

    goto :goto_1

    .line 1605
    :cond_4
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->getThumbOptOffset(Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result v0

    .line 1606
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    add-int v1, v0, p1

    :cond_5
    :goto_1
    return v1
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 5

    .line 1774
    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mInDrawing:Z

    if-nez v0, :cond_1

    .line 1775
    invoke-virtual {p0, p1}, Lio/apptik/widget/MultiSlider;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1776
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 1777
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 1778
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getScrollY()I

    move-result v1

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 1780
    iget v2, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v0

    iget v3, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v1

    iget v4, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v0

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, v1

    invoke-virtual {p0, v2, v3, v4, p1}, Lio/apptik/widget/MultiSlider;->invalidate(IIII)V

    goto :goto_0

    .line 1783
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public isDrawThumbsApart()Z
    .locals 1

    .line 565
    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mDrawThumbsApart:Z

    return v0
.end method

.method public isInScrollingContainer()Z
    .locals 2

    .line 1343
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 1344
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 1345
    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->shouldDelayChildPressedState()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    .line 1348
    :cond_0
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isLayoutRtl()Z
    .locals 3

    .line 1766
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x11

    if-lt v0, v2, :cond_0

    .line 1767
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getLayoutDirection()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public jumpDrawablesToCurrentState()V
    .locals 3

    .line 1121
    invoke-super {p0}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    .line 1122
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1123
    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    monitor-enter p0

    .line 1273
    :try_start_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1275
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :cond_0

    .line 1276
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingStart()I

    move-result v0

    goto :goto_0

    .line 1278
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v0

    .line 1281
    :goto_0
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_1

    .line 1282
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v1, v0

    .line 1283
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1284
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1285
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 1290
    :cond_1
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1291
    invoke-virtual {v2}, Lio/apptik/widget/MultiSlider$Thumb;->getRange()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 1292
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v3, v0

    .line 1293
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1294
    invoke-virtual {v2}, Lio/apptik/widget/MultiSlider$Thumb;->getRange()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1295
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_1

    .line 1300
    :cond_3
    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1301
    invoke-virtual {v2}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Lio/apptik/widget/MultiSlider$Thumb;->isInvisibleThumb()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1302
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1305
    invoke-virtual {v2}, Lio/apptik/widget/MultiSlider$Thumb;->getThumbOffset()I

    move-result v3

    sub-int v3, v0, v3

    int-to-float v3, v3

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1307
    invoke-virtual {v2}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1308
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1311
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    .line 1739
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1740
    const-class v0, Lio/apptik/widget/MultiSlider;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected declared-synchronized onMeasure(II)V
    .locals 7

    monitor-enter p0

    .line 1318
    :try_start_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1319
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 1320
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1321
    invoke-virtual {v4}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_0

    .line 1328
    :cond_1
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 1329
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mMinWidth:I

    iget v4, p0, Lio/apptik/widget/MultiSlider;->mMaxWidth:I

    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1330
    iget v4, p0, Lio/apptik/widget/MultiSlider;->mMinHeight:I

    iget v5, p0, Lio/apptik/widget/MultiSlider;->mMaxHeight:I

    iget-object v6, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1331
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1332
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 1334
    :goto_1
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingRight()I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v0, v3

    .line 1335
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getPaddingBottom()I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v2, v3

    .line 1337
    invoke-static {v0, p1, v1}, Lio/apptik/widget/MultiSlider;->resolveSizeAndState(III)I

    move-result p1

    .line 1338
    invoke-static {v2, p2, v1}, Lio/apptik/widget/MultiSlider;->resolveSizeAndState(III)I

    move-result p2

    .line 1337
    invoke-virtual {p0, p1, p2}, Lio/apptik/widget/MultiSlider;->setMeasuredDimension(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1339
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public onRtlPropertiesChanged(I)V
    .locals 2

    .line 1745
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :cond_0

    .line 1746
    invoke-super {p0, p1}, Landroid/view/View;->onRtlPropertiesChanged(I)V

    .line 1747
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1790
    invoke-direct {p0, p1, p2}, Lio/apptik/widget/MultiSlider;->updateTrackBounds(II)V

    .line 1791
    iget-object p3, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {p3}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1792
    invoke-direct {p0, p4, p1, p2}, Lio/apptik/widget/MultiSlider;->updateThumb(Lio/apptik/widget/MultiSlider$Thumb;II)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method onStartTrackingTouch(Lio/apptik/widget/MultiSlider$Thumb;)V
    .locals 2

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    .line 1660
    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->setPressed(Z)V

    .line 1661
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1663
    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->invalidate(Landroid/graphics/Rect;)V

    .line 1665
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1666
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->drawableStateChanged()V

    .line 1667
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->hasOnTrackingChangeListener()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1668
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mOnTrackingChangeListener:Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v1

    invoke-interface {v0, p0, p1, v1}, Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;->onStartTrackingTouch(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;I)V

    .line 1670
    :cond_1
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->attemptClaimDrag()V

    :cond_2
    return-void
.end method

.method onStopTrackingTouch()V
    .locals 1

    .line 1689
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method onStopTrackingTouch(Lio/apptik/widget/MultiSlider$Thumb;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 1680
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1681
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->hasOnTrackingChangeListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1682
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mOnTrackingChangeListener:Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;

    invoke-virtual {p1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v1

    invoke-interface {v0, p0, p1, v1}, Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;->onStopTrackingTouch(Lio/apptik/widget/MultiSlider;Lio/apptik/widget/MultiSlider$Thumb;I)V

    .line 1684
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->drawableStateChanged()V

    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 1446
    iget-boolean v0, p0, Lio/apptik/widget/MultiSlider;->mIsUserSeekable:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 1449
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1450
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1452
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v3

    .line 1455
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    const/4 v5, 0x6

    const/4 v6, 0x2

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v4, :cond_7

    .line 1456
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    if-ne v4, v7, :cond_1

    goto :goto_0

    .line 1479
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    if-ne v4, v6, :cond_3

    .line 1480
    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 1481
    invoke-direct {p0, p1}, Lio/apptik/widget/MultiSlider;->getMostMovableThumb(Landroid/view/MotionEvent;)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v4

    goto/16 :goto_2

    .line 1484
    :cond_2
    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v3, :cond_6

    .line 1485
    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/apptik/widget/MultiSlider$Thumb;

    goto/16 :goto_2

    .line 1487
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    if-eq v4, v9, :cond_4

    .line 1488
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    if-ne v4, v5, :cond_6

    .line 1489
    :cond_4
    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v3, :cond_5

    .line 1490
    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/apptik/widget/MultiSlider$Thumb;

    goto :goto_2

    .line 1492
    :cond_5
    iget-object v4, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v4

    if-lez v4, :cond_6

    .line 1493
    invoke-direct {p0, p1}, Lio/apptik/widget/MultiSlider;->getMostMovableThumb(Landroid/view/MotionEvent;)Lio/apptik/widget/MultiSlider$Thumb;

    move-result-object v4

    .line 1494
    iput-object v8, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    goto :goto_2

    :cond_6
    move-object v4, v8

    goto :goto_2

    .line 1458
    :cond_7
    :goto_0
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    float-to-int v4, v4

    invoke-direct {p0, v4}, Lio/apptik/widget/MultiSlider;->getClosestThumb(I)Ljava/util/LinkedList;

    move-result-object v4

    .line 1460
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isInScrollingContainer()Z

    move-result v10

    if-eqz v10, :cond_8

    iget-object v10, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_8

    iget-object v10, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    if-eqz v10, :cond_8

    if-lez v3, :cond_8

    .line 1463
    invoke-virtual {v10}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1464
    invoke-virtual {p0, v10}, Lio/apptik/widget/MultiSlider;->onStartTrackingTouch(Lio/apptik/widget/MultiSlider$Thumb;)V

    .line 1465
    iput-object v8, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    :cond_8
    if-eqz v4, :cond_a

    .line 1468
    invoke-virtual {v4}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a

    .line 1469
    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v10

    if-ne v10, v9, :cond_9

    .line 1470
    invoke-virtual {v4}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1471
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isInScrollingContainer()Z

    move-result v11

    if-eqz v11, :cond_b

    iget-object v11, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-nez v11, :cond_b

    .line 1472
    iput-object v4, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    goto :goto_1

    .line 1476
    :cond_9
    iput-object v4, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    :cond_a
    move-object v10, v8

    :cond_b
    :goto_1
    move-object v4, v10

    .line 1502
    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v10

    if-eqz v10, :cond_16

    if-eq v10, v9, :cond_12

    if-eq v10, v6, :cond_e

    const/4 v6, 0x3

    if-eq v10, v6, :cond_c

    if-eq v10, v7, :cond_16

    if-eq v10, v5, :cond_13

    goto/16 :goto_5

    .line 1571
    :cond_c
    iget-object p1, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    if-eqz p1, :cond_d

    .line 1572
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->onStopTrackingTouch()V

    .line 1573
    invoke-virtual {p0, v1}, Lio/apptik/widget/MultiSlider;->setPressed(Z)V

    .line 1575
    :cond_d
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    goto/16 :goto_5

    .line 1515
    :cond_e
    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 1517
    :goto_3
    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_10

    .line 1518
    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_f

    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v3}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_f

    .line 1520
    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v3}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {p0, v3}, Lio/apptik/widget/MultiSlider;->invalidate(Landroid/graphics/Rect;)V

    .line 1522
    :cond_f
    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/apptik/widget/MultiSlider$Thumb;

    iget-object v5, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    .line 1523
    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1522
    invoke-direct {p0, p1, v1, v5}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;ILio/apptik/widget/MultiSlider$Thumb;)I

    move-result v5

    invoke-direct {p0, v3, v5, v9}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_10
    int-to-float p1, v0

    int-to-float v0, v2

    .line 1527
    invoke-direct {p0, p1, v0, v4}, Lio/apptik/widget/MultiSlider;->setHotspot(FFLio/apptik/widget/MultiSlider$Thumb;)V

    goto/16 :goto_5

    .line 1529
    :cond_11
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 1530
    iget v3, p0, Lio/apptik/widget/MultiSlider;->mTouchDownX:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v3, p0, Lio/apptik/widget/MultiSlider;->mScaledTouchSlop:I

    int-to-float v3, v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_18

    .line 1531
    invoke-virtual {p0, v4}, Lio/apptik/widget/MultiSlider;->onStartTrackingTouch(Lio/apptik/widget/MultiSlider$Thumb;)V

    .line 1532
    iput-object v8, p0, Lio/apptik/widget/MultiSlider;->exactTouched:Ljava/util/LinkedList;

    .line 1533
    invoke-direct {p0, p1, v4}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result p1

    invoke-direct {p0, v4, p1, v9}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    int-to-float p1, v0

    int-to-float v0, v2

    .line 1534
    invoke-direct {p0, p1, v0, v4}, Lio/apptik/widget/MultiSlider;->setHotspot(FFLio/apptik/widget/MultiSlider$Thumb;)V

    goto :goto_5

    .line 1541
    :cond_12
    invoke-virtual {p0, v1}, Lio/apptik/widget/MultiSlider;->setPressed(Z)V

    :cond_13
    if-eqz v4, :cond_15

    .line 1545
    invoke-direct {p0, p1, v4}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result p1

    invoke-direct {p0, v4, p1, v9}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    int-to-float p1, v0

    int-to-float v0, v2

    .line 1546
    invoke-direct {p0, p1, v0, v4}, Lio/apptik/widget/MultiSlider;->setHotspot(FFLio/apptik/widget/MultiSlider$Thumb;)V

    .line 1548
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isPressed()Z

    move-result p1

    if-nez p1, :cond_14

    .line 1549
    invoke-virtual {p0, v9}, Lio/apptik/widget/MultiSlider;->setPressed(Z)V

    const/4 p1, 0x1

    goto :goto_4

    :cond_14
    const/4 p1, 0x0

    .line 1553
    :goto_4
    invoke-virtual {p0, v4}, Lio/apptik/widget/MultiSlider;->onStopTrackingTouch(Lio/apptik/widget/MultiSlider$Thumb;)V

    if-eqz p1, :cond_15

    .line 1555
    invoke-virtual {p0, v1}, Lio/apptik/widget/MultiSlider;->setPressed(Z)V

    .line 1568
    :cond_15
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    goto :goto_5

    .line 1505
    :cond_16
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->isInScrollingContainer()Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_17

    .line 1506
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    iput p1, p0, Lio/apptik/widget/MultiSlider;->mTouchDownX:F

    goto :goto_5

    .line 1508
    :cond_17
    invoke-virtual {p0, v4}, Lio/apptik/widget/MultiSlider;->onStartTrackingTouch(Lio/apptik/widget/MultiSlider$Thumb;)V

    .line 1509
    invoke-direct {p0, p1, v4}, Lio/apptik/widget/MultiSlider;->getValue(Landroid/view/MotionEvent;Lio/apptik/widget/MultiSlider$Thumb;)I

    move-result p1

    invoke-direct {p0, v4, p1, v9}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    int-to-float p1, v0

    int-to-float v0, v2

    .line 1510
    invoke-direct {p0, p1, v0, v4}, Lio/apptik/widget/MultiSlider;->setHotspot(FFLio/apptik/widget/MultiSlider$Thumb;)V

    :cond_18
    :goto_5
    return v9

    :cond_19
    :goto_6
    return v1
.end method

.method public removeThumb(I)Lio/apptik/widget/MultiSlider$Thumb;
    .locals 2

    .line 726
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    iget-object v1, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 727
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    .line 728
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/apptik/widget/MultiSlider$Thumb;

    .line 729
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    return-object p1
.end method

.method public removeThumb(Lio/apptik/widget/MultiSlider$Thumb;)Z
    .locals 1

    .line 713
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mDraggingThumbs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 714
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    move-result p1

    .line 715
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    return p1
.end method

.method public repositionThumbs()V
    .locals 4

    .line 524
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 526
    :cond_0
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 527
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    iget v1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    invoke-virtual {v0, v1}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 529
    :cond_1
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 530
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/apptik/widget/MultiSlider$Thumb;

    iget v2, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    invoke-virtual {v0, v2}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 532
    :cond_2
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_3

    .line 533
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    iget v3, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    sub-int/2addr v0, v3

    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    sub-int/2addr v3, v1

    div-int/2addr v0, v3

    .line 534
    iget v1, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    sub-int/2addr v1, v0

    .line 535
    iget-object v3, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    :goto_0
    if-lez v3, :cond_3

    .line 536
    iget-object v2, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/apptik/widget/MultiSlider$Thumb;

    invoke-virtual {v2, v1}, Lio/apptik/widget/MultiSlider$Thumb;->setValue(I)Lio/apptik/widget/MultiSlider$Thumb;

    sub-int/2addr v1, v0

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public setDrawThumbsApart(Z)V
    .locals 0

    .line 573
    iput-boolean p1, p0, Lio/apptik/widget/MultiSlider;->mDrawThumbsApart:Z

    return-void
.end method

.method public setKeyProgressIncrement(I)V
    .locals 0

    if-gez p1, :cond_0

    neg-int p1, p1

    .line 964
    :cond_0
    iput p1, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    return-void
.end method

.method public declared-synchronized setMax(I)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 985
    :try_start_0
    invoke-virtual {p0, p1, v0, v1}, Lio/apptik/widget/MultiSlider;->setMax(IZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 986
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMax(IZ)V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 995
    :try_start_0
    invoke-virtual {p0, p1, p2, v0}, Lio/apptik/widget/MultiSlider;->setMax(IZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 996
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMax(IZZ)V
    .locals 3

    monitor-enter p0

    .line 1007
    :try_start_0
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    if-ge p1, v0, :cond_0

    .line 1008
    iget p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    .line 1011
    :cond_0
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    if-eq p1, v0, :cond_6

    .line 1012
    iput p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    .line 1015
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    if-eqz p2, :cond_2

    .line 1017
    invoke-virtual {v1, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setMax(I)Lio/apptik/widget/MultiSlider$Thumb;

    goto :goto_1

    .line 1018
    :cond_2
    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getMax()I

    move-result v2

    if-le v2, p1, :cond_3

    .line 1019
    invoke-virtual {v1, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setMax(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 1022
    :cond_3
    :goto_1
    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v2

    if-le v2, p1, :cond_1

    const/4 v2, 0x0

    .line 1023
    invoke-direct {p0, v1, p1, v2}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    goto :goto_0

    :cond_4
    if-eqz p3, :cond_5

    .line 1029
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->repositionThumbs()V

    .line 1031
    :cond_5
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->postInvalidate()V

    .line 1034
    :cond_6
    iget p1, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    if-eqz p1, :cond_7

    iget p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    iget p2, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    div-int/2addr p1, p2

    const/16 p2, 0x14

    if-le p1, p2, :cond_8

    :cond_7
    const/4 p1, 0x1

    .line 1037
    iget p2, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    int-to-float p2, p2

    const/high16 p3, 0x41a00000    # 20.0f

    div-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lio/apptik/widget/MultiSlider;->setKeyProgressIncrement(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1039
    :cond_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public declared-synchronized setMin(I)V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1051
    :try_start_0
    invoke-virtual {p0, p1, v0, v1}, Lio/apptik/widget/MultiSlider;->setMin(IZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1052
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMin(IZ)V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 1061
    :try_start_0
    invoke-virtual {p0, p1, p2, v0}, Lio/apptik/widget/MultiSlider;->setMin(IZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1062
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMin(IZZ)V
    .locals 3

    monitor-enter p0

    .line 1073
    :try_start_0
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    if-le p1, v0, :cond_0

    .line 1074
    iget p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    .line 1077
    :cond_0
    iget v0, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    if-eq p1, v0, :cond_6

    .line 1078
    iput p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMin:I

    .line 1081
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    if-eqz p2, :cond_2

    .line 1083
    invoke-virtual {v1, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setMin(I)Lio/apptik/widget/MultiSlider$Thumb;

    goto :goto_1

    .line 1084
    :cond_2
    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getMin()I

    move-result v2

    if-ge v2, p1, :cond_3

    .line 1085
    invoke-virtual {v1, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setMin(I)Lio/apptik/widget/MultiSlider$Thumb;

    .line 1088
    :cond_3
    :goto_1
    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getValue()I

    move-result v2

    if-ge v2, p1, :cond_1

    const/4 v2, 0x0

    .line 1089
    invoke-direct {p0, v1, p1, v2}, Lio/apptik/widget/MultiSlider;->setThumbValue(Lio/apptik/widget/MultiSlider$Thumb;IZ)V

    goto :goto_0

    :cond_4
    if-eqz p3, :cond_5

    .line 1094
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->repositionThumbs()V

    .line 1096
    :cond_5
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->postInvalidate()V

    .line 1099
    :cond_6
    iget p1, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    if-eqz p1, :cond_7

    iget p1, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    iget p2, p0, Lio/apptik/widget/MultiSlider;->mKeyProgressIncrement:I

    div-int/2addr p1, p2

    const/16 p2, 0x14

    if-le p1, p2, :cond_8

    :cond_7
    const/4 p1, 0x1

    .line 1102
    iget p2, p0, Lio/apptik/widget/MultiSlider;->mScaleMax:I

    int-to-float p2, p2

    const/high16 p3, 0x41a00000    # 20.0f

    div-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lio/apptik/widget/MultiSlider;->setKeyProgressIncrement(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1104
    :cond_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public setNumberOfThumbs(I)Lio/apptik/widget/MultiSlider;
    .locals 1

    const/4 v0, 0x1

    .line 599
    invoke-virtual {p0, p1, v0}, Lio/apptik/widget/MultiSlider;->setNumberOfThumbs(IZ)Lio/apptik/widget/MultiSlider;

    move-result-object p1

    return-object p1
.end method

.method public setNumberOfThumbs(IZ)Lio/apptik/widget/MultiSlider;
    .locals 2

    .line 610
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->clearThumbs()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 612
    invoke-virtual {p0, v0}, Lio/apptik/widget/MultiSlider;->addThumb(I)Lio/apptik/widget/MultiSlider$Thumb;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    .line 616
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->repositionThumbs()V

    :cond_1
    return-object p0
.end method

.method public setOnThumbValueChangeListener(Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;)V
    .locals 0

    .line 548
    iput-object p1, p0, Lio/apptik/widget/MultiSlider;->mOnThumbValueChangeListener:Lio/apptik/widget/MultiSlider$OnThumbValueChangeListener;

    return-void
.end method

.method public setOnTrackingChangeListener(Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;)V
    .locals 0

    .line 557
    iput-object p1, p0, Lio/apptik/widget/MultiSlider;->mOnTrackingChangeListener:Lio/apptik/widget/MultiSlider$OnTrackingChangeListener;

    return-void
.end method

.method public setStep(I)V
    .locals 0

    .line 510
    iput p1, p0, Lio/apptik/widget/MultiSlider;->mStep:I

    return-void
.end method

.method public setStepsThumbsApart(I)V
    .locals 0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 496
    :cond_0
    iput p1, p0, Lio/apptik/widget/MultiSlider;->mStepsThumbsApart:I

    return-void
.end method

.method public setThumbOffset(I)V
    .locals 2

    .line 748
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    .line 749
    invoke-virtual {v1, p1}, Lio/apptik/widget/MultiSlider$Thumb;->setThumbOffset(I)Lio/apptik/widget/MultiSlider$Thumb;

    goto :goto_0

    .line 751
    :cond_0
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->invalidate()V

    return-void
.end method

.method public setTrackDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    .line 761
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    if-eq p1, v0, :cond_0

    const/4 v1, 0x0

    .line 762
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 769
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 775
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getMinimumHeight()I

    move-result v1

    .line 776
    iget v2, p0, Lio/apptik/widget/MultiSlider;->mMaxHeight:I

    if-ge v2, v1, :cond_1

    .line 777
    iput v1, p0, Lio/apptik/widget/MultiSlider;->mMaxHeight:I

    .line 778
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->requestLayout()V

    .line 781
    :cond_1
    iput-object p1, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 784
    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Lio/apptik/widget/MultiSlider;->getHeight()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lio/apptik/widget/MultiSlider;->updateTrackBounds(II)V

    .line 785
    invoke-direct {p0}, Lio/apptik/widget/MultiSlider;->updateTrackState()V

    :cond_2
    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .locals 4

    .line 1113
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mThumbs:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/apptik/widget/MultiSlider$Thumb;

    .line 1114
    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Lio/apptik/widget/MultiSlider$Thumb;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-ne p1, v1, :cond_0

    return v2

    .line 1116
    :cond_1
    iget-object v0, p0, Lio/apptik/widget/MultiSlider;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_3

    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_0
    return v2
.end method
