.class public final LV1/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:LV1/H;

.field public final synthetic b:LV1/V;

.field public final synthetic c:LV1/V;

.field public final synthetic d:I

.field public final synthetic e:Landroid/view/View;


# direct methods
.method public constructor <init>(LV1/H;LV1/V;LV1/V;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV1/A;->a:LV1/H;

    iput-object p2, p0, LV1/A;->b:LV1/V;

    iput-object p3, p0, LV1/A;->c:LV1/V;

    iput p4, p0, LV1/A;->d:I

    iput-object p5, p0, LV1/A;->e:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 16

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result v2

    iget-object v3, v0, LV1/A;->a:LV1/H;

    iget-object v4, v3, LV1/H;->a:LV1/G;

    invoke-virtual {v4, v2}, LV1/G;->d(F)V

    iget-object v2, v3, LV1/H;->a:LV1/G;

    invoke-virtual {v2}, LV1/G;->b()F

    move-result v2

    sget-object v4, LV1/D;->e:Landroid/view/animation/PathInterpolator;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v5, v0, LV1/A;->b:LV1/V;

    const/16 v6, 0x1e

    if-lt v4, v6, :cond_0

    new-instance v4, LV1/K;

    invoke-direct {v4, v5}, LV1/K;-><init>(LV1/V;)V

    goto :goto_0

    :cond_0
    const/16 v6, 0x1d

    if-lt v4, v6, :cond_1

    new-instance v4, LV1/J;

    invoke-direct {v4, v5}, LV1/J;-><init>(LV1/V;)V

    goto :goto_0

    :cond_1
    new-instance v4, LV1/I;

    invoke-direct {v4, v5}, LV1/I;-><init>(LV1/V;)V

    :goto_0
    const/4 v6, 0x1

    :goto_1
    const/16 v7, 0x100

    if-gt v6, v7, :cond_3

    iget v7, v0, LV1/A;->d:I

    and-int/2addr v7, v6

    iget-object v8, v5, LV1/V;->a:LV1/S;

    if-nez v7, :cond_2

    invoke-virtual {v8, v6}, LV1/S;->g(I)LN1/b;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, LV1/L;->c(ILN1/b;)V

    move/from16 p1, v2

    move-object v8, v3

    :goto_2
    const/4 v1, 0x1

    goto :goto_3

    :cond_2
    invoke-virtual {v8, v6}, LV1/S;->g(I)LN1/b;

    move-result-object v7

    iget-object v8, v0, LV1/A;->c:LV1/V;

    iget-object v8, v8, LV1/V;->a:LV1/S;

    invoke-virtual {v8, v6}, LV1/S;->g(I)LN1/b;

    move-result-object v8

    iget v9, v7, LN1/b;->a:I

    iget v10, v8, LN1/b;->a:I

    sub-int/2addr v9, v10

    int-to-float v9, v9

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float/2addr v10, v2

    mul-float/2addr v9, v10

    float-to-double v11, v9

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    add-double/2addr v11, v13

    double-to-int v9, v11

    iget v11, v7, LN1/b;->b:I

    iget v12, v8, LN1/b;->b:I

    sub-int/2addr v11, v12

    int-to-float v11, v11

    mul-float/2addr v11, v10

    float-to-double v11, v11

    add-double/2addr v11, v13

    double-to-int v11, v11

    iget v12, v7, LN1/b;->c:I

    iget v15, v8, LN1/b;->c:I

    sub-int/2addr v12, v15

    int-to-float v12, v12

    mul-float/2addr v12, v10

    move/from16 p1, v2

    float-to-double v1, v12

    add-double/2addr v1, v13

    double-to-int v1, v1

    iget v2, v7, LN1/b;->d:I

    iget v8, v8, LN1/b;->d:I

    sub-int/2addr v2, v8

    int-to-float v2, v2

    mul-float/2addr v2, v10

    move-object v8, v3

    float-to-double v2, v2

    add-double/2addr v2, v13

    double-to-int v2, v2

    invoke-static {v7, v9, v11, v1, v2}, LV1/V;->a(LN1/b;IIII)LN1/b;

    move-result-object v1

    invoke-virtual {v4, v6, v1}, LV1/L;->c(ILN1/b;)V

    goto :goto_2

    :goto_3
    shl-int/2addr v6, v1

    move/from16 v2, p1

    move-object v3, v8

    goto :goto_1

    :cond_3
    move-object v8, v3

    invoke-virtual {v4}, LV1/L;->b()LV1/V;

    move-result-object v1

    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iget-object v3, v0, LV1/A;->e:Landroid/view/View;

    invoke-static {v3, v1, v2}, LV1/D;->g(Landroid/view/View;LV1/V;Ljava/util/List;)V

    return-void
.end method
