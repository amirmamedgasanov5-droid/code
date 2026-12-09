.class public Ling/galgaev/quran/common/FABS_Common;
.super Ljava/lang/Object;
.source "FABS_Common.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field act:Landroid/app/Activity;

.field click:Landroid/view/View$OnClickListener;

.field ctx:Landroid/content/Context;

.field private fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field private fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field private fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field private fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field hide_fab_1:Landroid/view/animation/Animation;

.field hide_fab_2:Landroid/view/animation/Animation;

.field hide_fab_3:Landroid/view/animation/Animation;

.field private isMenusShowing:Z

.field private isShowFloatSubMenu:Z

.field show_fab_1:Landroid/view/animation/Animation;

.field show_fab_2:Landroid/view/animation/Animation;

.field show_fab_3:Landroid/view/animation/Animation;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isMenusShowing:Z

    .line 28
    iput-object p1, p0, Ling/galgaev/quran/common/FABS_Common;->ctx:Landroid/content/Context;

    .line 29
    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    .line 31
    iget-object p1, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    check-cast p1, Landroid/view/View$OnClickListener;

    iput-object p1, p0, Ling/galgaev/quran/common/FABS_Common;->click:Landroid/view/View$OnClickListener;

    .line 33
    invoke-direct {p0}, Ling/galgaev/quran/common/FABS_Common;->floatingActionButtons()V

    return-void
.end method

.method private animateFall(Landroid/view/View;)V
    .locals 1

    .line 183
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private animateUp(Landroid/view/View;)V
    .locals 1

    .line 188
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private floatingActionButtons()V
    .locals 2

    .line 39
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    const v1, 0x7f0900e6

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 40
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, p0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f010016

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->show_fab_1:Landroid/view/animation/Animation;

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f010015

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->hide_fab_1:Landroid/view/animation/Animation;

    .line 48
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f010018

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->show_fab_2:Landroid/view/animation/Animation;

    .line 49
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f010017

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->hide_fab_2:Landroid/view/animation/Animation;

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f01001a

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->show_fab_3:Landroid/view/animation/Animation;

    .line 51
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f010019

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->hide_fab_3:Landroid/view/animation/Animation;

    .line 54
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    const v1, 0x7f0900e7

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 55
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    const v1, 0x7f0900e8

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 56
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->act:Landroid/app/Activity;

    const v1, 0x7f0900e9

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 58
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, p0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 59
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, p0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, p0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private floatingSubMenuMoving()V
    .locals 5

    .line 66
    iget-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isShowFloatSubMenu:Z

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/high16 v2, 0x3e800000    # 0.25f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const v3, 0x3fd9999a    # 1.7f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isShowFloatSubMenu:Z

    .line 68
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v4, p0, Ling/galgaev/quran/common/FABS_Common;->hide_fab_1:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0, v4, v3, v2}, Ling/galgaev/quran/common/FABS_Common;->hideSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v4, p0, Ling/galgaev/quran/common/FABS_Common;->hide_fab_2:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0, v4, v1, v1}, Ling/galgaev/quran/common/FABS_Common;->hideSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V

    .line 70
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v1, p0, Ling/galgaev/quran/common/FABS_Common;->hide_fab_3:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0, v1, v2, v3}, Ling/galgaev/quran/common/FABS_Common;->hideSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isShowFloatSubMenu:Z

    .line 73
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v4, p0, Ling/galgaev/quran/common/FABS_Common;->show_fab_1:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0, v4, v3, v2}, Ling/galgaev/quran/common/FABS_Common;->showSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v4, p0, Ling/galgaev/quran/common/FABS_Common;->show_fab_2:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0, v4, v1, v1}, Ling/galgaev/quran/common/FABS_Common;->showSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V

    .line 75
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v1, p0, Ling/galgaev/quran/common/FABS_Common;->show_fab_3:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0, v1, v2, v3}, Ling/galgaev/quran/common/FABS_Common;->showSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public hideMain()V
    .locals 1

    .line 127
    iget-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isShowFloatSubMenu:Z

    if-eqz v0, :cond_0

    .line 128
    invoke-direct {p0}, Ling/galgaev/quran/common/FABS_Common;->floatingSubMenuMoving()V

    .line 130
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->hide()V

    .line 132
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    .line 133
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    .line 134
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    return-void
.end method

.method hideSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V
    .locals 3

    .line 107
    invoke-virtual {p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 109
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    mul-float v2, v2, p3

    float-to-int p3, v2

    sub-int/2addr v1, p3

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 110
    iget p3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    mul-float v1, v1, p4

    float-to-int p4, v1

    sub-int/2addr p3, p4

    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 111
    invoke-virtual {p1, v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    invoke-virtual {p1, p2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 p2, 0x0

    .line 113
    invoke-virtual {p1, p2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setClickable(Z)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 141
    invoke-direct {p0}, Ling/galgaev/quran/common/FABS_Common;->floatingSubMenuMoving()V

    .line 142
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->click:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method public scrollClose()V
    .locals 1

    .line 149
    iget-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isMenusShowing:Z

    if-eqz v0, :cond_1

    .line 151
    iget-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isShowFloatSubMenu:Z

    if-eqz v0, :cond_0

    .line 152
    invoke-direct {p0}, Ling/galgaev/quran/common/FABS_Common;->floatingSubMenuMoving()V

    .line 155
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    .line 156
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    .line 157
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    .line 158
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateFall(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 161
    iput-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isMenusShowing:Z

    :cond_1
    return-void
.end method

.method public scrollShow()V
    .locals 1

    .line 170
    iget-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isMenusShowing:Z

    if-nez v0, :cond_0

    .line 172
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    .line 173
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    .line 174
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    .line 175
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    const/4 v0, 0x1

    .line 177
    iput-boolean v0, p0, Ling/galgaev/quran/common/FABS_Common;->isMenusShowing:Z

    :cond_0
    return-void
.end method

.method public showMain()V
    .locals 1

    .line 118
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab_Main:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->show()V

    .line 120
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab1:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    .line 121
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab2:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    .line 122
    iget-object v0, p0, Ling/galgaev/quran/common/FABS_Common;->fab3:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/FABS_Common;->animateUp(Landroid/view/View;)V

    return-void
.end method

.method showSubMenu(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/animation/Animation;Ljava/lang/Float;Ljava/lang/Float;)V
    .locals 3

    .line 92
    invoke-virtual {p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 97
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    mul-float v2, v2, p3

    float-to-int p3, v2

    add-int/2addr v1, p3

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 98
    iget p3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    mul-float v1, v1, p4

    float-to-int p4, v1

    add-int/2addr p3, p4

    iput p3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 99
    invoke-virtual {p1, v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    invoke-virtual {p1, p2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 p2, 0x1

    .line 101
    invoke-virtual {p1, p2}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setClickable(Z)V

    return-void
.end method
