.class Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;
.super Ljava/lang/Object;
.source "SlidingTabLayoutMyMiX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/example/android/common/view/SlidingTabLayoutMyMiX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TabClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;


# direct methods
.method private constructor <init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;Lcom/example/android/common/view/SlidingTabLayoutMyMiX$1;)V
    .locals 0

    .line 346
    invoke-direct {p0, p1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;-><init>(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x0

    .line 349
    :goto_0
    iget-object v1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v1

    invoke-virtual {v1}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 350
    iget-object v1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {v1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$200(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Lcom/example/android/common/view/SlidingTabStripMyMiX;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/example/android/common/view/SlidingTabStripMyMiX;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne p1, v1, :cond_0

    .line 351
    iget-object p1, p0, Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabClickListener;->this$0:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    invoke-static {p1}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->access$500(Lcom/example/android/common/view/SlidingTabLayoutMyMiX;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
