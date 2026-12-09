.class public Ling/galgaev/quran/animation/pager_animation_parlx;
.super Ljava/lang/Object;
.source "pager_animation_parlx.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$PageTransformer;


# instance fields
.field private border:I

.field private id:I

.field private speed:F


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->border:I

    const v0, 0x3e4ccccd    # 0.2f

    .line 10
    iput v0, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->speed:F

    .line 14
    iput p1, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->id:I

    return-void
.end method


# virtual methods
.method public setBorder(I)V
    .locals 0

    .line 40
    iput p1, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->border:I

    return-void
.end method

.method public setSpeed(F)V
    .locals 0

    .line 44
    iput p1, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->speed:F

    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
    .locals 4

    .line 21
    iget v0, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->id:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v1, p2, v1

    if-lez v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p2, v1

    if-gez v2, :cond_1

    .line 25
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p2

    .line 26
    iget v3, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->speed:F

    mul-float v2, v2, v3

    neg-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 27
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v2, p0, Ling/galgaev/quran/animation/pager_animation_parlx;->border:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/4 v2, 0x0

    cmpl-float p2, p2, v2

    if-nez p2, :cond_0

    .line 29
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 30
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 33
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    :cond_1
    :goto_0
    return-void
.end method
