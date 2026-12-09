.class public Lcom/example/android/common/logger/LogFragment;
.super Landroidx/fragment/app/Fragment;
.source "LogFragment.java"


# instance fields
.field private mLogView:Lcom/example/android/common/logger/LogView;

.field private mScrollView:Landroid/widget/ScrollView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/example/android/common/logger/LogFragment;)Landroid/widget/ScrollView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/example/android/common/logger/LogFragment;->mScrollView:Landroid/widget/ScrollView;

    return-object p0
.end method


# virtual methods
.method public getLogView()Lcom/example/android/common/logger/LogView;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    return-object v0
.end method

.method public inflateViews()Landroid/view/View;
    .locals 4

    .line 58
    new-instance v0, Landroid/widget/ScrollView;

    invoke-virtual {p0}, Lcom/example/android/common/logger/LogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mScrollView:Landroid/widget/ScrollView;

    .line 59
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 62
    iget-object v1, p0, Lcom/example/android/common/logger/LogFragment;->mScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    new-instance v1, Lcom/example/android/common/logger/LogView;

    invoke-virtual {p0}, Lcom/example/android/common/logger/LogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/example/android/common/logger/LogView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    .line 65
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, -0x2

    .line 66
    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 67
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    invoke-virtual {v0, v1}, Lcom/example/android/common/logger/LogView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/example/android/common/logger/LogView;->setClickable(Z)V

    .line 69
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    invoke-virtual {v0, v1}, Lcom/example/android/common/logger/LogView;->setFocusable(Z)V

    .line 70
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Lcom/example/android/common/logger/LogView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 74
    invoke-virtual {p0}, Lcom/example/android/common/logger/LogFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-double v0, v0

    const/16 v2, 0x10

    int-to-double v2, v2

    .line 75
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v0

    double-to-int v0, v2

    .line 76
    iget-object v1, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    invoke-virtual {v1, v0, v0, v0, v0}, Lcom/example/android/common/logger/LogView;->setPadding(IIII)V

    .line 77
    iget-object v1, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    invoke-virtual {v1, v0}, Lcom/example/android/common/logger/LogView;->setCompoundDrawablePadding(I)V

    .line 79
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Lcom/example/android/common/logger/LogView;->setGravity(I)V

    .line 80
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    invoke-virtual {p0}, Lcom/example/android/common/logger/LogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x10300ff

    invoke-virtual {v0, v1, v2}, Lcom/example/android/common/logger/LogView;->setTextAppearance(Landroid/content/Context;I)V

    .line 82
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mScrollView:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 83
    iget-object v0, p0, Lcom/example/android/common/logger/LogFragment;->mScrollView:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 90
    invoke-virtual {p0}, Lcom/example/android/common/logger/LogFragment;->inflateViews()Landroid/view/View;

    move-result-object p1

    .line 92
    iget-object p2, p0, Lcom/example/android/common/logger/LogFragment;->mLogView:Lcom/example/android/common/logger/LogView;

    new-instance p3, Lcom/example/android/common/logger/LogFragment$1;

    invoke-direct {p3, p0}, Lcom/example/android/common/logger/LogFragment$1;-><init>(Lcom/example/android/common/logger/LogFragment;)V

    invoke-virtual {p2, p3}, Lcom/example/android/common/logger/LogView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-object p1
.end method
