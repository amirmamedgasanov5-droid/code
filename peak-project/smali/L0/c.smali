.class public final LL0/c;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LL0/c;->I:I

    iput-object p1, p0, LL0/c;->J:Ljava/lang/Object;

    iput-object p3, p0, LL0/c;->K:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lx2/m;Lx2/k;Z)V
    .locals 0

    const/16 p3, 0x9

    iput p3, p0, LL0/c;->I:I

    .line 2
    iput-object p1, p0, LL0/c;->J:Ljava/lang/Object;

    iput-object p2, p0, LL0/c;->K:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 9

    iget v0, p0, LL0/c;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, Ly2/p;

    iget-object v1, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v1, Lx2/k;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ly2/p;->e(Lx2/k;Z)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v0, Lx2/k;

    iget-object v1, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v1, Lx2/m;

    invoke-virtual {v1, v0}, Lx2/m;->d(Lx2/k;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, LK4/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/c;

    if-nez v0, :cond_3

    :cond_0
    iget-object v0, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v0, Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    iget-boolean v1, v1, LH0/p;->V:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_2

    iget-wide v0, v0, Le1/X;->K:J

    invoke-static {v0, v1}, LO3/C;->a(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    :cond_3
    :goto_1
    return-object v0

    :pswitch_2
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, Lh1/H0;

    iget-object v1, v0, Lh1/H0;->M:Lo1/h;

    iget-object v2, v0, Lh1/H0;->N:Lo1/h;

    iget-object v3, v0, Lh1/H0;->K:Ljava/lang/Float;

    iget-object v4, v0, Lh1/H0;->L:Ljava/lang/Float;

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    if-eqz v3, :cond_4

    iget-object v6, v1, Lo1/h;->a:LK4/a;

    invoke-interface {v6}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    sub-float/2addr v6, v3

    goto :goto_2

    :cond_4
    move v6, v5

    :goto_2
    if-eqz v2, :cond_5

    if-eqz v4, :cond_5

    iget-object v3, v2, Lo1/h;->a:LK4/a;

    invoke-interface {v3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v3, v4

    goto :goto_3

    :cond_5
    move v3, v5

    :goto_3
    cmpg-float v4, v6, v5

    if-nez v4, :cond_6

    cmpg-float v3, v3, v5

    if-nez v3, :cond_6

    goto :goto_4

    :cond_6
    iget v3, v0, Lh1/H0;->I:I

    iget-object v4, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v4, Lh1/B;

    invoke-virtual {v4, v3}, Lh1/B;->w(I)I

    move-result v3

    invoke-virtual {v4}, Lh1/B;->o()LO/m;

    move-result-object v5

    iget v6, v4, Lh1/B;->n:I

    invoke-virtual {v5, v6}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/p;

    if-eqz v5, :cond_7

    :try_start_0
    iget-object v6, v4, Lh1/B;->p:LW1/e;

    if-eqz v6, :cond_7

    invoke-virtual {v4, v5}, Lh1/B;->f(Lo1/p;)Landroid/graphics/Rect;

    move-result-object v5

    iget-object v6, v6, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v6, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_7
    invoke-virtual {v4}, Lh1/B;->o()LO/m;

    move-result-object v5

    iget v6, v4, Lh1/B;->o:I

    invoke-virtual {v5, v6}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/p;

    if-eqz v5, :cond_8

    :try_start_1
    iget-object v6, v4, Lh1/B;->q:LW1/e;

    if-eqz v6, :cond_8

    invoke-virtual {v4, v5}, Lh1/B;->f(Lo1/p;)Landroid/graphics/Rect;

    move-result-object v5

    iget-object v6, v6, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v6, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_8
    iget-object v5, v4, Lh1/B;->d:Lh1/v;

    invoke-virtual {v5}, Landroid/view/View;->invalidate()V

    invoke-virtual {v4}, Lh1/B;->o()LO/m;

    move-result-object v5

    invoke-virtual {v5, v3}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/p;

    if-eqz v5, :cond_b

    iget-object v5, v5, Lo1/p;->a:Lo1/o;

    if-eqz v5, :cond_b

    iget-object v5, v5, Lo1/o;->c:Lg1/I;

    if-eqz v5, :cond_b

    if-eqz v1, :cond_9

    iget-object v6, v4, Lh1/B;->s:LO/y;

    invoke-virtual {v6, v3, v1}, LO/y;->h(ILjava/lang/Object;)V

    :cond_9
    if-eqz v2, :cond_a

    iget-object v6, v4, Lh1/B;->t:LO/y;

    invoke-virtual {v6, v3, v2}, LO/y;->h(ILjava/lang/Object;)V

    :cond_a
    invoke-virtual {v4, v5}, Lh1/B;->s(Lg1/I;)V

    :cond_b
    :goto_4
    if-eqz v1, :cond_c

    iget-object v1, v1, Lo1/h;->a:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    iput-object v1, v0, Lh1/H0;->K:Ljava/lang/Float;

    :cond_c
    if-eqz v2, :cond_d

    iget-object v1, v2, Lo1/h;->a:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    iput-object v1, v0, Lh1/H0;->L:Ljava/lang/Float;

    :cond_d
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, Lh1/v;

    iget-object v1, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v1, Landroid/view/MotionEvent;

    invoke-static {v1, v0}, Lh1/v;->b(Landroid/view/MotionEvent;Lh1/v;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_4
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, Lh1/v;

    iget-object v1, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v1, Landroid/view/KeyEvent;

    invoke-static {v0, v1}, Lh1/v;->c(Lh1/v;Landroid/view/KeyEvent;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_5
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, Lg1/W;

    iget-object v1, v0, Lg1/W;->N:Lg1/M;

    const/4 v2, 0x0

    iput v2, v1, Lg1/M;->h:I

    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v3, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    move v4, v2

    :goto_5
    const v5, 0x7fffffff

    if-ge v4, v1, :cond_f

    aget-object v6, v3, v4

    check-cast v6, Lg1/I;

    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-object v6, v6, Lg1/M;->q:Lg1/W;

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v7, v6, Lg1/W;->Q:I

    iput v7, v6, Lg1/W;->P:I

    iput v5, v6, Lg1/W;->Q:I

    iget-object v5, v6, Lg1/W;->R:Lg1/G;

    sget-object v7, Lg1/G;->J:Lg1/G;

    if-ne v5, v7, :cond_e

    sget-object v5, Lg1/G;->K:Lg1/G;

    iput-object v5, v6, Lg1/W;->R:Lg1/G;

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_f
    iget-object v1, v0, Lg1/W;->N:Lg1/M;

    iget-object v3, v1, Lg1/M;->a:Lg1/I;

    invoke-virtual {v3}, Lg1/I;->y()Lx0/b;

    move-result-object v3

    iget-object v4, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v3, Lx0/b;->K:I

    move v6, v2

    :goto_6
    if-ge v6, v3, :cond_10

    aget-object v7, v4, v6

    check-cast v7, Lg1/I;

    iget-object v7, v7, Lg1/I;->n0:Lg1/M;

    iget-object v7, v7, Lg1/M;->q:Lg1/W;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v7, v7, Lg1/W;->a0:Lg1/J;

    iput-boolean v2, v7, Lg1/J;->d:Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_10
    invoke-virtual {v0}, Lg1/W;->p0()Lg1/u;

    move-result-object v3

    iget-object v3, v3, Lg1/u;->y0:Lg1/t;

    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    if-eqz v3, :cond_12

    iget-boolean v3, v3, Lg1/Q;->S:Z

    invoke-virtual {v1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v4

    check-cast v4, LO/F;

    iget-object v6, v4, LO/F;->J:Ljava/lang/Object;

    check-cast v6, Lx0/b;

    iget v6, v6, Lx0/b;->K:I

    move v7, v2

    :goto_7
    if-ge v7, v6, :cond_12

    invoke-virtual {v4, v7}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lg1/I;

    iget-object v8, v8, Lg1/I;->m0:Lg1/f0;

    iget-object v8, v8, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v8}, Lg1/j0;->r1()Lg1/S;

    move-result-object v8

    if-eqz v8, :cond_11

    iput-boolean v3, v8, Lg1/Q;->S:Z

    :cond_11
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_12
    iget-object v3, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v3, Lg1/t;

    invoke-virtual {v3}, Lg1/S;->b1()Le1/M;

    move-result-object v3

    invoke-interface {v3}, Le1/M;->d()V

    invoke-virtual {v0}, Lg1/W;->p0()Lg1/u;

    move-result-object v0

    iget-object v0, v0, Lg1/u;->y0:Lg1/t;

    if-eqz v0, :cond_14

    invoke-virtual {v1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v0

    check-cast v0, LO/F;

    iget-object v3, v0, LO/F;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    iget v3, v3, Lx0/b;->K:I

    move v4, v2

    :goto_8
    if-ge v4, v3, :cond_14

    invoke-virtual {v0, v4}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/I;

    iget-object v6, v6, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v6, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v6}, Lg1/j0;->r1()Lg1/S;

    move-result-object v6

    if-eqz v6, :cond_13

    iput-boolean v2, v6, Lg1/Q;->S:Z

    :cond_13
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_14
    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v3, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    move v4, v2

    :goto_9
    if-ge v4, v0, :cond_16

    aget-object v6, v3, v4

    check-cast v6, Lg1/I;

    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-object v6, v6, Lg1/M;->q:Lg1/W;

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v7, v6, Lg1/W;->P:I

    iget v8, v6, Lg1/W;->Q:I

    if-eq v7, v8, :cond_15

    if-ne v8, v5, :cond_15

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lg1/W;->P0(Z)V

    :cond_15
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_16
    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v0

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    :goto_a
    if-ge v2, v0, :cond_17

    aget-object v3, v1, v2

    check-cast v3, Lg1/I;

    iget-object v3, v3, Lg1/I;->n0:Lg1/M;

    iget-object v3, v3, Lg1/M;->q:Lg1/W;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v3, v3, Lg1/W;->a0:Lg1/J;

    iget-boolean v4, v3, Lg1/J;->d:Z

    iput-boolean v4, v3, Lg1/J;->e:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_17
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->f:LH0/p;

    iget v1, v1, LH0/p;->L:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_22

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    :goto_b
    if-eqz v0, :cond_22

    iget v1, v0, LH0/p;->K:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_21

    const/4 v1, 0x0

    move-object v2, v0

    move-object v3, v1

    :goto_c
    if-eqz v2, :cond_21

    instance-of v4, v2, Lg1/B0;

    const/4 v5, 0x1

    if-eqz v4, :cond_1a

    check-cast v2, Lg1/B0;

    invoke-interface {v2}, Lg1/B0;->x0()Z

    move-result v4

    iget-object v6, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/u;

    if-eqz v4, :cond_18

    new-instance v4, Lo1/j;

    invoke-direct {v4}, Lo1/j;-><init>()V

    iput-object v4, v6, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iput-boolean v5, v4, Lo1/j;->M:Z

    :cond_18
    invoke-interface {v2}, Lg1/B0;->A0()Z

    move-result v4

    if-eqz v4, :cond_19

    iget-object v4, v6, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v4, Lo1/j;

    iput-boolean v5, v4, Lo1/j;->L:Z

    :cond_19
    iget-object v4, v6, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v4, Lo1/j;

    invoke-interface {v2, v4}, Lg1/B0;->O(Lo1/j;)V

    goto :goto_f

    :cond_1a
    iget v4, v2, LH0/p;->K:I

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_20

    instance-of v4, v2, Lg1/n;

    if-eqz v4, :cond_20

    move-object v4, v2

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    const/4 v6, 0x0

    :goto_d
    if-eqz v4, :cond_1f

    iget v7, v4, LH0/p;->K:I

    and-int/lit8 v7, v7, 0x8

    if-eqz v7, :cond_1e

    add-int/lit8 v6, v6, 0x1

    if-ne v6, v5, :cond_1b

    move-object v2, v4

    goto :goto_e

    :cond_1b
    if-nez v3, :cond_1c

    new-instance v3, Lx0/b;

    const/16 v7, 0x10

    new-array v7, v7, [LH0/p;

    invoke-direct {v3, v7}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_1c
    if-eqz v2, :cond_1d

    invoke-virtual {v3, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v1

    :cond_1d
    invoke-virtual {v3, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_1e
    :goto_e
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_d

    :cond_1f
    if-ne v6, v5, :cond_20

    goto :goto_c

    :cond_20
    :goto_f
    invoke-static {v3}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_c

    :cond_21
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_b

    :cond_22
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, La1/d;

    iget-object v1, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v1, LH0/p;

    invoke-virtual {v0, v1}, La1/d;->d(LH0/p;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_8
    iget-object v0, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v0, LM0/v;

    invoke-virtual {v0}, LM0/v;->l1()LM0/p;

    move-result-object v0

    iget-object v1, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/u;

    iput-object v0, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    iget-object v0, p0, LL0/c;->J:Ljava/lang/Object;

    check-cast v0, LL0/d;

    iget-object v0, v0, LL0/d;->Y:LK4/c;

    iget-object v1, p0, LL0/c;->K:Ljava/lang/Object;

    check-cast v1, LL0/e;

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
