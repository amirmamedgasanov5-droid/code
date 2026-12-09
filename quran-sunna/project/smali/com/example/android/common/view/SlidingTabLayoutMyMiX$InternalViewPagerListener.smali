.class Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;
.super Ljava/lang/Object;
.source "SlidingTabLayoutMyMiX.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/example/android/common/view/SlidingTabLayoutMyMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalViewPagerListener"
.end annotation


# instance fields
.field private mScrollState:I

.field final synthetic this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;


# direct methods
.method private constructor <init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;Lcom/example/android/common/view/SlidingTabLayoutMyMiX$1;)V
    .locals 0

    .line 297
    invoke-direct {p0, p1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;-><init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 1

    .line 323
    iput p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->mScrollState:I

    .line 325
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_0
    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v0

    invoke-virtual {v0}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_2

    if-ltz p1, :cond_2

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 307
    :cond_0
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->onViewPagerPageChanged(IF)V

    .line 309
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 311
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p2

    float-to-int v0, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 313
    :goto_0
    iget-object v1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v1, p1, v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$300(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;II)V

    .line 315
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 316
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_2
    :goto_1
    return-void
.end method

.method public onPageSelected(I)V
    .locals 4

    .line 332
    iget v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->mScrollState:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 333
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->onViewPagerPageChanged(IF)V

    .line 334
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0, p1, v1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$300(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;II)V

    :cond_0
    const/4 v0, 0x0

    .line 336
    :goto_0
    iget-object v2, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v2

    invoke-virtual {v2}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 337
    iget-object v2, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-ne p1, v0, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 339
    :cond_2
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 340
    iget-object v0, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$InternalViewPagerListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v0}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$400(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_3
    return-void
.end method
