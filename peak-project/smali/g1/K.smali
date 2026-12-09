.class public final Lg1/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LQ0/d;


# instance fields
.field public final I:LQ0/b;

.field public J:Lg1/p;


# direct methods
.method public constructor <init>()V
    .locals 1

    new-instance v0, LQ0/b;

    invoke-direct {v0}, LQ0/b;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lg1/K;->I:LQ0/b;

    return-void
.end method


# virtual methods
.method public final A(F)I
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1}, LD1/c;->A(F)I

    move-result p1

    return p1
.end method

.method public final B0()LB/d;
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    iget-object v0, v0, LQ0/b;->J:LB/d;

    return-object v0
.end method

.method public final D0(F)J
    .locals 2

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1}, LD1/c;->D0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final E0(LO0/q;JJJFLQ0/c;LO0/n;I)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-object v2, p1

    move-wide v3, p2

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p11

    invoke-virtual/range {v1 .. v12}, LQ0/b;->E0(LO0/q;JJJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public final I(LO0/j;LO0/q;FLQ0/c;LO0/n;I)V
    .locals 7

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, LQ0/b;->I(LO0/j;LO0/q;FLQ0/c;LO0/n;I)V

    return-void
.end method

.method public final K(LO0/g;JJJJFLQ0/c;LO0/n;II)V
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    move/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    invoke-virtual/range {v1 .. v15}, LQ0/b;->K(LO0/g;JJJJFLQ0/c;LO0/n;II)V

    return-void
.end method

.method public final K0(LO0/j;JFLQ0/c;LO0/n;I)V
    .locals 8

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, LQ0/b;->K0(LO0/j;JFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-virtual {v0}, LQ0/b;->L()F

    move-result v0

    return v0
.end method

.method public final L0(I)F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1}, LD1/c;->L0(I)F

    move-result p1

    return p1
.end method

.method public final O0(LO0/q;JJFLQ0/c;LO0/n;I)V
    .locals 11

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, LQ0/b;->O0(LO0/q;JJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public final S()J
    .locals 2

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0}, LQ0/d;->S()J

    move-result-wide v0

    return-wide v0
.end method

.method public final S0(J)F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1, p2}, LD1/c;->S0(J)F

    move-result p1

    return p1
.end method

.method public final U0(F)F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-virtual {v0}, LQ0/b;->j()F

    move-result v0

    div-float/2addr p1, v0

    return p1
.end method

.method public final V(JJJFIFLO0/n;I)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-wide v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p11

    invoke-virtual/range {v1 .. v12}, LQ0/b;->V(JJJFIFLO0/n;I)V

    return-void
.end method

.method public final Y(JFFJJFLQ0/c;LO0/n;I)V
    .locals 14

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-wide v2, p1

    move/from16 v4, p3

    move/from16 v5, p4

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v13, p12

    invoke-virtual/range {v1 .. v13}, LQ0/b;->Y(JFFJJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public final a()J
    .locals 2

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v0

    return-wide v0
.end method

.method public final b0(JJJFLQ0/c;LO0/n;I)V
    .locals 12

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-wide v2, p1

    move-wide v4, p3

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v11}, LQ0/b;->b0(JJJFLQ0/c;LO0/n;I)V

    return-void
.end method

.method public final c()V
    .locals 12

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    iget-object v1, v0, LQ0/b;->J:LB/d;

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v1

    iget-object v2, p0, Lg1/K;->J:Lg1/p;

    if-eqz v2, :cond_f

    move-object v3, v2

    check-cast v3, LH0/p;

    iget-object v4, v3, LH0/p;->I:LH0/p;

    iget-object v4, v4, LH0/p;->N:LH0/p;

    const/4 v9, 0x4

    const/4 v10, 0x0

    if-nez v4, :cond_1

    :cond_0
    :goto_0
    move-object v4, v10

    goto :goto_2

    :cond_1
    iget v5, v4, LH0/p;->L:I

    and-int/2addr v5, v9

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v4, :cond_0

    iget v5, v4, LH0/p;->K:I

    and-int/lit8 v6, v5, 0x2

    if-eqz v6, :cond_3

    goto :goto_0

    :cond_3
    and-int/lit8 v5, v5, 0x4

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_1

    :goto_2
    if-eqz v4, :cond_c

    move-object v11, v10

    :goto_3
    if-eqz v4, :cond_e

    instance-of v2, v4, Lg1/p;

    if-eqz v2, :cond_5

    move-object v7, v4

    check-cast v7, Lg1/p;

    iget-object v2, v0, LQ0/b;->J:LB/d;

    iget-object v2, v2, LB/d;->K:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, LR0/c;

    invoke-static {v7, v9}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v6

    iget-wide v2, v6, Le1/X;->K:J

    invoke-static {v2, v3}, LO3/C;->a(J)J

    move-result-wide v4

    iget-object v2, v6, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v2

    check-cast v2, Lh1/v;

    invoke-virtual {v2}, Lh1/v;->getSharedDrawScope()Lg1/K;

    move-result-object v2

    move-object v3, v1

    invoke-virtual/range {v2 .. v8}, Lg1/K;->m(LO0/s;JLg1/j0;Lg1/p;LR0/c;)V

    goto :goto_6

    :cond_5
    iget v2, v4, LH0/p;->K:I

    and-int/2addr v2, v9

    if-eqz v2, :cond_b

    instance-of v2, v4, Lg1/n;

    if-eqz v2, :cond_b

    move-object v2, v4

    check-cast v2, Lg1/n;

    iget-object v2, v2, Lg1/n;->X:LH0/p;

    const/4 v3, 0x0

    :goto_4
    const/4 v5, 0x1

    if-eqz v2, :cond_a

    iget v6, v2, LH0/p;->K:I

    and-int/2addr v6, v9

    if-eqz v6, :cond_9

    add-int/lit8 v3, v3, 0x1

    if-ne v3, v5, :cond_6

    move-object v4, v2

    goto :goto_5

    :cond_6
    if-nez v11, :cond_7

    new-instance v11, Lx0/b;

    const/16 v5, 0x10

    new-array v5, v5, [LH0/p;

    invoke-direct {v11, v5}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v4, :cond_8

    invoke-virtual {v11, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v10

    :cond_8
    invoke-virtual {v11, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v2, v2, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v3, v5, :cond_b

    goto :goto_3

    :cond_b
    :goto_6
    invoke-static {v11}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_3

    :cond_c
    invoke-static {v2, v9}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v2

    invoke-virtual {v2}, Lg1/j0;->t1()LH0/p;

    move-result-object v4

    iget-object v3, v3, LH0/p;->I:LH0/p;

    if-ne v4, v3, :cond_d

    iget-object v2, v2, Lg1/j0;->X:Lg1/j0;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :cond_d
    iget-object v0, v0, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LR0/c;

    invoke-virtual {v2, v1, v0}, Lg1/j0;->H1(LO0/s;LR0/c;)V

    :cond_e
    return-void

    :cond_f
    const-string v0, "Attempting to drawContent for a `null` node. This usually means that a call to ContentDrawScope#drawContent() has been captured inside a lambda, and is being invoked outside of the draw pass. Capturing the scope this way is unsupported - if you are trying to record drawContent with graphicsLayer.record(), make sure you are using the GraphicsLayer#record function within DrawScope, instead of the member function on GraphicsLayer."

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0
.end method

.method public final f0(J)J
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1, p2}, LD1/c;->f0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    iget-object v0, v0, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->b:LD1/m;

    return-object v0
.end method

.method public final i0(F)J
    .locals 2

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1}, LD1/c;->i0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-virtual {v0}, LQ0/b;->j()F

    move-result v0

    return v0
.end method

.method public final k0(JJJJLQ0/c;FLO0/n;I)V
    .locals 14

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-wide v2, p1

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-object/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v13, p12

    invoke-virtual/range {v1 .. v13}, LQ0/b;->k0(JJJJLQ0/c;FLO0/n;I)V

    return-void
.end method

.method public final l0(J)J
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1, p2}, LD1/c;->l0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final m(LO0/s;JLg1/j0;Lg1/p;LR0/c;)V
    .locals 9

    iget-object v0, p0, Lg1/K;->J:Lg1/p;

    iput-object p5, p0, Lg1/K;->J:Lg1/p;

    iget-object v1, p4, Lg1/j0;->W:Lg1/I;

    iget-object v1, v1, Lg1/I;->g0:LD1/m;

    iget-object v2, p0, Lg1/K;->I:LQ0/b;

    iget-object v3, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v3}, LB/d;->m()LD1/c;

    move-result-object v3

    iget-object v2, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v2}, LB/d;->r()LD1/m;

    move-result-object v4

    invoke-virtual {v2}, LB/d;->j()LO0/s;

    move-result-object v5

    invoke-virtual {v2}, LB/d;->s()J

    move-result-wide v6

    iget-object v8, v2, LB/d;->K:Ljava/lang/Object;

    check-cast v8, LR0/c;

    invoke-virtual {v2, p4}, LB/d;->D(LD1/c;)V

    invoke-virtual {v2, v1}, LB/d;->F(LD1/m;)V

    invoke-virtual {v2, p1}, LB/d;->C(LO0/s;)V

    invoke-virtual {v2, p2, p3}, LB/d;->G(J)V

    iput-object p6, v2, LB/d;->K:Ljava/lang/Object;

    invoke-interface {p1}, LO0/s;->g()V

    :try_start_0
    invoke-interface {p5, p0}, Lg1/p;->m0(Lg1/K;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {p1}, LO0/s;->b()V

    invoke-virtual {v2, v3}, LB/d;->D(LD1/c;)V

    invoke-virtual {v2, v4}, LB/d;->F(LD1/m;)V

    invoke-virtual {v2, v5}, LB/d;->C(LO0/s;)V

    invoke-virtual {v2, v6, v7}, LB/d;->G(J)V

    iput-object v8, v2, LB/d;->K:Ljava/lang/Object;

    iput-object v0, p0, Lg1/K;->J:Lg1/p;

    return-void

    :catchall_0
    move-exception p2

    invoke-interface {p1}, LO0/s;->b()V

    invoke-virtual {v2, v3}, LB/d;->D(LD1/c;)V

    invoke-virtual {v2, v4}, LB/d;->F(LD1/m;)V

    invoke-virtual {v2, v5}, LB/d;->C(LO0/s;)V

    invoke-virtual {v2, v6, v7}, LB/d;->G(J)V

    iput-object v8, v2, LB/d;->K:Ljava/lang/Object;

    throw p2
.end method

.method public final o0(F)F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-virtual {v0}, LQ0/b;->j()F

    move-result v0

    mul-float/2addr v0, p1

    return v0
.end method

.method public final q(JLK4/c;LR0/c;)V
    .locals 7

    iget-object v0, p0, Lg1/K;->J:Lg1/p;

    invoke-virtual {p0}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v3

    new-instance v6, LG1/i;

    const/16 v1, 0xa

    invoke-direct {v6, p0, v0, p3, v1}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v1, p4

    move-object v2, p0

    move-wide v4, p1

    invoke-virtual/range {v1 .. v6}, LR0/c;->f(LD1/c;LD1/m;JLK4/c;)V

    return-void
.end method

.method public final q0(J)F
    .locals 1

    iget-object v0, p0, Lg1/K;->I:LQ0/b;

    invoke-interface {v0, p1, p2}, LD1/c;->q0(J)F

    move-result p1

    return p1
.end method

.method public final y0(JFJFLQ0/c;LO0/n;I)V
    .locals 11

    move-object v0, p0

    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    move-wide v2, p1

    move v4, p3

    move-wide v5, p4

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, LQ0/b;->y0(JFJFLQ0/c;LO0/n;I)V

    return-void
.end method
