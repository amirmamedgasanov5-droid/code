.class public final La0/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/Q0;


# static fields
.field public static final x:Lo0/p;


# instance fields
.field public final a:La0/a;

.field public b:Z

.field public c:La0/n;

.field public d:Z

.field public final e:LR0/a;

.field public final f:Lv0/g0;

.field public final g:LW/i;

.field public h:F

.field public final i:LV/r;

.field public final j:Z

.field public k:Lg1/I;

.field public final l:La0/p;

.field public final m:Lb0/e;

.field public final n:Landroidx/compose/foundation/lazy/layout/b;

.field public final o:Lh4/c;

.field public final p:Lb0/N;

.field public final q:LC/f;

.field public final r:Lb0/K;

.field public final s:Lv0/Y;

.field public final t:Lv0/g0;

.field public final u:Lv0/g0;

.field public final v:Lv0/Y;

.field public final w:Lo0/p;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LB4/b;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    new-instance v1, LY2/d;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, LY2/d;-><init>(I)V

    new-instance v2, LE0/a;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, LE0/a;-><init>(ILjava/lang/Object;)V

    const/4 v0, 0x1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    new-instance v0, Lo0/p;

    const/4 v3, 0x3

    invoke-direct {v0, v2, v3, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sput-object v0, La0/s;->x:Lo0/p;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 10

    new-instance v0, La0/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, La0/a;-><init>(I)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La0/s;->a:La0/a;

    new-instance v0, LR0/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lv0/d0;

    invoke-direct {v1, p1}, Lv0/d0;-><init>(I)V

    iput-object v1, v0, LR0/a;->b:Ljava/lang/Object;

    new-instance v1, Lv0/d0;

    invoke-direct {v1, p2}, Lv0/d0;-><init>(I)V

    iput-object v1, v0, LR0/a;->c:Ljava/lang/Object;

    new-instance p2, Lb0/I;

    invoke-direct {p2, p1}, Lb0/I;-><init>(I)V

    iput-object p2, v0, LR0/a;->e:Ljava/lang/Object;

    iput-object v0, p0, La0/s;->e:LR0/a;

    sget-object p2, La0/v;->a:La0/n;

    sget-object v0, Lv0/U;->K:Lv0/U;

    new-instance v1, Lv0/g0;

    invoke-direct {v1, p2, v0}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object v1, p0, La0/s;->f:Lv0/g0;

    new-instance p2, LW/i;

    invoke-direct {p2}, LW/i;-><init>()V

    iput-object p2, p0, La0/s;->g:LW/i;

    new-instance p2, LE0/e;

    const/16 v1, 0x19

    invoke-direct {p2, v1, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    new-instance v1, LV/r;

    invoke-direct {v1, p2}, LV/r;-><init>(LK4/c;)V

    iput-object v1, p0, La0/s;->i:LV/r;

    const/4 p2, 0x1

    iput-boolean p2, p0, La0/s;->j:Z

    new-instance p2, La0/p;

    invoke-direct {p2, p0}, La0/p;-><init>(La0/s;)V

    iput-object p2, p0, La0/s;->l:La0/p;

    new-instance p2, Lb0/e;

    invoke-direct {p2}, Lb0/e;-><init>()V

    iput-object p2, p0, La0/s;->m:Lb0/e;

    new-instance p2, Landroidx/compose/foundation/lazy/layout/b;

    invoke-direct {p2}, Landroidx/compose/foundation/lazy/layout/b;-><init>()V

    iput-object p2, p0, La0/s;->n:Landroidx/compose/foundation/lazy/layout/b;

    new-instance p2, Lh4/c;

    const/16 v1, 0x12

    invoke-direct {p2, v1}, Lh4/c;-><init>(I)V

    iput-object p2, p0, La0/s;->o:Lh4/c;

    new-instance p2, Lb0/N;

    new-instance v1, LF0/t;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2, p0}, LF0/t;-><init>(IILjava/lang/Object;)V

    invoke-direct {p2, v1}, Lb0/N;-><init>(LF0/t;)V

    iput-object p2, p0, La0/s;->p:Lb0/N;

    new-instance p1, LC/f;

    const/16 p2, 0x11

    invoke-direct {p1, p2, p0}, LC/f;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, La0/s;->q:LC/f;

    new-instance p1, Lb0/K;

    invoke-direct {p1}, Lb0/K;-><init>()V

    iput-object p1, p0, La0/s;->r:Lb0/K;

    sget-object p1, Lx4/n;->a:Lx4/n;

    new-instance p2, Lv0/g0;

    invoke-direct {p2, p1, v0}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object p2, p0, La0/s;->s:Lv0/Y;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    iput-object v1, p0, La0/s;->t:Lv0/g0;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, La0/s;->u:Lv0/g0;

    new-instance p2, Lv0/g0;

    invoke-direct {p2, p1, v0}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object p2, p0, La0/s;->v:Lv0/Y;

    new-instance p1, Lo0/p;

    const/16 p2, 0x13

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lo0/p;-><init>(IZ)V

    sget-object v2, LR/d;->j:LR/E0;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    new-instance p2, LR/m;

    iget-object v0, v2, LR/E0;->a:LK4/c;

    invoke-interface {v0, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, LR/r;

    const-wide/high16 v5, -0x8000000000000000L

    const-wide/high16 v7, -0x8000000000000000L

    const/4 v9, 0x0

    move-object v1, p2

    invoke-direct/range {v1 .. v9}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;JJZ)V

    iput-object p2, p1, Lo0/p;->K:Ljava/lang/Object;

    iput-object p1, p0, La0/s;->w:Lo0/p;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    iget-object v0, p0, La0/s;->t:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final b(F)F
    .locals 1

    iget-object v0, p0, La0/s;->i:LV/r;

    invoke-virtual {v0, p1}, LV/r;->b(F)F

    move-result p1

    return p1
.end method

.method public final c()Z
    .locals 1

    iget-object v0, p0, La0/s;->u:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p3, La0/q;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, La0/q;

    iget v1, v0, La0/q;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, La0/q;->P:I

    goto :goto_0

    :cond_0
    new-instance v0, La0/q;

    invoke-direct {v0, p0, p3}, La0/q;-><init>(La0/s;LD4/c;)V

    :goto_0
    iget-object p3, v0, La0/q;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, La0/q;->P:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, v0, La0/q;->M:LK4/e;

    move-object p2, p1

    check-cast p2, LK4/e;

    iget-object p1, v0, La0/q;->L:LT/l0;

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object p1, v0, La0/q;->L:LT/l0;

    iput-object p2, v0, La0/q;->M:LK4/e;

    iput v4, v0, La0/q;->P:I

    iget-object p3, p0, La0/s;->m:Lb0/e;

    invoke-virtual {p3, v0}, Lb0/e;->e(LD4/c;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    const/4 p3, 0x0

    iput-object p3, v0, La0/q;->L:LT/l0;

    iput-object p3, v0, La0/q;->M:LK4/e;

    iput v3, v0, La0/q;->P:I

    iget-object p3, p0, La0/s;->i:LV/r;

    invoke-virtual {p3, p1, p2, v0}, LV/r;->d(LT/l0;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final e()Z
    .locals 1

    iget-object v0, p0, La0/s;->i:LV/r;

    invoke-virtual {v0}, LV/r;->e()Z

    move-result v0

    return v0
.end method

.method public final f(La0/n;ZZ)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v0, La0/n;->k:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v1, La0/s;->p:Lb0/N;

    iput v3, v4, Lb0/N;->e:I

    sget-object v3, LR/d;->j:LR/E0;

    const/16 v4, 0x3c

    const/4 v5, 0x0

    iget-object v6, v1, La0/s;->w:Lo0/p;

    iget-object v7, v1, La0/s;->e:LR0/a;

    const/4 v8, 0x0

    iget v9, v0, La0/n;->b:I

    iget-object v10, v0, La0/n;->a:La0/o;

    if-nez p2, :cond_4

    iget-boolean v11, v1, La0/s;->b:Z

    if-eqz v11, :cond_4

    iput-object v0, v1, La0/s;->c:La0/n;

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, LF0/h;->e()LK4/c;

    move-result-object v0

    move-object v11, v0

    goto :goto_0

    :cond_0
    move-object v11, v5

    :goto_0
    invoke-static {v2}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v12

    :try_start_0
    iget-object v0, v6, Lo0/p;->K:Ljava/lang/Object;

    check-cast v0, LR/m;

    iget-object v0, v0, LR/m;->J:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    cmpg-float v0, v0, v8

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    if-eqz v10, :cond_3

    iget v0, v10, La0/o;->a:I

    iget-object v10, v7, LR0/a;->b:Ljava/lang/Object;

    check-cast v10, Lv0/d0;

    invoke-virtual {v10}, Lv0/d0;->h()I

    move-result v10

    if-ne v0, v10, :cond_3

    iget-object v0, v7, LR0/a;->c:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    if-ne v9, v0, :cond_3

    iget-object v0, v6, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, LU4/o0;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v5}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_2
    :goto_1
    new-instance v0, LR/m;

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-direct {v0, v3, v7, v5, v4}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;I)V

    iput-object v0, v6, Lo0/p;->K:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_2
    invoke-static {v2, v12, v11}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    goto/16 :goto_13

    :goto_3
    invoke-static {v2, v12, v11}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v0

    :cond_4
    const/4 v11, 0x1

    if-eqz p2, :cond_5

    iput-boolean v11, v1, La0/s;->b:Z

    :cond_5
    const/4 v12, 0x0

    if-eqz v10, :cond_6

    iget v13, v10, La0/o;->a:I

    goto :goto_4

    :cond_6
    move v13, v12

    :goto_4
    if-nez v13, :cond_8

    if-eqz v9, :cond_7

    goto :goto_5

    :cond_7
    move v13, v12

    goto :goto_6

    :cond_8
    :goto_5
    move v13, v11

    :goto_6
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    iget-object v14, v1, La0/s;->u:Lv0/g0;

    invoke-virtual {v14, v13}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-boolean v13, v0, La0/n;->c:Z

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    iget-object v14, v1, La0/s;->t:Lv0/g0;

    invoke-virtual {v14, v13}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget v13, v1, La0/s;->h:F

    iget v14, v0, La0/n;->d:F

    sub-float/2addr v13, v14

    iput v13, v1, La0/s;->h:F

    iget-object v13, v1, La0/s;->f:Lv0/g0;

    invoke-virtual {v13, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-string v13, "scrollOffset should be non-negative"

    if-eqz p3, :cond_b

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    int-to-float v2, v9

    cmpl-float v2, v2, v8

    if-ltz v2, :cond_9

    goto :goto_7

    :cond_9
    move v11, v12

    :goto_7
    if-nez v11, :cond_a

    invoke-static {v13}, LX/a;->c(Ljava/lang/String;)V

    :cond_a
    iget-object v2, v7, LR0/a;->c:Ljava/lang/Object;

    check-cast v2, Lv0/d0;

    invoke-virtual {v2, v9}, Lv0/d0;->i(I)V

    goto/16 :goto_f

    :cond_b
    invoke-static {v2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, La0/o;

    invoke-static {v2}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La0/o;

    const-wide/16 v16, -0x1

    if-eqz v14, :cond_c

    iget v14, v14, La0/o;->a:I

    int-to-long v4, v14

    goto :goto_8

    :cond_c
    move-wide/from16 v4, v16

    :goto_8
    const-string v14, "firstVisibleItem:index"

    invoke-static {v14, v4, v5}, LO3/G;->a(Ljava/lang/String;J)V

    if-eqz v15, :cond_d

    iget v4, v15, La0/o;->a:I

    int-to-long v4, v4

    goto :goto_9

    :cond_d
    move-wide/from16 v4, v16

    :goto_9
    const-string v14, "lastVisibleItem:index"

    invoke-static {v14, v4, v5}, LO3/G;->a(Ljava/lang/String;J)V

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v10, :cond_e

    iget-object v4, v10, La0/o;->l:Ljava/lang/Object;

    goto :goto_a

    :cond_e
    const/4 v4, 0x0

    :goto_a
    iput-object v4, v7, LR0/a;->d:Ljava/lang/Object;

    iget-boolean v4, v7, LR0/a;->a:Z

    iget v5, v0, La0/n;->n:I

    if-nez v4, :cond_f

    if-lez v5, :cond_13

    :cond_f
    iput-boolean v11, v7, LR0/a;->a:Z

    int-to-float v4, v9

    cmpl-float v4, v4, v8

    if-ltz v4, :cond_10

    move v4, v11

    goto :goto_b

    :cond_10
    move v4, v12

    :goto_b
    if-nez v4, :cond_11

    invoke-static {v13}, LX/a;->c(Ljava/lang/String;)V

    :cond_11
    if-eqz v10, :cond_12

    iget v4, v10, La0/o;->a:I

    goto :goto_c

    :cond_12
    move v4, v12

    :goto_c
    invoke-virtual {v7, v4, v9}, LR0/a;->h(II)V

    :cond_13
    iget-boolean v4, v1, La0/s;->j:Z

    if-eqz v4, :cond_19

    iget-object v4, v1, La0/s;->a:La0/a;

    iget v7, v4, La0/a;->b:I

    iget-boolean v9, v4, La0/a;->d:Z

    const/4 v10, -0x1

    if-eq v7, v10, :cond_15

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_15

    invoke-static {v0, v9}, La0/a;->a(La0/n;Z)I

    move-result v9

    if-eq v7, v9, :cond_15

    iput v10, v4, La0/a;->b:I

    iget-object v7, v4, La0/a;->c:Lb0/M;

    if-eqz v7, :cond_14

    invoke-interface {v7}, Lb0/M;->cancel()V

    :cond_14
    const/4 v7, 0x0

    iput-object v7, v4, La0/a;->c:Lb0/M;

    :cond_15
    iget v7, v4, La0/a;->e:I

    if-eq v7, v10, :cond_18

    iget v9, v4, La0/a;->f:F

    cmpg-float v9, v9, v8

    if-nez v9, :cond_16

    goto :goto_e

    :cond_16
    if-eq v7, v5, :cond_18

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_18

    iget v2, v4, La0/a;->f:F

    cmpg-float v2, v2, v8

    if-gez v2, :cond_17

    goto :goto_d

    :cond_17
    move v11, v12

    :goto_d
    invoke-static {v0, v11}, La0/a;->a(La0/n;Z)I

    move-result v2

    if-ltz v2, :cond_18

    if-ge v2, v5, :cond_18

    iput v2, v4, La0/a;->b:I

    iget-object v7, v1, La0/s;->q:LC/f;

    invoke-static {v7, v2}, LC/f;->v(LC/f;I)Lb0/M;

    move-result-object v2

    iput-object v2, v4, La0/a;->c:Lb0/M;

    :cond_18
    :goto_e
    iput v5, v4, La0/a;->e:I

    :cond_19
    :goto_f
    if-eqz p2, :cond_1e

    iget-object v2, v0, La0/n;->h:LU4/w;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v4, Lb0/Q;->a:F

    iget-object v5, v0, La0/n;->i:LD1/c;

    invoke-interface {v5, v4}, LD1/c;->o0(F)F

    move-result v4

    iget v0, v0, La0/n;->f:F

    cmpg-float v4, v0, v4

    if-gtz v4, :cond_1a

    goto :goto_13

    :cond_1a
    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v4

    if-eqz v4, :cond_1b

    invoke-virtual {v4}, LF0/h;->e()LK4/c;

    move-result-object v5

    move-object v7, v5

    goto :goto_10

    :cond_1b
    const/4 v7, 0x0

    :goto_10
    invoke-static {v4}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v5

    :try_start_1
    iget-object v8, v6, Lo0/p;->K:Ljava/lang/Object;

    check-cast v8, LR/m;

    iget-object v8, v8, LR/m;->J:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    iget-object v9, v6, Lo0/p;->J:Ljava/lang/Object;

    check-cast v9, LU4/o0;

    if-eqz v9, :cond_1c

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_1c
    iget-object v9, v6, Lo0/p;->K:Ljava/lang/Object;

    check-cast v9, LR/m;

    iget-boolean v10, v9, LR/m;->N:Z

    if-eqz v10, :cond_1d

    sub-float/2addr v8, v0

    invoke-static {v9, v8}, LR/d;->h(LR/m;F)LR/m;

    move-result-object v0

    iput-object v0, v6, Lo0/p;->K:Ljava/lang/Object;

    const/4 v10, 0x0

    goto :goto_11

    :catchall_1
    move-exception v0

    goto :goto_12

    :cond_1d
    new-instance v8, LR/m;

    neg-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/16 v9, 0x3c

    const/4 v10, 0x0

    invoke-direct {v8, v3, v0, v10, v9}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;I)V

    iput-object v8, v6, Lo0/p;->K:Ljava/lang/Object;

    :goto_11
    new-instance v0, Lb0/P;

    invoke-direct {v0, v6, v10}, Lb0/P;-><init>(Lo0/p;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {v2, v10, v10, v0, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v0

    iput-object v0, v6, Lo0/p;->J:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-static {v4, v5, v7}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    goto :goto_13

    :goto_12
    invoke-static {v4, v5, v7}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v0

    :cond_1e
    :goto_13
    return-void
.end method

.method public final g()La0/n;
    .locals 1

    iget-object v0, p0, La0/s;->f:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La0/n;

    return-object v0
.end method

.method public final h(FLa0/n;)V
    .locals 4

    iget-boolean v0, p0, La0/s;->j:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, La0/s;->a:La0/a;

    iget-object v1, p2, La0/n;->k:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {p2, v1}, La0/a;->a(La0/n;Z)I

    move-result v2

    if-ltz v2, :cond_5

    iget v3, p2, La0/n;->n:I

    if-ge v2, v3, :cond_5

    iget v3, v0, La0/a;->b:I

    if-eq v2, v3, :cond_3

    iget-boolean v3, v0, La0/a;->d:Z

    if-eq v3, v1, :cond_2

    const/4 v3, -0x1

    iput v3, v0, La0/a;->b:I

    iget-object v3, v0, La0/a;->c:Lb0/M;

    if-eqz v3, :cond_1

    invoke-interface {v3}, Lb0/M;->cancel()V

    :cond_1
    const/4 v3, 0x0

    iput-object v3, v0, La0/a;->c:Lb0/M;

    :cond_2
    iput-boolean v1, v0, La0/a;->d:Z

    iput v2, v0, La0/a;->b:I

    iget-object v3, p0, La0/s;->q:LC/f;

    invoke-static {v3, v2}, LC/f;->v(LC/f;I)Lb0/M;

    move-result-object v2

    iput-object v2, v0, La0/a;->c:Lb0/M;

    :cond_3
    iget-object v2, p2, La0/n;->k:Ljava/lang/Object;

    if-eqz v1, :cond_4

    invoke-static {v2}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/o;

    iget v2, v1, La0/o;->p:I

    iget v1, v1, La0/o;->q:I

    add-int/2addr v2, v1

    iget v1, p2, La0/n;->r:I

    add-int/2addr v2, v1

    iget p2, p2, La0/n;->m:I

    sub-int/2addr v2, p2

    int-to-float p2, v2

    neg-float v1, p1

    cmpg-float p2, p2, v1

    if-gez p2, :cond_5

    iget-object p2, v0, La0/a;->c:Lb0/M;

    if-eqz p2, :cond_5

    invoke-interface {p2}, Lb0/M;->a()V

    goto :goto_1

    :cond_4
    invoke-static {v2}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/o;

    iget v1, v1, La0/o;->p:I

    iget p2, p2, La0/n;->l:I

    sub-int/2addr p2, v1

    int-to-float p2, p2

    cmpg-float p2, p2, p1

    if-gez p2, :cond_5

    iget-object p2, v0, La0/a;->c:Lb0/M;

    if-eqz p2, :cond_5

    invoke-interface {p2}, Lb0/M;->a()V

    :cond_5
    :goto_1
    iput p1, v0, La0/a;->f:F

    :cond_6
    return-void
.end method
