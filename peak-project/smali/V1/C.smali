.class public final LV1/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final a:LV1/z;

.field public b:LV1/V;


# direct methods
.method public constructor <init>(Landroid/view/View;LV1/z;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LV1/C;->a:LV1/z;

    sget-object p2, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static {p1}, LV1/s;->a(Landroid/view/View;)LV1/V;

    move-result-object p1

    if-eqz p1, :cond_2

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p2, v0, :cond_0

    new-instance p2, LV1/K;

    invoke-direct {p2, p1}, LV1/K;-><init>(LV1/V;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x1d

    if-lt p2, v0, :cond_1

    new-instance p2, LV1/J;

    invoke-direct {p2, p1}, LV1/J;-><init>(LV1/V;)V

    goto :goto_0

    :cond_1
    new-instance p2, LV1/I;

    invoke-direct {p2, p1}, LV1/I;-><init>(LV1/V;)V

    :goto_0
    invoke-virtual {p2}, LV1/L;->b()LV1/V;

    move-result-object p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    iput-object p1, p0, LV1/C;->b:LV1/V;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    const/16 v1, 0x8

    const/4 v2, 0x1

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->isLaidOut()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static/range {p1 .. p2}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v1

    iput-object v1, v0, LV1/C;->b:LV1/V;

    invoke-static/range {p1 .. p2}, LV1/D;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_0
    invoke-static/range {p1 .. p2}, LV1/V;->c(Landroid/view/View;Landroid/view/WindowInsets;)LV1/V;

    move-result-object v9

    iget-object v3, v0, LV1/C;->b:LV1/V;

    if-nez v3, :cond_1

    sget-object v3, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static/range {p1 .. p1}, LV1/s;->a(Landroid/view/View;)LV1/V;

    move-result-object v3

    iput-object v3, v0, LV1/C;->b:LV1/V;

    :cond_1
    iget-object v3, v0, LV1/C;->b:LV1/V;

    if-nez v3, :cond_2

    iput-object v9, v0, LV1/C;->b:LV1/V;

    invoke-static/range {p1 .. p2}, LV1/D;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_2
    invoke-static/range {p1 .. p1}, LV1/D;->j(Landroid/view/View;)LV1/z;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-object v3, v3, LV1/z;->I:Landroid/view/WindowInsets;

    invoke-static {v3, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static/range {p1 .. p2}, LV1/D;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_3
    iget-object v3, v0, LV1/C;->b:LV1/V;

    move v6, v2

    const/4 v5, 0x0

    :goto_0
    iget-object v10, v9, LV1/V;->a:LV1/S;

    const/16 v11, 0x100

    if-gt v6, v11, :cond_5

    invoke-virtual {v10, v6}, LV1/S;->g(I)LN1/b;

    move-result-object v10

    iget-object v11, v3, LV1/V;->a:LV1/S;

    invoke-virtual {v11, v6}, LV1/S;->g(I)LN1/b;

    move-result-object v11

    invoke-virtual {v10, v11}, LN1/b;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4

    or-int/2addr v5, v6

    :cond_4
    shl-int/2addr v6, v2

    goto :goto_0

    :cond_5
    if-nez v5, :cond_6

    invoke-static/range {p1 .. p2}, LV1/D;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_6
    iget-object v6, v0, LV1/C;->b:LV1/V;

    and-int/lit8 v2, v5, 0x8

    if-eqz v2, :cond_8

    invoke-virtual {v10, v1}, LV1/S;->g(I)LN1/b;

    move-result-object v2

    iget v2, v2, LN1/b;->d:I

    iget-object v3, v6, LV1/V;->a:LV1/S;

    invoke-virtual {v3, v1}, LV1/S;->g(I)LN1/b;

    move-result-object v1

    iget v1, v1, LN1/b;->d:I

    if-le v2, v1, :cond_7

    sget-object v1, LV1/D;->e:Landroid/view/animation/PathInterpolator;

    goto :goto_1

    :cond_7
    sget-object v1, LV1/D;->f:Lp2/a;

    goto :goto_1

    :cond_8
    sget-object v1, LV1/D;->g:Landroid/view/animation/DecelerateInterpolator;

    :goto_1
    new-instance v11, LV1/H;

    const-wide/16 v2, 0xa0

    invoke-direct {v11, v5, v1, v2, v3}, LV1/H;-><init>(ILandroid/view/animation/Interpolator;J)V

    iget-object v1, v11, LV1/H;->a:LV1/G;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LV1/G;->d(F)V

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iget-object v2, v11, LV1/H;->a:LV1/G;

    invoke-virtual {v2}, LV1/G;->a()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v12

    invoke-virtual {v10, v5}, LV1/S;->g(I)LN1/b;

    move-result-object v1

    iget-object v2, v6, LV1/V;->a:LV1/S;

    invoke-virtual {v2, v5}, LV1/S;->g(I)LN1/b;

    move-result-object v2

    iget v3, v1, LN1/b;->a:I

    iget v10, v2, LN1/b;->a:I

    invoke-static {v3, v10}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v10, v1, LN1/b;->b:I

    iget v13, v2, LN1/b;->b:I

    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v14

    iget v15, v1, LN1/b;->c:I

    iget v4, v2, LN1/b;->c:I

    invoke-static {v15, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    move-object/from16 v16, v12

    iget v12, v1, LN1/b;->d:I

    move/from16 v17, v5

    iget v5, v2, LN1/b;->d:I

    move-object/from16 v18, v6

    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v3, v14, v0, v6}, LN1/b;->b(IIII)LN1/b;

    move-result-object v0

    iget v1, v1, LN1/b;->a:I

    iget v2, v2, LN1/b;->a:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, LN1/b;->b(IIII)LN1/b;

    move-result-object v1

    new-instance v10, Lo0/p;

    const/16 v2, 0xe

    invoke-direct {v10, v0, v2, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 v0, 0x0

    invoke-static {v7, v11, v8, v0}, LV1/D;->f(Landroid/view/View;LV1/H;Landroid/view/WindowInsets;Z)V

    new-instance v0, LV1/A;

    move-object v1, v0

    move-object v2, v11

    move-object v3, v9

    move-object/from16 v4, v18

    move/from16 v5, v17

    move-object/from16 v6, p1

    invoke-direct/range {v1 .. v6}, LV1/A;-><init>(LV1/H;LV1/V;LV1/V;ILandroid/view/View;)V

    move-object/from16 v5, v16

    invoke-virtual {v5, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, LV1/B;

    invoke-direct {v0, v11, v7}, LV1/B;-><init>(LV1/H;Landroid/view/View;)V

    invoke-virtual {v5, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, LP3/R7;

    const/4 v6, 0x1

    move-object v1, v0

    move-object/from16 v2, p1

    move-object v3, v11

    move-object v4, v10

    invoke-direct/range {v1 .. v6}, LP3/R7;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    if-eqz v7, :cond_9

    new-instance v1, LV1/i;

    invoke-direct {v1, v7, v0}, LV1/i;-><init>(Landroid/view/View;Ljava/lang/Runnable;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    invoke-virtual {v7, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    move-object/from16 v0, p0

    iput-object v9, v0, LV1/C;->b:LV1/V;

    invoke-static/range {p1 .. p2}, LV1/D;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v1

    return-object v1

    :cond_9
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "view == null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
