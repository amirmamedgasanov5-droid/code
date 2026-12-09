.class public final Lg1/u;
.super Lg1/j0;
.source "SourceFile"


# static fields
.field public static final z0:LO0/h;


# instance fields
.field public final x0:Lg1/D0;

.field public y0:Lg1/t;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object v0

    sget v1, LO0/u;->h:I

    sget-wide v1, LO0/u;->d:J

    invoke-virtual {v0, v1, v2}, LO0/h;->e(J)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, LO0/h;->k(F)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LO0/h;->l(I)V

    sput-object v0, Lg1/u;->z0:LO0/h;

    return-void
.end method

.method public constructor <init>(Lg1/I;)V
    .locals 2

    invoke-direct {p0, p1}, Lg1/j0;-><init>(Lg1/I;)V

    new-instance v0, Lg1/D0;

    invoke-direct {v0}, LH0/p;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, LH0/p;->L:I

    iput-object v0, p0, Lg1/u;->x0:Lg1/D0;

    iput-object p0, v0, LH0/p;->P:Lg1/j0;

    iget-object p1, p1, Lg1/I;->O:Lg1/I;

    if-eqz p1, :cond_0

    new-instance p1, Lg1/t;

    invoke-direct {p1, p0}, Lg1/S;-><init>(Lg1/j0;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lg1/u;->y0:Lg1/t;

    return-void
.end method


# virtual methods
.method public final H0(JFLK4/c;)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lg1/j0;->I1(JFLK4/c;LR0/c;)V

    iget-boolean p1, p0, Lg1/Q;->R:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lg1/j0;->W:Lg1/I;

    iget-object p1, p1, Lg1/I;->n0:Lg1/M;

    iget-object p1, p1, Lg1/M;->p:Lg1/a0;

    invoke-virtual {p1}, Lg1/a0;->Y0()V

    :goto_0
    return-void
.end method

.method public final H1(LO0/s;LR0/c;)V
    .locals 9

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    invoke-virtual {v0}, Lg1/I;->x()Lx0/b;

    move-result-object v0

    iget-object v2, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    aget-object v4, v2, v3

    check-cast v4, Lg1/I;

    invoke-virtual {v4}, Lg1/I;->I()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4, p1, p2}, Lg1/I;->i(LO0/s;LR0/c;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getShowLayoutBounds()Z

    move-result p2

    if-eqz p2, :cond_2

    iget-wide v0, p0, Le1/X;->K:J

    const/16 p2, 0x20

    shr-long v2, v0, p2

    long-to-int p2, v2

    int-to-float p2, p2

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float v6, p2, v2

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    long-to-int p2, v0

    int-to-float p2, p2

    sub-float v7, p2, v2

    const/high16 v4, 0x3f000000    # 0.5f

    const/high16 v5, 0x3f000000    # 0.5f

    sget-object v8, Lg1/u;->z0:LO0/h;

    move-object v3, p1

    invoke-interface/range {v3 .. v8}, LO0/s;->j(FFFFLO0/h;)V

    :cond_2
    return-void
.end method

.method public final I0(JFLR0/c;)V
    .locals 6

    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lg1/j0;->I1(JFLK4/c;LR0/c;)V

    iget-boolean p1, p0, Lg1/Q;->R:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lg1/j0;->W:Lg1/I;

    iget-object p1, p1, Lg1/I;->n0:Lg1/M;

    iget-object p1, p1, Lg1/M;->p:Lg1/a0;

    invoke-virtual {p1}, Lg1/a0;->Y0()V

    :goto_0
    return-void
.end method

.method public final Q0(Le1/l;)I
    .locals 5

    iget-object v0, p0, Lg1/u;->y0:Lg1/t;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lg1/t;->Q0(Le1/l;)I

    move-result p1

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget-boolean v1, v0, Lg1/a0;->U:Z

    const/4 v2, 0x1

    iget-object v3, v0, Lg1/a0;->g0:Lg1/J;

    if-nez v1, :cond_2

    iget-object v1, v0, Lg1/a0;->N:Lg1/M;

    iget-object v1, v1, Lg1/M;->d:Lg1/E;

    sget-object v4, Lg1/E;->I:Lg1/E;

    if-ne v1, v4, :cond_1

    iput-boolean v2, v3, Lg1/J;->f:Z

    iget-boolean v1, v3, Lg1/J;->b:Z

    if-eqz v1, :cond_2

    iput-boolean v2, v0, Lg1/a0;->e0:Z

    iput-boolean v2, v0, Lg1/a0;->f0:Z

    goto :goto_0

    :cond_1
    iput-boolean v2, v3, Lg1/J;->g:Z

    :cond_2
    :goto_0
    invoke-virtual {v0}, Lg1/a0;->p0()Lg1/u;

    move-result-object v1

    iput-boolean v2, v1, Lg1/Q;->S:Z

    invoke-virtual {v0}, Lg1/a0;->H()V

    invoke-virtual {v0}, Lg1/a0;->p0()Lg1/u;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lg1/Q;->S:Z

    iget-object v0, v3, Lg1/J;->i:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_1

    :cond_3
    const/high16 p1, -0x80000000

    :goto_1
    return p1
.end method

.method public final m0(I)I
    .locals 3

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->m()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->c(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final o1()V
    .locals 1

    iget-object v0, p0, Lg1/u;->y0:Lg1/t;

    if-nez v0, :cond_0

    new-instance v0, Lg1/t;

    invoke-direct {v0, p0}, Lg1/S;-><init>(Lg1/j0;)V

    iput-object v0, p0, Lg1/u;->y0:Lg1/t;

    :cond_0
    return-void
.end method

.method public final q(J)Le1/X;
    .locals 6

    invoke-virtual {p0, p1, p2}, Le1/X;->N0(J)V

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v2, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v2, v3

    check-cast v4, Lg1/I;

    iget-object v4, v4, Lg1/I;->n0:Lg1/M;

    iget-object v4, v4, Lg1/M;->p:Lg1/a0;

    sget-object v5, Lg1/G;->K:Lg1/G;

    iput-object v5, v4, Lg1/a0;->T:Lg1/G;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lg1/I;->d0:Le1/L;

    invoke-virtual {v0}, Lg1/I;->m()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, p0, v0, p1, p2}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object p1

    invoke-virtual {p0, p1}, Lg1/j0;->L1(Le1/M;)V

    invoke-virtual {p0}, Lg1/j0;->D1()V

    return-object p0
.end method

.method public final r1()Lg1/S;
    .locals 1

    iget-object v0, p0, Lg1/u;->y0:Lg1/t;

    return-object v0
.end method

.method public final t1()LH0/p;
    .locals 1

    iget-object v0, p0, Lg1/u;->x0:Lg1/D0;

    return-object v0
.end method

.method public final x0(I)I
    .locals 3

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->m()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->a(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final y(I)I
    .locals 3

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->m()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->g(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final z0(I)I
    .locals 3

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->m()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->e(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final z1(Lg1/d;JLg1/s;IZ)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v8, p2

    move-object/from16 v7, p4

    const/16 v17, 0x0

    const/4 v6, 0x1

    iget-object v2, v0, Lg1/j0;->W:Lg1/I;

    iget v3, v1, Lg1/d;->I:I

    packed-switch v3, :pswitch_data_0

    invoke-virtual {v2}, Lg1/I;->w()Lo1/j;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-boolean v3, v3, Lo1/j;->M:Z

    if-ne v3, v6, :cond_0

    move v3, v6

    goto :goto_0

    :cond_0
    move/from16 v3, v17

    :goto_0
    xor-int/2addr v3, v6

    goto :goto_1

    :pswitch_0
    move v3, v6

    :goto_1
    if-eqz v3, :cond_2

    invoke-virtual {v0, v8, v9}, Lg1/j0;->T1(J)Z

    move-result v3

    if-eqz v3, :cond_1

    move/from16 v5, p5

    move/from16 v18, p6

    move v3, v6

    goto :goto_2

    :cond_1
    move/from16 v5, p5

    invoke-static {v5, v6}, La1/q;->f(II)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual/range {p0 .. p0}, Lg1/j0;->s1()J

    move-result-wide v3

    invoke-virtual {v0, v8, v9, v3, v4}, Lg1/j0;->l1(JJ)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    const v4, 0x7fffffff

    and-int/2addr v3, v4

    const/high16 v4, 0x7f800000    # Float.POSITIVE_INFINITY

    if-ge v3, v4, :cond_3

    move v3, v6

    move/from16 v18, v17

    goto :goto_2

    :cond_2
    move/from16 v5, p5

    :cond_3
    move/from16 v18, p6

    move/from16 v3, v17

    :goto_2
    if-eqz v3, :cond_12

    iget v3, v7, Lg1/s;->K:I

    invoke-virtual {v2}, Lg1/I;->x()Lx0/b;

    move-result-object v2

    iget-object v4, v2, Lx0/b;->I:[Ljava/lang/Object;

    iget v2, v2, Lx0/b;->K:I

    sub-int/2addr v2, v6

    move/from16 v19, v2

    :goto_3
    if-ltz v19, :cond_10

    aget-object v2, v4, v19

    check-cast v2, Lg1/I;

    invoke-virtual {v2}, Lg1/I;->I()Z

    move-result v10

    if-eqz v10, :cond_e

    iget v10, v1, Lg1/d;->I:I

    packed-switch v10, :pswitch_data_1

    iget-object v10, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v11, v10, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v11, v8, v9, v6}, Lg1/j0;->q1(JZ)J

    move-result-wide v12

    iget-object v10, v10, Lg1/f0;->d:Lg1/j0;

    sget-object v11, Lg1/j0;->w0:Lg1/d;

    const/4 v15, 0x1

    move-object/from16 v14, p4

    move/from16 v16, v18

    invoke-virtual/range {v10 .. v16}, Lg1/j0;->y1(Lg1/d;JLg1/s;IZ)V

    move-object v10, v2

    move v11, v3

    move-object v12, v4

    move v13, v6

    move-object v14, v7

    goto :goto_4

    :pswitch_1
    move-object v10, v2

    move v11, v3

    move-object v12, v4

    move-wide/from16 v3, p2

    move-object/from16 v5, p4

    move v13, v6

    move/from16 v6, p5

    move-object v14, v7

    move/from16 v7, v18

    invoke-virtual/range {v2 .. v7}, Lg1/I;->z(JLg1/s;IZ)V

    :goto_4
    invoke-virtual/range {p4 .. p4}, Lg1/s;->b()J

    move-result-wide v2

    invoke-static {v2, v3}, Lg1/f;->l(J)F

    move-result v4

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_f

    invoke-static {v2, v3}, Lg1/f;->q(J)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-static {v2, v3}, Lg1/f;->p(J)Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v10, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v3, 0x10

    invoke-static {v3}, Lg1/k0;->g(I)Z

    move-result v4

    invoke-virtual {v2, v4}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v2

    if-nez v2, :cond_4

    goto/16 :goto_a

    :cond_4
    iget-boolean v4, v2, LH0/p;->V:Z

    if-eqz v4, :cond_11

    iget-object v4, v2, LH0/p;->I:LH0/p;

    iget-boolean v4, v4, LH0/p;->V:Z

    if-nez v4, :cond_5

    const-string v4, "visitLocalDescendants called on an unattached node"

    invoke-static {v4}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_5
    iget-object v2, v2, LH0/p;->I:LH0/p;

    iget v4, v2, LH0/p;->L:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_11

    :goto_5
    if-eqz v2, :cond_11

    iget v4, v2, LH0/p;->K:I

    and-int/2addr v4, v3

    if-eqz v4, :cond_d

    const/4 v4, 0x0

    move-object v5, v2

    move-object v6, v4

    :goto_6
    if-eqz v5, :cond_d

    instance-of v7, v5, Lg1/x0;

    if-eqz v7, :cond_6

    check-cast v5, Lg1/x0;

    invoke-interface {v5}, Lg1/x0;->U()Z

    move-result v5

    if-eqz v5, :cond_c

    iget-object v2, v14, Lg1/s;->I:LO/H;

    iget v2, v2, LO/H;->b:I

    sub-int/2addr v2, v13

    iput v2, v14, Lg1/s;->K:I

    goto :goto_9

    :cond_6
    iget v7, v5, LH0/p;->K:I

    and-int/2addr v7, v3

    if-eqz v7, :cond_c

    instance-of v7, v5, Lg1/n;

    if-eqz v7, :cond_c

    move-object v7, v5

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    move/from16 v10, v17

    :goto_7
    if-eqz v7, :cond_b

    iget v15, v7, LH0/p;->K:I

    and-int/2addr v15, v3

    if-eqz v15, :cond_a

    add-int/2addr v10, v13

    if-ne v10, v13, :cond_7

    move-object v5, v7

    goto :goto_8

    :cond_7
    if-nez v6, :cond_8

    new-instance v6, Lx0/b;

    new-array v15, v3, [LH0/p;

    invoke-direct {v6, v15}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_8
    if-eqz v5, :cond_9

    invoke-virtual {v6, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v5, v4

    :cond_9
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_a
    :goto_8
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_7

    :cond_b
    if-ne v10, v13, :cond_c

    goto :goto_6

    :cond_c
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v5

    goto :goto_6

    :cond_d
    iget-object v2, v2, LH0/p;->N:LH0/p;

    goto :goto_5

    :cond_e
    move v11, v3

    move-object v12, v4

    move v13, v6

    move-object v14, v7

    :cond_f
    :goto_9
    add-int/lit8 v19, v19, -0x1

    move/from16 v5, p5

    move v3, v11

    move-object v4, v12

    move v6, v13

    move-object v7, v14

    goto/16 :goto_3

    :cond_10
    move v11, v3

    move-object v14, v7

    :cond_11
    :goto_a
    iput v11, v14, Lg1/s;->K:I

    :cond_12
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_1
    .end packed-switch
.end method
