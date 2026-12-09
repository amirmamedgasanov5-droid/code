.class public final Lr0/d;
.super Lr0/x;
.source "SourceFile"


# instance fields
.field public final g0:LO/L;


# direct methods
.method public constructor <init>(LW/i;ZFLq/p;Ls0/n;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lr0/x;-><init>(LW/i;ZFLq/p;Ls0/n;)V

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, Lr0/d;->g0:LO/L;

    return-void
.end method


# virtual methods
.method public final d1()V
    .locals 1

    iget-object v0, p0, Lr0/d;->g0:LO/L;

    invoke-virtual {v0}, LO/L;->a()V

    return-void
.end method

.method public final k1(LW/k;JF)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lr0/d;->g0:LO/L;

    iget-object v3, v2, LO/L;->b:[Ljava/lang/Object;

    iget-object v4, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v5, v2, LO/L;->a:[J

    array-length v6, v5

    add-int/lit8 v6, v6, -0x2

    if-ltz v6, :cond_6

    const/4 v8, 0x0

    :goto_0
    aget-wide v9, v5, v8

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v13

    cmp-long v11, v11, v13

    if-eqz v11, :cond_5

    sub-int v11, v8, v6

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v11, :cond_4

    const-wide/16 v14, 0xff

    and-long/2addr v14, v9

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_3

    shl-int/lit8 v14, v8, 0x3

    add-int/2addr v14, v13

    aget-object v15, v3, v14

    aget-object v14, v4, v14

    check-cast v14, Lr0/p;

    check-cast v15, LW/k;

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v7, v14, Lr0/p;->k:Lv0/g0;

    invoke-virtual {v7, v15}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v7, Lx4/n;->a:Lx4/n;

    :goto_2
    iget-object v15, v14, Lr0/p;->i:LU4/l;

    invoke-virtual {v15}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v15, v12, v7}, LU4/h0;->f0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    sget-object v15, LU4/y;->d:LZ4/u;

    if-ne v12, v15, :cond_0

    goto :goto_3

    :cond_0
    sget-object v15, LU4/y;->e:LZ4/u;

    if-ne v12, v15, :cond_1

    goto :goto_3

    :cond_1
    sget-object v15, LU4/y;->f:LZ4/u;

    if-eq v12, v15, :cond_2

    :goto_3
    const/16 v7, 0x8

    goto :goto_4

    :cond_2
    const/16 v12, 0x8

    goto :goto_2

    :cond_3
    move v7, v12

    :goto_4
    shr-long/2addr v9, v7

    add-int/lit8 v13, v13, 0x1

    move v12, v7

    goto :goto_1

    :cond_4
    move v7, v12

    if-ne v11, v7, :cond_6

    :cond_5
    if-eq v8, v6, :cond_6

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_6
    const/4 v3, 0x0

    iget-boolean v4, v0, Lr0/x;->X:Z

    if-eqz v4, :cond_7

    iget-wide v5, v1, LW/k;->a:J

    new-instance v7, LN0/b;

    invoke-direct {v7, v5, v6}, LN0/b;-><init>(J)V

    goto :goto_5

    :cond_7
    move-object v7, v3

    :goto_5
    new-instance v5, Lr0/p;

    move/from16 v6, p4

    invoke-direct {v5, v7, v6, v4}, Lr0/p;-><init>(LN0/b;FZ)V

    invoke-virtual {v2, v1, v5}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, LH0/p;->Y0()LU4/w;

    move-result-object v2

    new-instance v4, Lr0/c;

    invoke-direct {v4, v5, v0, v1, v3}, Lr0/c;-><init>(Lr0/p;Lr0/d;LW/k;LB4/d;)V

    const/4 v1, 0x3

    invoke-static {v2, v3, v3, v4, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    invoke-static/range {p0 .. p0}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final l1(Lg1/K;)V
    .locals 36

    move-object/from16 v1, p0

    iget-object v0, v1, Lr0/x;->a0:Ls0/n;

    invoke-virtual {v0}, Ls0/n;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr0/h;

    const/4 v2, 0x0

    iget v0, v0, Lr0/h;->d:F

    cmpg-float v2, v0, v2

    if-nez v2, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v2, v1, Lr0/d;->g0:LO/L;

    iget-object v3, v2, LO/L;->b:[Ljava/lang/Object;

    iget-object v4, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/L;->a:[J

    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_9

    const/4 v7, 0x0

    :goto_0
    aget-wide v8, v2, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_8

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v10, :cond_7

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_6

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v14, v3, v13

    aget-object v13, v4, v13

    check-cast v13, Lr0/p;

    check-cast v14, LW/k;

    iget-object v14, v1, Lr0/x;->Z:Lq/p;

    invoke-virtual {v14}, Lq/p;->p()J

    move-result-wide v14

    invoke-static {v14, v15, v0}, LO0/u;->b(JF)J

    move-result-wide v14

    iget-object v6, v13, Lr0/p;->d:Ljava/lang/Float;

    move-object/from16 v11, p1

    move/from16 v25, v0

    iget-object v0, v11, Lg1/K;->I:LQ0/b;

    if-nez v6, :cond_1

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v17

    sget v6, Lr0/q;->a:F

    invoke-static/range {v17 .. v18}, LN0/e;->d(J)F

    move-result v6

    invoke-static/range {v17 .. v18}, LN0/e;->b(J)F

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, v13, Lr0/p;->d:Ljava/lang/Float;

    :cond_1
    iget-object v1, v13, Lr0/p;->a:LN0/b;

    move-object v6, v2

    if-nez v1, :cond_2

    invoke-interface {v0}, LQ0/d;->S()J

    move-result-wide v1

    move-object/from16 v26, v3

    new-instance v3, LN0/b;

    invoke-direct {v3, v1, v2}, LN0/b;-><init>(J)V

    iput-object v3, v13, Lr0/p;->a:LN0/b;

    goto :goto_2

    :cond_2
    move-object/from16 v26, v3

    :goto_2
    iget-object v1, v13, Lr0/p;->e:LN0/b;

    if-nez v1, :cond_3

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, LN0/e;->d(J)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, LN0/e;->b(J)F

    move-result v3

    div-float/2addr v3, v2

    invoke-static {v1, v3}, LO3/X2;->a(FF)J

    move-result-wide v1

    new-instance v3, LN0/b;

    invoke-direct {v3, v1, v2}, LN0/b;-><init>(J)V

    iput-object v3, v13, Lr0/p;->e:LN0/b;

    :cond_3
    iget-object v1, v13, Lr0/p;->k:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v13, Lr0/p;->j:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_4
    iget-object v1, v13, Lr0/p;->f:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    :goto_3
    iget-object v2, v13, Lr0/p;->d:Ljava/lang/Float;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v3, v13, Lr0/p;->g:LR/c;

    invoke-virtual {v3}, LR/c;->d()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    move-object/from16 v27, v4

    iget v4, v13, Lr0/p;->b:F

    invoke-static {v2, v4, v3}, LO3/H;->b(FFF)F

    move-result v20

    iget-object v2, v13, Lr0/p;->a:LN0/b;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v2, v2, LN0/b;->a:J

    invoke-static {v2, v3}, LN0/b;->e(J)F

    move-result v2

    iget-object v3, v13, Lr0/p;->e:LN0/b;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v3, v3, LN0/b;->a:J

    invoke-static {v3, v4}, LN0/b;->e(J)F

    move-result v3

    iget-object v4, v13, Lr0/p;->h:LR/c;

    invoke-virtual {v4}, LR/c;->d()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    move-object/from16 v28, v6

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-static {v2, v3, v6}, LO3/H;->b(FFF)F

    move-result v2

    iget-object v3, v13, Lr0/p;->a:LN0/b;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move/from16 v29, v5

    iget-wide v5, v3, LN0/b;->a:J

    invoke-static {v5, v6}, LN0/b;->f(J)F

    move-result v3

    iget-object v5, v13, Lr0/p;->e:LN0/b;

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v5, v5, LN0/b;->a:J

    invoke-static {v5, v6}, LN0/b;->f(J)F

    move-result v5

    invoke-virtual {v4}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v3, v5, v4}, LO3/H;->b(FFF)F

    move-result v3

    invoke-static {v2, v3}, LO3/X2;->a(FF)J

    move-result-wide v21

    invoke-static {v14, v15}, LO0/u;->d(J)F

    move-result v2

    mul-float/2addr v2, v1

    invoke-static {v14, v15, v2}, LO0/u;->b(JF)J

    move-result-wide v18

    iget-boolean v1, v13, Lr0/p;->c:Z

    if-eqz v1, :cond_5

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, LN0/e;->d(J)F

    move-result v33

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v1

    invoke-static {v1, v2}, LN0/e;->b(J)F

    move-result v34

    iget-object v1, v0, LQ0/b;->J:LB/d;

    invoke-virtual {v1}, LB/d;->s()J

    move-result-wide v2

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v0

    invoke-interface {v0}, LO0/s;->g()V

    :try_start_0
    iget-object v0, v1, LB/d;->J:Ljava/lang/Object;

    move-object/from16 v30, v0

    check-cast v30, LC/f;

    const/16 v35, 0x1

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-virtual/range {v30 .. v35}, LC/f;->l(FFFFI)V

    const/16 v24, 0x78

    const/16 v23, 0x0

    move-object/from16 v17, p1

    invoke-static/range {v17 .. v24}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v1, v2, v3}, LA/f;->v(LB/d;J)V

    goto :goto_4

    :catchall_0
    move-exception v0

    invoke-static {v1, v2, v3}, LA/f;->v(LB/d;J)V

    throw v0

    :cond_5
    const/16 v23, 0x0

    const/16 v24, 0x78

    move-object/from16 v17, p1

    invoke-static/range {v17 .. v24}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :goto_4
    const/16 v0, 0x8

    goto :goto_5

    :cond_6
    move-object/from16 v11, p1

    move/from16 v25, v0

    move-object/from16 v28, v2

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move/from16 v29, v5

    goto :goto_4

    :goto_5
    shr-long/2addr v8, v0

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p0

    move v11, v0

    move/from16 v0, v25

    move-object/from16 v3, v26

    move-object/from16 v4, v27

    move-object/from16 v2, v28

    move/from16 v5, v29

    goto/16 :goto_1

    :cond_7
    move/from16 v25, v0

    move-object/from16 v28, v2

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move/from16 v29, v5

    move v0, v11

    move-object/from16 v11, p1

    if-ne v10, v0, :cond_9

    move/from16 v5, v29

    goto :goto_6

    :cond_8
    move-object/from16 v11, p1

    move/from16 v25, v0

    move-object/from16 v28, v2

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    :goto_6
    if-eq v7, v5, :cond_9

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p0

    move/from16 v0, v25

    move-object/from16 v3, v26

    move-object/from16 v4, v27

    move-object/from16 v2, v28

    goto/16 :goto_0

    :cond_9
    :goto_7
    return-void
.end method

.method public final n1(LW/k;)V
    .locals 3

    iget-object v0, p0, Lr0/d;->g0:LO/L;

    invoke-virtual {v0, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr0/p;

    if-eqz p1, :cond_3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p1, Lr0/p;->k:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    :cond_0
    iget-object v1, p1, Lr0/p;->i:LU4/l;

    invoke-virtual {v1}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, LU4/h0;->f0(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LU4/y;->d:LZ4/u;

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    sget-object v2, LU4/y;->e:LZ4/u;

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_2
    sget-object v2, LU4/y;->f:LZ4/u;

    if-eq v1, v2, :cond_0

    :cond_3
    :goto_0
    return-void
.end method
