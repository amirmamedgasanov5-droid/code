.class public final LV/X0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:LV/Q0;

.field public b:LT/r;

.field public c:LV/n;

.field public d:LV/v0;

.field public e:Z

.field public f:LZ0/d;

.field public final g:LV/P0;

.field public final h:LA2/e;

.field public i:Z

.field public j:I

.field public k:LV/z0;

.field public final l:LV/U0;

.field public final m:LE0/e;


# direct methods
.method public constructor <init>(LV/Q0;LT/r;LV/n;LV/v0;ZLZ0/d;LV/P0;LA2/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV/X0;->a:LV/Q0;

    iput-object p2, p0, LV/X0;->b:LT/r;

    iput-object p3, p0, LV/X0;->c:LV/n;

    iput-object p4, p0, LV/X0;->d:LV/v0;

    iput-boolean p5, p0, LV/X0;->e:Z

    iput-object p6, p0, LV/X0;->f:LZ0/d;

    iput-object p7, p0, LV/X0;->g:LV/P0;

    iput-object p8, p0, LV/X0;->h:LA2/e;

    const/4 p1, 0x1

    iput p1, p0, LV/X0;->j:I

    sget-object p1, Landroidx/compose/foundation/gestures/a;->b:LV/C0;

    iput-object p1, p0, LV/X0;->k:LV/z0;

    new-instance p1, LV/U0;

    invoke-direct {p1, p0}, LV/U0;-><init>(LV/X0;)V

    iput-object p1, p0, LV/X0;->l:LV/U0;

    new-instance p1, LE0/e;

    const/16 p2, 0xc

    invoke-direct {p1, p2, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, LV/X0;->m:LE0/e;

    return-void
.end method


# virtual methods
.method public final a(JLD4/c;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p3, LV/R0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV/R0;

    iget v1, v0, LV/R0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/R0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/R0;

    invoke-direct {v0, p0, p3}, LV/R0;-><init>(LV/X0;LD4/c;)V

    :goto_0
    iget-object p3, v0, LV/R0;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/R0;->O:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p1, v0, LV/R0;->L:Lkotlin/jvm/internal/t;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p3, Lkotlin/jvm/internal/t;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p3, Lkotlin/jvm/internal/t;->I:J

    iput-boolean v4, p0, LV/X0;->i:Z

    :try_start_1
    sget-object v2, LT/l0;->I:LT/l0;

    new-instance v11, LV/T0;

    const/4 v10, 0x0

    move-object v5, v11

    move-object v6, p0

    move-object v7, p3

    move-wide v8, p1

    invoke-direct/range {v5 .. v10}, LV/T0;-><init>(LV/X0;Lkotlin/jvm/internal/t;JLB4/d;)V

    iput-object p3, v0, LV/R0;->L:Lkotlin/jvm/internal/t;

    iput v4, v0, LV/R0;->O:I

    invoke-virtual {p0, v2, v11, v0}, LV/X0;->f(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    move-object p1, p3

    :goto_1
    iput-boolean v3, p0, LV/X0;->i:Z

    iget-wide p1, p1, Lkotlin/jvm/internal/t;->I:J

    new-instance p3, LD1/q;

    invoke-direct {p3, p1, p2}, LD1/q;-><init>(J)V

    return-object p3

    :goto_2
    iput-boolean v3, p0, LV/X0;->i:Z

    throw p1
.end method

.method public final b(JZLD4/j;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lx4/n;->a:Lx4/n;

    if-eqz p3, :cond_1

    iget-object p3, p0, LV/X0;->c:LV/n;

    sget-object v1, Landroidx/compose/foundation/gestures/a;->a:LR/F0;

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    iget-object p3, p0, LV/X0;->d:LV/v0;

    sget-object v1, LV/v0;->J:LV/v0;

    const/4 v2, 0x0

    if-ne p3, v1, :cond_2

    const/4 p3, 0x1

    :goto_1
    invoke-static {p1, p2, v2, v2, p3}, LD1/q;->a(JFFI)J

    move-result-wide p1

    goto :goto_2

    :cond_2
    const/4 p3, 0x2

    goto :goto_1

    :goto_2
    new-instance p3, LV/V0;

    const/4 v1, 0x0

    invoke-direct {p3, p0, v1}, LV/V0;-><init>(LV/X0;LB4/d;)V

    iget-object v1, p0, LV/X0;->b:LT/r;

    sget-object v2, LC4/a;->I:LC4/a;

    if-eqz v1, :cond_5

    iget-object v3, p0, LV/X0;->a:LV/Q0;

    invoke-interface {v3}, LV/Q0;->a()Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, LV/X0;->a:LV/Q0;

    invoke-interface {v3}, LV/Q0;->c()Z

    move-result v3

    if-eqz v3, :cond_5

    :cond_3
    invoke-virtual {v1, p1, p2, p3, p4}, LT/r;->b(JLV/V0;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_4

    return-object p1

    :cond_4
    return-object v0

    :cond_5
    new-instance p3, LV/V0;

    invoke-direct {p3, p0, p4}, LV/V0;-><init>(LV/X0;LB4/d;)V

    iput-wide p1, p3, LV/V0;->O:J

    invoke-virtual {p3, v0}, LV/V0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_6

    return-object p1

    :cond_6
    return-object v0
.end method

.method public final c(LV/z0;JI)J
    .locals 15

    move-object v0, p0

    move-wide/from16 v1, p2

    iget-object v3, v0, LV/X0;->f:LZ0/d;

    iget-object v3, v3, LZ0/d;->a:LZ0/g;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget-boolean v5, v3, LH0/p;->V:Z

    if-eqz v5, :cond_0

    invoke-static {v3}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v3

    check-cast v3, LZ0/g;

    goto :goto_0

    :cond_0
    move-object v3, v4

    :goto_0
    const-wide/16 v5, 0x0

    move/from16 v12, p4

    if-eqz v3, :cond_1

    invoke-virtual {v3, v12, v1, v2}, LZ0/g;->F0(IJ)J

    move-result-wide v7

    move-wide v13, v7

    goto :goto_1

    :cond_1
    move-wide v13, v5

    :goto_1
    invoke-static {v1, v2, v13, v14}, LN0/b;->g(JJ)J

    move-result-wide v1

    iget-object v3, v0, LV/X0;->d:LV/v0;

    sget-object v7, LV/v0;->J:LV/v0;

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v3, v7, :cond_2

    invoke-static {v1, v2, v9, v8}, LN0/b;->a(JFI)J

    move-result-wide v9

    goto :goto_2

    :cond_2
    const/4 v3, 0x2

    invoke-static {v1, v2, v9, v3}, LN0/b;->a(JFI)J

    move-result-wide v9

    :goto_2
    invoke-virtual {p0, v9, v10}, LV/X0;->e(J)J

    move-result-wide v9

    invoke-virtual {p0, v9, v10}, LV/X0;->g(J)F

    move-result v3

    move-object/from16 v7, p1

    invoke-interface {v7, v3}, LV/z0;->a(F)F

    move-result v3

    invoke-virtual {p0, v3}, LV/X0;->h(F)J

    move-result-wide v9

    invoke-virtual {p0, v9, v10}, LV/X0;->e(J)J

    move-result-wide v10

    iget-object v3, v0, LV/X0;->g:LV/P0;

    iget-boolean v7, v3, LH0/p;->V:Z

    if-nez v7, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {v3}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v3

    check-cast v3, Lh1/v;

    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    :try_start_0
    sget-object v7, Lh1/v;->u1:Ljava/lang/reflect/Method;

    if-nez v7, :cond_4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    const-string v9, "dispatchOnScrollChanged"

    invoke-virtual {v7, v9, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    sput-object v7, Lh1/v;->u1:Ljava/lang/reflect/Method;

    :cond_4
    sget-object v7, Lh1/v;->u1:Ljava/lang/reflect/Method;

    if-eqz v7, :cond_5

    invoke-virtual {v7, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    :goto_3
    invoke-static {v1, v2, v10, v11}, LN0/b;->g(JJ)J

    move-result-wide v1

    iget-object v3, v0, LV/X0;->f:LZ0/d;

    iget-object v3, v3, LZ0/d;->a:LZ0/g;

    if-eqz v3, :cond_6

    iget-boolean v7, v3, LH0/p;->V:Z

    if-eqz v7, :cond_6

    invoke-static {v3}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v3

    move-object v4, v3

    check-cast v4, LZ0/g;

    :cond_6
    move-object v7, v4

    if-eqz v7, :cond_7

    move-wide v8, v10

    move-wide v3, v10

    move-wide v10, v1

    move/from16 v12, p4

    invoke-virtual/range {v7 .. v12}, LZ0/g;->j0(JJI)J

    move-result-wide v5

    goto :goto_4

    :cond_7
    move-wide v3, v10

    :goto_4
    invoke-static {v13, v14, v3, v4}, LN0/b;->h(JJ)J

    move-result-wide v1

    invoke-static {v1, v2, v5, v6}, LN0/b;->h(JJ)J

    move-result-wide v1

    return-wide v1
.end method

.method public final d(F)F
    .locals 1

    iget-boolean v0, p0, LV/X0;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    :cond_0
    return p1
.end method

.method public final e(J)J
    .locals 1

    iget-boolean v0, p0, LV/X0;->e:Z

    if-eqz v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {p1, p2, v0}, LN0/b;->i(JF)J

    move-result-wide p1

    :cond_0
    return-wide p1
.end method

.method public final f(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, LV/X0;->a:LV/Q0;

    new-instance v1, LV/W0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p2, v2}, LV/W0;-><init>(LV/X0;LK4/e;LB4/d;)V

    invoke-interface {v0, p1, v1, p3}, LV/Q0;->d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final g(J)F
    .locals 2

    iget-object v0, p0, LV/X0;->d:LV/v0;

    sget-object v1, LV/v0;->J:LV/v0;

    if-ne v0, v1, :cond_0

    const/16 v0, 0x20

    shr-long/2addr p1, v0

    :goto_0
    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    goto :goto_1

    :cond_0
    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    goto :goto_0

    :goto_1
    return p1
.end method

.method public final h(F)J
    .locals 8

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-nez v1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_1

    :cond_0
    iget-object v1, p0, LV/X0;->d:LV/v0;

    sget-object v2, LV/v0;->J:LV/v0;

    const-wide v3, 0xffffffffL

    const/16 v5, 0x20

    if-ne v1, v2, :cond_1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v1, p1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v6, p1

    shl-long v0, v1, v5

    :goto_0
    and-long v2, v6, v3

    or-long/2addr v0, v2

    goto :goto_1

    :cond_1
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v6, p1

    shl-long/2addr v0, v5

    goto :goto_0

    :goto_1
    return-wide v0
.end method
