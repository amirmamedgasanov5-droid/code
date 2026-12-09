.class public Lcom/example/android/common/view/SlidingTabLayoutMyMiX;
.super Landroid/widget/HorizontalScrollView;
.source "SlidingTabLayoutMyMiX.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;,
        Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;,
        Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabColorizer;
    }
.end annotation


# static fields
.field private static final TAB_VIEW_PADDING_DIPS:I = 0x8

.field private static final TAB_VIEW_TEXT_SIZE_SP:I = 0xc

.field private static final TITLE_OFFSET_DIPS:I = 0x18


# instance fields
.field private mContentDescriptions:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDistributeEvenly:Z

.field private final mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

.field private mTabViewLayoutId:I

.field private mTabViewTextViewId:I

.field private mTitleOffset:I

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 91
    invoke-direct {p0, p1, v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 96
    invoke-direct {p0, p1, p2, v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 100
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 85
    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mContentDescriptions:Landroid/util/SparseArray;

    const/4 p2, 0x0

    .line 103
    invoke-virtual {p0, p2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->setHorizontalScrollBarEnabled(Z)V

    const/4 p2, 0x1

    .line 105
    invoke-virtual {p0, p2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->setFillViewport(Z)V

    .line 107
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x41c00000    # 24.0f

    mul-float p2, p2, p3

    float-to-int p2, p2

    iput p2, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTitleOffset:I

    .line 109
    new-instance p2, Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-direct {p2, p1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    .line 110
    iget-object p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-virtual {p0, p1, p2, p3}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->addView(Landroid/view/View;II)V

    return-void
.end method

.method static synthetic access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    return-object p0
.end method

.method static synthetic access$300(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;II)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->scrollToTab(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-object p0
.end method

.method static synthetic access$500(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method private populateTabStrip()V
    .locals 9

    .line 213
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    .line 214
    new-instance v1, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;-><init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;Lcom/example/android/common/view/SlidingTabLayoutMyMiX$1;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 216
    :goto_0
    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v5

    if-ge v4, v5, :cond_6

    .line 220
    iget v5, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabViewLayoutId:I

    if-eqz v5, :cond_0

    .line 222
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    iget v6, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabViewLayoutId:I

    iget-object v7, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v5, v6, v7, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v5

    .line 224
    iget v6, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabViewTextViewId:I

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    goto :goto_1

    :cond_0
    move-object v5, v2

    move-object v6, v5

    :goto_1
    if-nez v5, :cond_1

    .line 228
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->createDefaultTabView(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v5

    :cond_1
    if-nez v6, :cond_2

    .line 231
    const-class v7, Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 232
    move-object v6, v5

    check-cast v6, Landroid/widget/TextView;

    .line 235
    :cond_2
    iget-boolean v7, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mDistributeEvenly:Z

    if-eqz v7, :cond_3

    .line 236
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 237
    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/high16 v8, 0x3f800000    # 1.0f

    .line 238
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 241
    :cond_3
    invoke-virtual {v0, v4}, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    invoke-virtual {v5, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    iget-object v6, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mContentDescriptions:Landroid/util/SparseArray;

    invoke-virtual {v6, v4, v2}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_4

    .line 245
    invoke-virtual {v5, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 248
    :cond_4
    iget-object v6, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v6, v5}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->addView(Landroid/view/View;)V

    .line 249
    iget-object v6, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v6}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v6

    if-ne v4, v6, :cond_5

    const/4 v6, 0x1

    .line 250
    invoke-virtual {v5, v6}, Landroid/view/View;->setSelected(Z)V

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method private scrollToTab(II)V
    .locals 1

    .line 279
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v0}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_3

    if-ltz p1, :cond_3

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v0, p1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 286
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    add-int/2addr v0, p2

    if-gtz p1, :cond_1

    if-lez p2, :cond_2

    .line 290
    :cond_1
    iget p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTitleOffset:I

    sub-int/2addr v0, p1

    :cond_2
    const/4 p1, 0x0

    .line 293
    invoke-virtual {p0, v0, p1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->scrollTo(II)V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method protected createDefaultTabView(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 4

    .line 188
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    .line 189
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    .line 190
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 193
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_1:Ljava/lang/String;

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    const/4 v1, 0x1

    .line 194
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 p1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x1a000000

    .line 195
    invoke-virtual {v0, v2, p1, p1, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 197
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 201
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x101030e

    invoke-virtual {v2, v3, p1, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 203
    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 206
    invoke-virtual {p0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float p1, p1, v1

    float-to-int p1, p1

    .line 207
    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 271
    invoke-super {p0}, Landroid/widget/HorizontalScrollView;->onAttachedToWindow()V

    .line 273
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_0

    .line 274
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->scrollToTab(II)V

    :cond_0
    return-void
.end method

.method public setContentDescription(ILjava/lang/String;)V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mContentDescriptions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public setCustomTabColorizer(Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabColorizer;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v0, p1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->setCustomTabColorizer(Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabColorizer;)V

    return-void
.end method

.method public setCustomTabView(II)V
    .locals 0

    .line 165
    iput p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabViewLayoutId:I

    .line 166
    iput p2, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabViewTextViewId:I

    return-void
.end method

.method public setDistributeEvenly(Z)V
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mDistributeEvenly:Z

    return-void
.end method

.method public varargs setDividerColors([I)V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v0, p1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->setDividerColors([I)V

    return-void
.end method

.method public setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-void
.end method

.method public varargs setSelectedIndicatorColors([I)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v0, p1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->setSelectedIndicatorColors([I)V

    return-void
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mTabStrip:Lcom/example/android/common/view/SlidingTabStripMyMiX;

    invoke-virtual {v0}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->removeAllViews()V

    .line 176
    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_0

    .line 178
    new-instance v0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;-><init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;Lcom/example/android/common/view/SlidingTabLayoutMyMiX$1;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 179
    invoke-direct {p0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->populateTabStrip()V

    :cond_0
    return-void
.end method
