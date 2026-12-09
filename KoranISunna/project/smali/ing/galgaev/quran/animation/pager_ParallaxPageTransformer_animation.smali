.class public Ling/galgaev/quran/animation/pager_ParallaxPageTransformer_animation;
.super Ljava/lang/Object;
.source "pager_ParallaxPageTransformer_animation.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$PageTransformer;


# instance fields
.field id:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Ling/galgaev/quran/animation/pager_ParallaxPageTransformer_animation;->id:I

    return-void
.end method


# virtual methods
.method public transformPage(Landroid/view/View;F)V
    .locals 4

    .line 15
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 17
    iget v1, p0, Ling/galgaev/quran/animation/pager_ParallaxPageTransformer_animation;->id:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, -0x40800000    # -1.0f

    cmpg-float v3, p2, v3

    if-gez v3, :cond_0

    .line 23
    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_0
    cmpg-float v3, p2, v2

    if-gtz v3, :cond_1

    neg-float p1, p2

    .line 27
    div-int/lit8 v0, v0, 0x2

    int-to-float p2, v0

    mul-float p1, p1, p2

    invoke-virtual {v1, p1}, Landroid/view/View;->setTranslationX(F)V

    goto :goto_0

    .line 31
    :cond_1
    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    return-void
.end method
