.class public abstract Lg1/j0;
.super Lg1/Q;
.source "SourceFile"

# interfaces
.implements Le1/K;
.implements Le1/v;
.implements Lg1/t0;


# static fields
.field public static final s0:LO0/M;

.field public static final t0:Lg1/x;

.field public static final u0:[F

.field public static final v0:Lg1/d;

.field public static final w0:Lg1/d;


# instance fields
.field public final W:Lg1/I;

.field public X:Lg1/j0;

.field public Y:Lg1/j0;

.field public Z:Z

.field public a0:Z

.field public b0:LK4/c;

.field public c0:LD1/c;

.field public d0:LD1/m;

.field public e0:F

.field public f0:Le1/M;

.field public g0:LO/D;

.field public h0:J

.field public i0:F

.field public j0:LN0/a;

.field public k0:Lg1/x;

.field public l0:LR0/c;

.field public m0:LO0/s;

.field public n0:LH1/r;

.field public final o0:Lg1/g0;

.field public p0:Z

.field public q0:Lg1/r0;

.field public r0:LR0/c;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LO0/M;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, LO0/M;->J:F

    iput v1, v0, LO0/M;->K:F

    iput v1, v0, LO0/M;->L:F

    sget-wide v1, LO0/C;->a:J

    iput-wide v1, v0, LO0/M;->P:J

    iput-wide v1, v0, LO0/M;->Q:J

    const/high16 v1, 0x41000000    # 8.0f

    iput v1, v0, LO0/M;->U:F

    sget-wide v1, LO0/T;->b:J

    iput-wide v1, v0, LO0/M;->V:J

    sget-object v1, LO0/q;->a:LO0/L;

    iput-object v1, v0, LO0/M;->W:LO0/P;

    const/4 v1, 0x0

    iput v1, v0, LO0/M;->Y:I

    const-wide v1, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v1, v0, LO0/M;->Z:J

    invoke-static {}, LO3/y;->a()LD1/d;

    move-result-object v1

    iput-object v1, v0, LO0/M;->a0:LD1/c;

    sget-object v1, LD1/m;->I:LD1/m;

    iput-object v1, v0, LO0/M;->b0:LD1/m;

    const/4 v1, 0x3

    iput v1, v0, LO0/M;->e0:I

    sput-object v0, Lg1/j0;->s0:LO0/M;

    new-instance v0, Lg1/x;

    invoke-direct {v0}, Lg1/x;-><init>()V

    sput-object v0, Lg1/j0;->t0:Lg1/x;

    invoke-static {}, LO0/G;->a()[F

    move-result-object v0

    sput-object v0, Lg1/j0;->u0:[F

    new-instance v0, Lg1/d;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lg1/d;-><init>(I)V

    sput-object v0, Lg1/j0;->v0:Lg1/d;

    new-instance v0, Lg1/d;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lg1/d;-><init>(I)V

    sput-object v0, Lg1/j0;->w0:Lg1/d;

    return-void
.end method

.method public constructor <init>(Lg1/I;)V
    .locals 2

    invoke-direct {p0}, Lg1/Q;-><init>()V

    iput-object p1, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, p1, Lg1/I;->f0:LD1/c;

    iput-object v0, p0, Lg1/j0;->c0:LD1/c;

    iget-object p1, p1, Lg1/I;->g0:LD1/m;

    iput-object p1, p0, Lg1/j0;->d0:LD1/m;

    const p1, 0x3f4ccccd    # 0.8f

    iput p1, p0, Lg1/j0;->e0:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lg1/j0;->h0:J

    new-instance p1, Lg1/g0;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lg1/g0;-><init>(Lg1/j0;I)V

    iput-object p1, p0, Lg1/j0;->o0:Lg1/g0;

    return-void
.end method

.method public static M1(Le1/v;)Lg1/j0;
    .locals 1

    instance-of v0, p0, Le1/J;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Le1/J;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, v0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    if-nez v0, :cond_2

    :cond_1
    const-string v0, "null cannot be cast to non-null type androidx.compose.ui.node.NodeCoordinator"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    check-cast v0, Lg1/j0;

    :cond_2
    return-object v0
.end method


# virtual methods
.method public final A1()V
    .locals 1

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lg1/r0;->invalidate()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/j0;->A1()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final B(Le1/v;JZ)J
    .locals 2

    instance-of v0, p1, Le1/J;

    if-eqz v0, :cond_0

    check-cast p1, Le1/J;

    iget-object v0, p1, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->C1()V

    const-wide v0, -0x7fffffff80000000L    # -1.0609978955E-314

    xor-long/2addr p2, v0

    invoke-virtual {p1, p0, p2, p3, p4}, Le1/J;->B(Le1/v;JZ)J

    move-result-wide p1

    xor-long/2addr p1, v0

    return-wide p1

    :cond_0
    invoke-static {p1}, Lg1/j0;->M1(Le1/v;)Lg1/j0;

    move-result-object p1

    invoke-virtual {p1}, Lg1/j0;->C1()V

    invoke-virtual {p0, p1}, Lg1/j0;->p1(Lg1/j0;)Lg1/j0;

    move-result-object v0

    :goto_0
    if-eq p1, v0, :cond_1

    invoke-virtual {p1, p2, p3, p4}, Lg1/j0;->N1(JZ)J

    move-result-wide p2

    iget-object p1, p1, Lg1/j0;->Y:Lg1/j0;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0, p2, p3, p4}, Lg1/j0;->j1(Lg1/j0;JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final B1()Z
    .locals 2

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_0

    iget v0, p0, Lg1/j0;->e0:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    iget-object v0, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/j0;->B1()Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final C(J)J
    .locals 3

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-static {p0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v0

    iget-object v1, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->A()V

    iget-object v1, v1, Lh1/v;->E0:[F

    invoke-static {p1, p2, v1}, LO0/G;->b(J[F)J

    move-result-wide p1

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Le1/v;->j0(J)J

    move-result-wide v1

    invoke-static {p1, p2, v1, v2}, LN0/b;->g(JJ)J

    move-result-wide p1

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, p2, v1}, Lg1/j0;->B(Le1/v;JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final C1()V
    .locals 1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    invoke-virtual {v0}, Lg1/M;->b()V

    return-void
.end method

.method public final D1()V
    .locals 13

    const/16 v0, 0x80

    invoke-static {v0}, Lg1/k0;->g(I)Z

    move-result v1

    invoke-virtual {p0, v1}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v1

    if-eqz v1, :cond_c

    iget-object v1, v1, LH0/p;->I:LH0/p;

    iget v1, v1, LH0/p;->L:I

    and-int/2addr v1, v0

    if-eqz v1, :cond_c

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LF0/h;->e()LK4/c;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    invoke-static {v1}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v4

    :try_start_0
    invoke-static {v0}, Lg1/k0;->g(I)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v6

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    :cond_1
    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v6

    iget-object v6, v6, LH0/p;->M:LH0/p;

    if-nez v6, :cond_2

    goto/16 :goto_7

    :cond_2
    :goto_1
    invoke-virtual {p0, v5}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v5

    :goto_2
    if-eqz v5, :cond_b

    iget v7, v5, LH0/p;->L:I

    and-int/2addr v7, v0

    if-eqz v7, :cond_b

    iget v7, v5, LH0/p;->K:I

    and-int/2addr v7, v0

    if-eqz v7, :cond_a

    move-object v8, v2

    move-object v7, v5

    :goto_3
    if-eqz v7, :cond_a

    instance-of v9, v7, Lg1/y;

    if-eqz v9, :cond_3

    check-cast v7, Lg1/y;

    iget-wide v9, p0, Le1/X;->K:J

    invoke-interface {v7, v9, v10}, Lg1/y;->a0(J)V

    goto :goto_6

    :cond_3
    iget v9, v7, LH0/p;->K:I

    and-int/2addr v9, v0

    if-eqz v9, :cond_9

    instance-of v9, v7, Lg1/n;

    if-eqz v9, :cond_9

    move-object v9, v7

    check-cast v9, Lg1/n;

    iget-object v9, v9, Lg1/n;->X:LH0/p;

    const/4 v10, 0x0

    :goto_4
    const/4 v11, 0x1

    if-eqz v9, :cond_8

    iget v12, v9, LH0/p;->K:I

    and-int/2addr v12, v0

    if-eqz v12, :cond_7

    add-int/lit8 v10, v10, 0x1

    if-ne v10, v11, :cond_4

    move-object v7, v9

    goto :goto_5

    :cond_4
    if-nez v8, :cond_5

    new-instance v8, Lx0/b;

    const/16 v11, 0x10

    new-array v11, v11, [LH0/p;

    invoke-direct {v8, v11}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_5
    if-eqz v7, :cond_6

    invoke-virtual {v8, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v7, v2

    :cond_6
    invoke-virtual {v8, v9}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_7
    :goto_5
    iget-object v9, v9, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_8
    if-ne v10, v11, :cond_9

    goto :goto_3

    :cond_9
    :goto_6
    invoke-static {v8}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v7

    goto :goto_3

    :cond_a
    if-eq v5, v6, :cond_b

    iget-object v5, v5, LH0/p;->N:LH0/p;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_b
    :goto_7
    invoke-static {v1, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    goto :goto_9

    :goto_8
    invoke-static {v1, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v0

    :cond_c
    :goto_9
    return-void
.end method

.method public final E1()V
    .locals 10

    const/16 v0, 0x80

    invoke-static {v0}, Lg1/k0;->g(I)Z

    move-result v1

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v2

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, v2, LH0/p;->M:LH0/p;

    if-nez v2, :cond_1

    goto/16 :goto_6

    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_a

    iget v3, v1, LH0/p;->L:I

    and-int/2addr v3, v0

    if-eqz v3, :cond_a

    iget v3, v1, LH0/p;->K:I

    and-int/2addr v3, v0

    if-eqz v3, :cond_9

    const/4 v3, 0x0

    move-object v4, v1

    move-object v5, v3

    :goto_2
    if-eqz v4, :cond_9

    instance-of v6, v4, Lg1/y;

    if-eqz v6, :cond_2

    check-cast v4, Lg1/y;

    invoke-interface {v4, p0}, Lg1/y;->M0(Le1/v;)V

    goto :goto_5

    :cond_2
    iget v6, v4, LH0/p;->K:I

    and-int/2addr v6, v0

    if-eqz v6, :cond_8

    instance-of v6, v4, Lg1/n;

    if-eqz v6, :cond_8

    move-object v6, v4

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x1

    if-eqz v6, :cond_7

    iget v9, v6, LH0/p;->K:I

    and-int/2addr v9, v0

    if-eqz v9, :cond_6

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_3

    move-object v4, v6

    goto :goto_4

    :cond_3
    if-nez v5, :cond_4

    new-instance v5, Lx0/b;

    const/16 v8, 0x10

    new-array v8, v8, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v5, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_5
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_6
    :goto_4
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_7
    if-ne v7, v8, :cond_8

    goto :goto_2

    :cond_8
    :goto_5
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_2

    :cond_9
    if-eq v1, v2, :cond_a

    iget-object v1, v1, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_a
    :goto_6
    return-void
.end method

.method public final F1()V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg1/j0;->Z:Z

    iget-object v0, p0, Lg1/j0;->o0:Lg1/g0;

    invoke-virtual {v0}, Lg1/g0;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lg1/j0;->K1()V

    iget-wide v0, p0, Lg1/j0;->h0:J

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, LD1/j;->b(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->N()V

    :cond_0
    return-void
.end method

.method public final G1(LH0/p;Lg1/d;JLg1/s;IZFZ)V
    .locals 20

    move-object/from16 v11, p1

    move-object/from16 v12, p5

    move/from16 v7, p6

    move/from16 v13, p7

    const/4 v2, 0x0

    const/4 v14, 0x1

    if-nez v11, :cond_0

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v2, p3

    move-object/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-virtual/range {v0 .. v6}, Lg1/j0;->z1(Lg1/d;JLg1/s;IZ)V

    goto/16 :goto_d

    :cond_0
    const/4 v3, 0x3

    invoke-static {v7, v3}, La1/q;->f(II)Z

    move-result v4

    const/4 v5, 0x2

    if-nez v4, :cond_1

    const/4 v4, 0x4

    invoke-static {v7, v4}, La1/q;->f(II)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_7

    :cond_1
    move-object v4, v11

    const/4 v6, 0x0

    :goto_0
    if-eqz v4, :cond_10

    instance-of v8, v4, Lg1/x0;

    if-eqz v8, :cond_9

    check-cast v4, Lg1/x0;

    invoke-interface {v4}, Lg1/x0;->X()J

    move-result-wide v8

    const/16 v4, 0x20

    shr-long v0, p3, v4

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    move-object/from16 v6, p0

    iget-object v4, v6, Lg1/j0;->W:Lg1/I;

    iget-object v10, v4, Lg1/I;->g0:LD1/m;

    sget v16, Lg1/E0;->b:I

    const-wide/high16 v16, -0x8000000000000000L

    and-long v16, v8, v16

    const-wide/16 v18, 0x0

    cmp-long v16, v16, v18

    sget-object v15, LD1/m;->I:LD1/m;

    if-eqz v16, :cond_3

    if-ne v10, v15, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v5, v8, v9}, Lg1/d;->a(IJ)I

    move-result v10

    goto :goto_2

    :cond_3
    :goto_1
    invoke-static {v2, v8, v9}, Lg1/d;->a(IJ)I

    move-result v10

    :goto_2
    neg-int v10, v10

    int-to-float v10, v10

    cmpl-float v1, v1, v10

    if-ltz v1, :cond_10

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Le1/X;->F0()I

    move-result v1

    iget-object v4, v4, Lg1/I;->g0:LD1/m;

    if-eqz v16, :cond_5

    if-ne v4, v15, :cond_4

    goto :goto_3

    :cond_4
    invoke-static {v2, v8, v9}, Lg1/d;->a(IJ)I

    move-result v4

    goto :goto_4

    :cond_5
    :goto_3
    invoke-static {v5, v8, v9}, Lg1/d;->a(IJ)I

    move-result v4

    :goto_4
    add-int/2addr v1, v4

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_10

    const-wide v0, 0xffffffffL

    and-long v0, p3, v0

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v14, v8, v9}, Lg1/d;->a(IJ)I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    cmpl-float v1, v1, v4

    if-ltz v1, :cond_10

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Le1/X;->C0()I

    move-result v1

    invoke-static {v3, v8, v9}, Lg1/d;->a(IJ)I

    move-result v3

    add-int/2addr v3, v1

    int-to-float v1, v3

    cmpg-float v0, v0, v1

    if-gez v0, :cond_10

    new-instance v15, Lg1/h0;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lg1/h0;-><init>(Lg1/j0;LH0/p;Lg1/d;JLg1/s;IZFZ)V

    iget v0, v12, Lg1/s;->K:I

    invoke-static/range {p5 .. p5}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    iget-object v2, v12, Lg1/s;->J:LO/A;

    iget-object v3, v12, Lg1/s;->I:LO/H;

    const/4 v4, 0x0

    if-ne v0, v1, :cond_6

    iget v0, v12, Lg1/s;->K:I

    add-int/lit8 v1, v0, 0x1

    iget v5, v3, LO/H;->b:I

    invoke-virtual {v12, v1, v5}, Lg1/s;->c(II)V

    iget v1, v12, Lg1/s;->K:I

    add-int/2addr v1, v14

    iput v1, v12, Lg1/s;->K:I

    invoke-virtual {v3, v11}, LO/H;->a(Ljava/lang/Object;)V

    invoke-static {v4, v13, v14}, Lg1/f;->a(FZZ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, LO/A;->a(J)V

    invoke-virtual {v15}, Lg1/h0;->invoke()Ljava/lang/Object;

    iput v0, v12, Lg1/s;->K:I

    goto/16 :goto_d

    :cond_6
    invoke-virtual/range {p5 .. p5}, Lg1/s;->b()J

    move-result-wide v0

    iget v5, v12, Lg1/s;->K:I

    invoke-static {v0, v1}, Lg1/f;->p(J)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-static/range {p5 .. p5}, LP3/v5;->c(Ljava/util/List;)I

    move-result v0

    iput v0, v12, Lg1/s;->K:I

    add-int/lit8 v1, v0, 0x1

    iget v6, v3, LO/H;->b:I

    invoke-virtual {v12, v1, v6}, Lg1/s;->c(II)V

    iget v1, v12, Lg1/s;->K:I

    add-int/2addr v1, v14

    iput v1, v12, Lg1/s;->K:I

    invoke-virtual {v3, v11}, LO/H;->a(Ljava/lang/Object;)V

    invoke-static {v4, v13, v14}, Lg1/f;->a(FZZ)J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, LO/A;->a(J)V

    invoke-virtual {v15}, Lg1/h0;->invoke()Ljava/lang/Object;

    iput v0, v12, Lg1/s;->K:I

    invoke-virtual/range {p5 .. p5}, Lg1/s;->b()J

    move-result-wide v0

    invoke-static {v0, v1}, Lg1/f;->l(J)F

    move-result v0

    cmpg-float v0, v0, v4

    if-gez v0, :cond_7

    add-int/lit8 v0, v5, 0x1

    iget v1, v12, Lg1/s;->K:I

    add-int/2addr v1, v14

    invoke-virtual {v12, v0, v1}, Lg1/s;->c(II)V

    :cond_7
    iput v5, v12, Lg1/s;->K:I

    goto/16 :goto_d

    :cond_8
    invoke-static {v0, v1}, Lg1/f;->l(J)F

    move-result v0

    cmpl-float v0, v0, v4

    if-lez v0, :cond_1b

    iget v0, v12, Lg1/s;->K:I

    add-int/lit8 v1, v0, 0x1

    iget v5, v3, LO/H;->b:I

    invoke-virtual {v12, v1, v5}, Lg1/s;->c(II)V

    iget v1, v12, Lg1/s;->K:I

    add-int/2addr v1, v14

    iput v1, v12, Lg1/s;->K:I

    invoke-virtual {v3, v11}, LO/H;->a(Ljava/lang/Object;)V

    invoke-static {v4, v13, v14}, Lg1/f;->a(FZZ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, LO/A;->a(J)V

    invoke-virtual {v15}, Lg1/h0;->invoke()Ljava/lang/Object;

    iput v0, v12, Lg1/s;->K:I

    goto/16 :goto_d

    :cond_9
    iget v0, v4, LH0/p;->K:I

    const/16 v1, 0x10

    and-int/2addr v0, v1

    if-eqz v0, :cond_f

    instance-of v0, v4, Lg1/n;

    if-eqz v0, :cond_f

    move-object v0, v4

    check-cast v0, Lg1/n;

    iget-object v0, v0, Lg1/n;->X:LH0/p;

    move v1, v2

    :goto_5
    if-eqz v0, :cond_e

    iget v8, v0, LH0/p;->K:I

    const/16 v9, 0x10

    and-int/2addr v8, v9

    if-eqz v8, :cond_d

    add-int/2addr v1, v14

    if-ne v1, v14, :cond_a

    move-object v4, v0

    goto :goto_6

    :cond_a
    if-nez v6, :cond_b

    new-instance v6, Lx0/b;

    new-array v8, v9, [LH0/p;

    invoke-direct {v6, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_b
    if-eqz v4, :cond_c

    invoke-virtual {v6, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v4, 0x0

    :cond_c
    invoke-virtual {v6, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_d
    :goto_6
    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_5

    :cond_e
    if-ne v1, v14, :cond_f

    goto/16 :goto_0

    :cond_f
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto/16 :goto_0

    :cond_10
    :goto_7
    if-eqz p9, :cond_11

    invoke-virtual/range {p0 .. p8}, Lg1/j0;->x1(LH0/p;Lg1/d;JLg1/s;IZF)V

    goto/16 :goto_d

    :cond_11
    move-object/from16 v3, p2

    iget v0, v3, Lg1/d;->I:I

    packed-switch v0, :pswitch_data_0

    goto :goto_c

    :pswitch_0
    move-object v0, v11

    const/4 v1, 0x0

    :goto_8
    if-eqz v0, :cond_1a

    instance-of v4, v0, Lg1/x0;

    if-eqz v4, :cond_13

    check-cast v0, Lg1/x0;

    invoke-interface {v0}, Lg1/x0;->I0()V

    :cond_12
    const/16 v8, 0x10

    goto :goto_b

    :cond_13
    iget v4, v0, LH0/p;->K:I

    const/16 v5, 0x10

    and-int/2addr v4, v5

    if-eqz v4, :cond_12

    instance-of v4, v0, Lg1/n;

    if-eqz v4, :cond_12

    move-object v4, v0

    check-cast v4, Lg1/n;

    iget-object v4, v4, Lg1/n;->X:LH0/p;

    move v5, v2

    :goto_9
    if-eqz v4, :cond_18

    iget v6, v4, LH0/p;->K:I

    const/16 v8, 0x10

    and-int/2addr v6, v8

    if-eqz v6, :cond_17

    add-int/2addr v5, v14

    if-ne v5, v14, :cond_14

    move-object v0, v4

    goto :goto_a

    :cond_14
    if-nez v1, :cond_15

    new-instance v1, Lx0/b;

    new-array v6, v8, [LH0/p;

    invoke-direct {v1, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_15
    if-eqz v0, :cond_16

    invoke-virtual {v1, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v0, 0x0

    :cond_16
    invoke-virtual {v1, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_17
    :goto_a
    iget-object v4, v4, LH0/p;->N:LH0/p;

    goto :goto_9

    :cond_18
    const/16 v8, 0x10

    if-ne v5, v14, :cond_19

    goto :goto_8

    :cond_19
    :goto_b
    invoke-static {v1}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v0

    goto :goto_8

    :cond_1a
    :goto_c
    invoke-virtual/range {p2 .. p2}, Lg1/d;->b()I

    move-result v0

    invoke-static {v11, v0}, Lg1/f;->e(Lg1/m;I)LH0/p;

    move-result-object v1

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Lg1/j0;->G1(LH0/p;Lg1/d;JLg1/s;IZFZ)V

    :cond_1b
    :goto_d
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public abstract H1(LO0/s;LR0/c;)V
.end method

.method public abstract I0(JFLR0/c;)V
.end method

.method public final I1(JFLK4/c;LR0/c;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lg1/j0;->W:Lg1/I;

    if-eqz p5, :cond_3

    if-nez p4, :cond_0

    goto :goto_0

    :cond_0
    const-string p4, "both ways to create layers shouldn\'t be used together"

    invoke-static {p4}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_0
    iget-object p4, p0, Lg1/j0;->r0:LR0/c;

    if-eq p4, p5, :cond_1

    iput-object v2, p0, Lg1/j0;->r0:LR0/c;

    invoke-virtual {p0, v2, v0}, Lg1/j0;->R1(LK4/c;Z)V

    iput-object p5, p0, Lg1/j0;->r0:LR0/c;

    :cond_1
    iget-object p4, p0, Lg1/j0;->q0:Lg1/r0;

    if-nez p4, :cond_5

    invoke-static {v3}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p4

    iget-object v0, p0, Lg1/j0;->n0:LH1/r;

    if-nez v0, :cond_2

    new-instance v0, Lg1/g0;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lg1/g0;-><init>(Lg1/j0;I)V

    new-instance v2, LH1/r;

    const/4 v4, 0x3

    invoke-direct {v2, p0, v4, v0}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v2, p0, Lg1/j0;->n0:LH1/r;

    move-object v0, v2

    :cond_2
    check-cast p4, Lh1/v;

    iget-object v2, p0, Lg1/j0;->o0:Lg1/g0;

    invoke-virtual {p4, v0, v2, p5}, Lh1/v;->g(LK4/e;Lg1/g0;LR0/c;)Lg1/r0;

    move-result-object p4

    iget-wide v4, p0, Le1/X;->K:J

    move-object p5, p4

    check-cast p5, Lh1/v0;

    invoke-virtual {p5, v4, v5}, Lh1/v0;->e(J)V

    invoke-virtual {p5, p1, p2}, Lh1/v0;->d(J)V

    iput-object p4, p0, Lg1/j0;->q0:Lg1/r0;

    iput-boolean v1, v3, Lg1/I;->q0:Z

    invoke-virtual {v2}, Lg1/g0;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_3
    iget-object p5, p0, Lg1/j0;->r0:LR0/c;

    if-eqz p5, :cond_4

    iput-object v2, p0, Lg1/j0;->r0:LR0/c;

    invoke-virtual {p0, v2, v0}, Lg1/j0;->R1(LK4/c;Z)V

    :cond_4
    invoke-virtual {p0, p4, v0}, Lg1/j0;->R1(LK4/c;Z)V

    :cond_5
    :goto_1
    iget-wide p4, p0, Lg1/j0;->h0:J

    invoke-static {p4, p5, p1, p2}, LD1/j;->b(JJ)Z

    move-result p4

    if-nez p4, :cond_8

    invoke-static {v3}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p4

    const/high16 p5, -0x3f800000    # -4.0f

    check-cast p4, Lh1/v;

    invoke-virtual {p4, p5}, Lh1/v;->J(F)V

    iput-wide p1, p0, Lg1/j0;->h0:J

    iget-object p4, v3, Lg1/I;->n0:Lg1/M;

    iget-object p4, p4, Lg1/M;->p:Lg1/a0;

    invoke-virtual {p4}, Lg1/a0;->V0()V

    iget-object p4, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz p4, :cond_6

    check-cast p4, Lh1/v0;

    invoke-virtual {p4, p1, p2}, Lh1/v0;->d(J)V

    goto :goto_2

    :cond_6
    iget-object p1, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lg1/j0;->A1()V

    :cond_7
    :goto_2
    invoke-virtual {v3}, Lg1/I;->N()V

    invoke-static {p0}, Lg1/Q;->f1(Lg1/j0;)V

    iget-object p1, v3, Lg1/I;->U:Lh1/v;

    if-eqz p1, :cond_8

    invoke-virtual {p1, v3}, Lh1/v;->w(Lg1/I;)V

    :cond_8
    iput p3, p0, Lg1/j0;->i0:F

    iget-boolean p1, p0, Lg1/Q;->S:Z

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lg1/j0;->b1()Le1/M;

    move-result-object p1

    invoke-virtual {p0, p1}, Lg1/Q;->V0(Le1/M;)V

    :cond_9
    iget-object p1, v3, Lg1/I;->m0:Lg1/f0;

    iget-object p1, p1, Lg1/f0;->d:Lg1/j0;

    if-ne p0, p1, :cond_a

    invoke-static {v3}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object p1

    iget-object p2, v3, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->p:Lg1/a0;

    iget-boolean p2, p2, Lg1/a0;->S:Z

    xor-int/2addr p2, v1

    invoke-virtual {p1, v3, p2}, Lp1/a;->g(Lg1/I;Z)V

    :cond_a
    return-void
.end method

.method public final J1(LN0/a;ZZ)V
    .locals 11

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    const-wide v1, 0xffffffffL

    const/16 v3, 0x20

    if-eqz v0, :cond_4

    iget-boolean v4, p0, Lg1/j0;->a0:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lg1/j0;->s1()J

    move-result-wide p2

    shr-long v6, p2, v3

    long-to-int v4, v6

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    and-long/2addr p2, v1

    long-to-int p2, p2

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    div-float/2addr p2, v6

    neg-float p3, v4

    neg-float v6, p2

    iget-wide v7, p0, Le1/X;->K:J

    shr-long v9, v7, v3

    long-to-int v9, v9

    int-to-float v9, v9

    add-float/2addr v9, v4

    and-long/2addr v7, v1

    long-to-int v4, v7

    int-to-float v4, v4

    add-float/2addr v4, p2

    invoke-virtual {p1, p3, v6, v9, v4}, LN0/a;->e(FFFF)V

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    iget-wide p2, p0, Le1/X;->K:J

    shr-long v6, p2, v3

    long-to-int v4, v6

    int-to-float v4, v4

    and-long/2addr p2, v1

    long-to-int p2, p2

    int-to-float p2, p2

    invoke-virtual {p1, v5, v5, v4, p2}, LN0/a;->e(FFFF)V

    :cond_1
    :goto_0
    invoke-virtual {p1}, LN0/a;->f()Z

    move-result p2

    if-eqz p2, :cond_2

    return-void

    :cond_2
    check-cast v0, Lh1/v0;

    invoke-virtual {v0}, Lh1/v0;->b()[F

    move-result-object p2

    iget-boolean p3, v0, Lh1/v0;->a0:Z

    if-nez p3, :cond_4

    if-nez p2, :cond_3

    iput v5, p1, LN0/a;->b:F

    iput v5, p1, LN0/a;->c:F

    iput v5, p1, LN0/a;->d:F

    iput v5, p1, LN0/a;->e:F

    goto :goto_1

    :cond_3
    invoke-static {p2, p1}, LO0/G;->c([FLN0/a;)V

    :cond_4
    :goto_1
    iget-wide p2, p0, Lg1/j0;->h0:J

    shr-long v3, p2, v3

    long-to-int v0, v3

    iget v3, p1, LN0/a;->b:F

    int-to-float v0, v0

    add-float/2addr v3, v0

    iput v3, p1, LN0/a;->b:F

    iget v3, p1, LN0/a;->d:F

    add-float/2addr v3, v0

    iput v3, p1, LN0/a;->d:F

    and-long/2addr p2, v1

    long-to-int p2, p2

    iget p3, p1, LN0/a;->c:F

    int-to-float p2, p2

    add-float/2addr p3, p2

    iput p3, p1, LN0/a;->c:F

    iget p3, p1, LN0/a;->e:F

    add-float/2addr p3, p2

    iput p3, p1, LN0/a;->e:F

    return-void
.end method

.method public final K1()V
    .locals 2

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lg1/j0;->r0:LR0/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lg1/j0;->r0:LR0/c;

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lg1/j0;->R1(LK4/c;Z)V

    iget-object v1, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v1, v0}, Lg1/I;->W(Z)V

    :cond_1
    return-void
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final L1(Le1/M;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    iget-object v3, v0, Lg1/j0;->f0:Le1/M;

    if-eq v1, v3, :cond_18

    iput-object v1, v0, Lg1/j0;->f0:Le1/M;

    iget-object v4, v0, Lg1/j0;->W:Lg1/I;

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    invoke-interface/range {p1 .. p1}, Le1/M;->a()I

    move-result v6

    invoke-interface {v3}, Le1/M;->a()I

    move-result v7

    if-ne v6, v7, :cond_0

    invoke-interface/range {p1 .. p1}, Le1/M;->b()I

    move-result v6

    invoke-interface {v3}, Le1/M;->b()I

    move-result v3

    if-eq v6, v3, :cond_f

    :cond_0
    invoke-interface/range {p1 .. p1}, Le1/M;->a()I

    move-result v3

    invoke-interface/range {p1 .. p1}, Le1/M;->b()I

    move-result v6

    iget-object v7, v0, Lg1/j0;->q0:Lg1/r0;

    const-wide v8, 0xffffffffL

    const/16 v10, 0x20

    if-eqz v7, :cond_1

    int-to-long v11, v3

    shl-long/2addr v11, v10

    int-to-long v13, v6

    and-long/2addr v13, v8

    or-long/2addr v11, v13

    check-cast v7, Lh1/v0;

    invoke-virtual {v7, v11, v12}, Lh1/v0;->e(J)V

    goto :goto_0

    :cond_1
    invoke-virtual {v4}, Lg1/I;->I()Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v7, v0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Lg1/j0;->A1()V

    :cond_2
    :goto_0
    int-to-long v11, v3

    shl-long v10, v11, v10

    int-to-long v6, v6

    and-long/2addr v6, v8

    or-long/2addr v6, v10

    invoke-virtual {v0, v6, v7}, Le1/X;->M0(J)V

    iget-object v3, v0, Lg1/j0;->b0:LK4/c;

    if-eqz v3, :cond_3

    invoke-virtual {v0, v5}, Lg1/j0;->S1(Z)Z

    :cond_3
    const/4 v3, 0x4

    invoke-static {v3}, Lg1/k0;->g(I)Z

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v7

    if-eqz v6, :cond_4

    goto :goto_1

    :cond_4
    iget-object v7, v7, LH0/p;->M:LH0/p;

    if-nez v7, :cond_5

    goto/16 :goto_7

    :cond_5
    :goto_1
    invoke-virtual {v0, v6}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v6

    :goto_2
    if-eqz v6, :cond_e

    iget v8, v6, LH0/p;->L:I

    and-int/2addr v8, v3

    if-eqz v8, :cond_e

    iget v8, v6, LH0/p;->K:I

    and-int/2addr v8, v3

    if-eqz v8, :cond_d

    const/4 v8, 0x0

    move-object v9, v6

    move-object v10, v8

    :goto_3
    if-eqz v9, :cond_d

    instance-of v11, v9, Lg1/p;

    if-eqz v11, :cond_6

    check-cast v9, Lg1/p;

    invoke-interface {v9}, Lg1/p;->H0()V

    goto :goto_6

    :cond_6
    iget v11, v9, LH0/p;->K:I

    and-int/2addr v11, v3

    if-eqz v11, :cond_c

    instance-of v11, v9, Lg1/n;

    if-eqz v11, :cond_c

    move-object v11, v9

    check-cast v11, Lg1/n;

    iget-object v11, v11, Lg1/n;->X:LH0/p;

    move v12, v5

    :goto_4
    if-eqz v11, :cond_b

    iget v13, v11, LH0/p;->K:I

    and-int/2addr v13, v3

    if-eqz v13, :cond_a

    add-int/2addr v12, v2

    if-ne v12, v2, :cond_7

    move-object v9, v11

    goto :goto_5

    :cond_7
    if-nez v10, :cond_8

    new-instance v10, Lx0/b;

    const/16 v13, 0x10

    new-array v13, v13, [LH0/p;

    invoke-direct {v10, v13}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_8
    if-eqz v9, :cond_9

    invoke-virtual {v10, v9}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v9, v8

    :cond_9
    invoke-virtual {v10, v11}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_a
    :goto_5
    iget-object v11, v11, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_b
    if-ne v12, v2, :cond_c

    goto :goto_3

    :cond_c
    :goto_6
    invoke-static {v10}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v9

    goto :goto_3

    :cond_d
    if-eq v6, v7, :cond_e

    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_e
    :goto_7
    iget-object v3, v4, Lg1/I;->U:Lh1/v;

    if-eqz v3, :cond_f

    invoke-virtual {v3, v4}, Lh1/v;->w(Lg1/I;)V

    :cond_f
    iget-object v3, v0, Lg1/j0;->g0:LO/D;

    if-eqz v3, :cond_10

    iget v3, v3, LO/D;->e:I

    if-eqz v3, :cond_10

    goto :goto_8

    :cond_10
    invoke-interface/range {p1 .. p1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_18

    :goto_8
    iget-object v3, v0, Lg1/j0;->g0:LO/D;

    invoke-interface/range {p1 .. p1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v6

    if-nez v3, :cond_11

    goto :goto_b

    :cond_11
    iget v7, v3, LO/D;->e:I

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v8

    if-eq v7, v8, :cond_12

    goto :goto_b

    :cond_12
    iget-object v7, v3, LO/D;->b:[Ljava/lang/Object;

    iget-object v8, v3, LO/D;->c:[I

    iget-object v3, v3, LO/D;->a:[J

    array-length v9, v3

    add-int/lit8 v9, v9, -0x2

    if-ltz v9, :cond_18

    move v10, v5

    :goto_9
    aget-wide v11, v3, v10

    not-long v13, v11

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v13, v13, v15

    if-eqz v13, :cond_17

    sub-int v13, v10, v9

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    move v15, v5

    :goto_a
    if-ge v15, v13, :cond_16

    const-wide/16 v16, 0xff

    and-long v16, v11, v16

    const-wide/16 v18, 0x80

    cmp-long v16, v16, v18

    if-gez v16, :cond_15

    shl-int/lit8 v16, v10, 0x3

    add-int v16, v16, v15

    aget-object v17, v7, v16

    aget v5, v8, v16

    move-object/from16 v2, v17

    check-cast v2, Le1/l;

    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_13

    goto :goto_b

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v2, v5, :cond_15

    :goto_b
    iget-object v2, v4, Lg1/I;->n0:Lg1/M;

    iget-object v2, v2, Lg1/M;->p:Lg1/a0;

    iget-object v2, v2, Lg1/a0;->g0:Lg1/J;

    invoke-virtual {v2}, Lg1/J;->f()V

    iget-object v2, v0, Lg1/j0;->g0:LO/D;

    if-nez v2, :cond_14

    sget-object v2, LO/P;->a:LO/D;

    new-instance v2, LO/D;

    invoke-direct {v2}, LO/D;-><init>()V

    iput-object v2, v0, Lg1/j0;->g0:LO/D;

    :cond_14
    invoke-virtual {v2}, LO/D;->a()V

    invoke-interface/range {p1 .. p1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v2, v3, v4}, LO/D;->h(ILjava/lang/Object;)V

    goto :goto_c

    :cond_15
    shr-long/2addr v11, v14

    const/4 v2, 0x1

    add-int/2addr v15, v2

    const/4 v5, 0x0

    goto :goto_a

    :cond_16
    if-ne v13, v14, :cond_18

    :cond_17
    if-eq v10, v9, :cond_18

    add-int/2addr v10, v2

    const/4 v5, 0x0

    goto/16 :goto_9

    :cond_18
    return-void
.end method

.method public final N1(JZ)J
    .locals 5

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    check-cast v0, Lh1/v0;

    invoke-virtual {v0, p1, p2, v1}, Lh1/v0;->c(JZ)J

    move-result-wide p1

    :cond_0
    if-nez p3, :cond_1

    iget-boolean p3, p0, Lg1/Q;->Q:Z

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lg1/j0;->h0:J

    const/16 p3, 0x20

    shr-long v2, p1, p3

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    shr-long v3, v0, p3

    long-to-int v3, v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    const-wide v3, 0xffffffffL

    and-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    and-long/2addr v0, v3

    long-to-int p2, v0

    int-to-float p2, p2

    add-float/2addr p1, p2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v0, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long/2addr v0, p3

    and-long/2addr p1, v3

    or-long/2addr p1, v0

    :goto_0
    return-wide p1
.end method

.method public final O(J)J
    .locals 1

    invoke-virtual {p0, p1, p2}, Lg1/j0;->j0(J)J

    move-result-wide p1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->A()V

    iget-object v0, v0, Lh1/v;->D0:[F

    invoke-static {p1, p2, v0}, LO0/G;->b(J[F)J

    move-result-wide p1

    return-wide p1
.end method

.method public final O1()LN0/c;
    .locals 8

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    sget-object v1, LN0/c;->e:LN0/c;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v0

    iget-object v2, p0, Lg1/j0;->j0:LN0/a;

    if-nez v2, :cond_1

    new-instance v2, LN0/a;

    invoke-direct {v2}, LN0/a;-><init>()V

    iput-object v2, p0, Lg1/j0;->j0:LN0/a;

    :cond_1
    invoke-virtual {p0}, Lg1/j0;->s1()J

    move-result-wide v3

    invoke-virtual {p0, v3, v4}, Lg1/j0;->k1(J)J

    move-result-wide v3

    const/16 v5, 0x20

    shr-long v5, v3, v5

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    neg-float v6, v6

    iput v6, v2, LN0/a;->b:F

    const-wide v6, 0xffffffffL

    and-long/2addr v3, v6

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    neg-float v4, v4

    iput v4, v2, LN0/a;->c:F

    invoke-virtual {p0}, Le1/X;->F0()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    add-float/2addr v5, v4

    iput v5, v2, LN0/a;->d:F

    invoke-virtual {p0}, Le1/X;->C0()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    add-float/2addr v3, v4

    iput v3, v2, LN0/a;->e:F

    move-object v3, p0

    :goto_0
    if-eq v3, v0, :cond_3

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v3, v2, v4, v5}, Lg1/j0;->J1(LN0/a;ZZ)V

    invoke-virtual {v2}, LN0/a;->f()Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v1

    :cond_2
    iget-object v3, v3, Lg1/j0;->Y:Lg1/j0;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    new-instance v0, LN0/c;

    iget v1, v2, LN0/a;->b:F

    iget v3, v2, LN0/a;->c:F

    iget v4, v2, LN0/a;->d:F

    iget v2, v2, LN0/a;->e:F

    invoke-direct {v0, v1, v3, v4, v2}, LN0/c;-><init>(FFFF)V

    return-object v0
.end method

.method public final P1(Lg1/j0;[F)V
    .locals 5

    invoke-static {p1, p0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lg1/j0;->Y:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, p2}, Lg1/j0;->P1(Lg1/j0;[F)V

    iget-wide v0, p0, Lg1/j0;->h0:J

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, LD1/j;->b(JJ)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lg1/j0;->u0:[F

    invoke-static {p1}, LO0/G;->d([F)V

    iget-wide v0, p0, Lg1/j0;->h0:J

    const/16 v2, 0x20

    shr-long v2, v0, v2

    long-to-int v2, v2

    int-to-float v2, v2

    neg-float v2, v2

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    long-to-int v0, v0

    int-to-float v0, v0

    neg-float v0, v0

    const/4 v1, 0x0

    invoke-static {v2, v0, v1, p1}, LO0/G;->f(FFF[F)V

    invoke-static {p2, p1}, LO0/G;->e([F[F)V

    :cond_0
    iget-object p1, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz p1, :cond_1

    check-cast p1, Lh1/v0;

    invoke-virtual {p1}, Lh1/v0;->a()[F

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p2, p1}, LO0/G;->e([F[F)V

    :cond_1
    return-void
.end method

.method public final Q(J)J
    .locals 2

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0, p1, p2}, Lh1/v;->E(J)J

    move-result-wide p1

    invoke-static {p0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, p2, v1}, Lg1/j0;->B(Le1/v;JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final Q1(Lg1/j0;[F)V
    .locals 7

    move-object v0, p0

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v1, :cond_0

    check-cast v1, Lh1/v0;

    invoke-virtual {v1}, Lh1/v0;->b()[F

    move-result-object v1

    invoke-static {p2, v1}, LO0/G;->e([F[F)V

    :cond_0
    iget-wide v1, v0, Lg1/j0;->h0:J

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, LD1/j;->b(JJ)Z

    move-result v3

    if-nez v3, :cond_1

    sget-object v3, Lg1/j0;->u0:[F

    invoke-static {v3}, LO0/G;->d([F)V

    const/16 v4, 0x20

    shr-long v4, v1, v4

    long-to-int v4, v4

    int-to-float v4, v4

    const-wide v5, 0xffffffffL

    and-long/2addr v1, v5

    long-to-int v1, v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-static {v4, v1, v2, v3}, LO0/G;->f(FFF[F)V

    invoke-static {p2, v3}, LO0/G;->e([F[F)V

    :cond_1
    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final R1(LK4/c;Z)V
    .locals 8

    if-eqz p1, :cond_1

    iget-object v0, p0, Lg1/j0;->r0:LR0/c;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "layerBlock can\'t be provided when explicitLayer is provided"

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_1
    :goto_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object v2, p0, Lg1/j0;->W:Lg1/I;

    if-nez p2, :cond_3

    iget-object p2, p0, Lg1/j0;->b0:LK4/c;

    if-ne p2, p1, :cond_3

    iget-object p2, p0, Lg1/j0;->c0:LD1/c;

    iget-object v3, v2, Lg1/I;->f0:LD1/c;

    invoke-static {p2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lg1/j0;->d0:LD1/m;

    iget-object v3, v2, Lg1/I;->g0:LD1/m;

    if-eq p2, v3, :cond_2

    goto :goto_1

    :cond_2
    move p2, v0

    goto :goto_2

    :cond_3
    :goto_1
    move p2, v1

    :goto_2
    iget-object v3, v2, Lg1/I;->f0:LD1/c;

    iput-object v3, p0, Lg1/j0;->c0:LD1/c;

    iget-object v3, v2, Lg1/I;->g0:LD1/m;

    iput-object v3, p0, Lg1/j0;->d0:LD1/m;

    invoke-virtual {v2}, Lg1/I;->H()Z

    move-result v3

    iget-object v4, p0, Lg1/j0;->o0:Lg1/g0;

    const/4 v5, 0x0

    if-eqz v3, :cond_6

    if-eqz p1, :cond_6

    iput-object p1, p0, Lg1/j0;->b0:LK4/c;

    iget-object p1, p0, Lg1/j0;->q0:Lg1/r0;

    if-nez p1, :cond_5

    invoke-static {v2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p1

    iget-object p2, p0, Lg1/j0;->n0:LH1/r;

    if-nez p2, :cond_4

    new-instance p2, Lg1/g0;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lg1/g0;-><init>(Lg1/j0;I)V

    new-instance v0, LH1/r;

    const/4 v3, 0x3

    invoke-direct {v0, p0, v3, p2}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object v0, p0, Lg1/j0;->n0:LH1/r;

    move-object p2, v0

    :cond_4
    check-cast p1, Lh1/v;

    invoke-virtual {p1, p2, v4, v5}, Lh1/v;->g(LK4/e;Lg1/g0;LR0/c;)Lg1/r0;

    move-result-object p1

    iget-wide v5, p0, Le1/X;->K:J

    move-object p2, p1

    check-cast p2, Lh1/v0;

    invoke-virtual {p2, v5, v6}, Lh1/v0;->e(J)V

    iget-wide v5, p0, Lg1/j0;->h0:J

    invoke-virtual {p2, v5, v6}, Lh1/v0;->d(J)V

    iput-object p1, p0, Lg1/j0;->q0:Lg1/r0;

    invoke-virtual {p0, v1}, Lg1/j0;->S1(Z)Z

    iput-boolean v1, v2, Lg1/I;->q0:Z

    invoke-virtual {v4}, Lg1/g0;->invoke()Ljava/lang/Object;

    goto/16 :goto_3

    :cond_5
    if-eqz p2, :cond_d

    invoke-virtual {p0, v1}, Lg1/j0;->S1(Z)Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {v2}, Lg1/I;->N()V

    invoke-static {v2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object p1

    invoke-virtual {p1, v2}, Lp1/a;->f(Lg1/I;)V

    goto :goto_3

    :cond_6
    iput-object v5, p0, Lg1/j0;->b0:LK4/c;

    iget-object p1, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz p1, :cond_c

    check-cast p1, Lh1/v0;

    invoke-virtual {p1}, Lh1/v0;->b()[F

    move-result-object p2

    invoke-static {p2}, LO0/q;->y([F)Z

    move-result p2

    if-nez p2, :cond_7

    invoke-virtual {v2}, Lg1/I;->N()V

    :cond_7
    iput-object v5, p1, Lh1/v0;->L:LK4/e;

    iput-object v5, p1, Lh1/v0;->M:Lg1/g0;

    iput-boolean v1, p1, Lh1/v0;->O:Z

    iget-boolean p2, p1, Lh1/v0;->R:Z

    iget-object v3, p1, Lh1/v0;->K:Lh1/v;

    if-eqz p2, :cond_8

    iput-boolean v0, p1, Lh1/v0;->R:Z

    invoke-virtual {v3, p1, v0}, Lh1/v;->u(Lg1/r0;Z)V

    :cond_8
    iget-object p2, p1, Lh1/v0;->J:LO0/z;

    if-eqz p2, :cond_b

    iget-object v6, p1, Lh1/v0;->I:LR0/c;

    invoke-interface {p2, v6}, LO0/z;->a(LR0/c;)V

    :cond_9
    iget-object p2, v3, Lh1/v;->c1:Lo0/p;

    iget-object v6, p2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v6, Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v6}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v6

    iget-object v7, p2, Lo0/p;->J:Ljava/lang/Object;

    check-cast v7, Lx0/b;

    if-eqz v6, :cond_a

    invoke-virtual {v7, v6}, Lx0/b;->k(Ljava/lang/Object;)Z

    :cond_a
    if-nez v6, :cond_9

    new-instance v6, Ljava/lang/ref/WeakReference;

    iget-object p2, p2, Lo0/p;->K:Ljava/lang/Object;

    check-cast p2, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v6, p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;Ljava/lang/ref/ReferenceQueue;)V

    invoke-virtual {v7, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object p2, v3, Lh1/v;->i0:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_b
    iput-boolean v1, v2, Lg1/I;->q0:Z

    invoke-virtual {v4}, Lg1/g0;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object p1

    iget-boolean p1, p1, LH0/p;->V:Z

    if-eqz p1, :cond_c

    invoke-virtual {v2}, Lg1/I;->I()Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, v2, Lg1/I;->U:Lh1/v;

    if-eqz p1, :cond_c

    invoke-virtual {p1, v2}, Lh1/v;->w(Lg1/I;)V

    :cond_c
    iput-object v5, p0, Lg1/j0;->q0:Lg1/r0;

    iput-boolean v0, p0, Lg1/j0;->p0:Z

    :cond_d
    :goto_3
    return-void
.end method

.method public final S1(Z)Z
    .locals 28

    move-object/from16 v0, p0

    iget-object v1, v0, Lg1/j0;->r0:LR0/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    iget-object v1, v0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v1, :cond_33

    iget-object v3, v0, Lg1/j0;->b0:LK4/c;

    if-eqz v3, :cond_32

    sget-object v4, Lg1/j0;->s0:LO0/M;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, LO0/M;->s(F)V

    invoke-virtual {v4, v5}, LO0/M;->h(F)V

    invoke-virtual {v4, v5}, LO0/M;->f(F)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, LO0/M;->d(F)V

    invoke-virtual {v4, v5}, LO0/M;->n(F)V

    invoke-virtual {v4, v5}, LO0/M;->i(F)V

    sget-wide v6, LO0/C;->a:J

    invoke-virtual {v4, v6, v7}, LO0/M;->o(J)V

    invoke-virtual {v4, v6, v7}, LO0/M;->e(J)V

    invoke-virtual {v4, v5}, LO0/M;->t(F)V

    invoke-virtual {v4, v5}, LO0/M;->b(F)V

    invoke-virtual {v4, v5}, LO0/M;->l(F)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v4, v6}, LO0/M;->p(F)V

    sget-wide v6, LO0/T;->b:J

    invoke-virtual {v4, v6, v7}, LO0/M;->D(J)V

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-virtual {v4, v8}, LO0/M;->R0(LO0/P;)V

    invoke-virtual {v4, v2}, LO0/M;->w(Z)V

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, LO0/M;->v(LG0/a;)V

    invoke-virtual {v4, v8}, LO0/M;->k(LO0/n;)V

    const/4 v9, 0x3

    invoke-virtual {v4, v9}, LO0/M;->u(I)V

    invoke-virtual {v4, v2}, LO0/M;->h0(I)V

    const-wide v9, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v9, v4, LO0/M;->Z:J

    iput-object v8, v4, LO0/M;->f0:LO0/q;

    iput v2, v4, LO0/M;->I:I

    iget-object v11, v0, Lg1/j0;->W:Lg1/I;

    iget-object v12, v11, Lg1/I;->f0:LD1/c;

    iput-object v12, v4, LO0/M;->a0:LD1/c;

    iget-object v12, v11, Lg1/I;->g0:LD1/m;

    iput-object v12, v4, LO0/M;->b0:LD1/m;

    iget-wide v12, v0, Le1/X;->K:J

    invoke-static {v12, v13}, LO3/C;->a(J)J

    move-result-wide v12

    iput-wide v12, v4, LO0/M;->Z:J

    invoke-static {v11}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v12

    check-cast v12, Lh1/v;

    invoke-virtual {v12}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v12

    sget-object v13, Lg1/e;->M:Lg1/e;

    new-instance v14, LH1/G;

    const/16 v15, 0xb

    invoke-direct {v14, v15, v3}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v12, v0, v13, v14}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    iget-object v3, v0, Lg1/j0;->k0:Lg1/x;

    if-nez v3, :cond_1

    new-instance v3, Lg1/x;

    invoke-direct {v3}, Lg1/x;-><init>()V

    iput-object v3, v0, Lg1/j0;->k0:Lg1/x;

    :cond_1
    sget-object v12, Lg1/j0;->t0:Lg1/x;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v13, v3, Lg1/x;->a:F

    iput v13, v12, Lg1/x;->a:F

    iget v13, v3, Lg1/x;->b:F

    iput v13, v12, Lg1/x;->b:F

    iget v13, v3, Lg1/x;->c:F

    iput v13, v12, Lg1/x;->c:F

    iget v13, v3, Lg1/x;->d:F

    iput v13, v12, Lg1/x;->d:F

    iget v13, v3, Lg1/x;->e:F

    iput v13, v12, Lg1/x;->e:F

    iget v13, v3, Lg1/x;->f:F

    iput v13, v12, Lg1/x;->f:F

    iget v13, v3, Lg1/x;->g:F

    iput v13, v12, Lg1/x;->g:F

    iget v13, v3, Lg1/x;->h:F

    iput v13, v12, Lg1/x;->h:F

    iget-wide v13, v3, Lg1/x;->i:J

    iput-wide v13, v12, Lg1/x;->i:J

    iget v13, v4, LO0/M;->J:F

    iput v13, v3, Lg1/x;->a:F

    iget v13, v4, LO0/M;->K:F

    iput v13, v3, Lg1/x;->b:F

    iget v13, v4, LO0/M;->M:F

    iput v13, v3, Lg1/x;->c:F

    iget v13, v4, LO0/M;->N:F

    iput v13, v3, Lg1/x;->d:F

    iget v13, v4, LO0/M;->R:F

    iput v13, v3, Lg1/x;->e:F

    iget v13, v4, LO0/M;->S:F

    iput v13, v3, Lg1/x;->f:F

    iget v13, v4, LO0/M;->T:F

    iput v13, v3, Lg1/x;->g:F

    iget v13, v4, LO0/M;->U:F

    iput v13, v3, Lg1/x;->h:F

    iget-wide v13, v4, LO0/M;->V:J

    iput-wide v13, v3, Lg1/x;->i:J

    check-cast v1, Lh1/v0;

    iget v15, v4, LO0/M;->I:I

    iget v8, v1, Lh1/v0;->V:I

    or-int/2addr v8, v15

    iget-object v15, v4, LO0/M;->b0:LD1/m;

    iput-object v15, v1, Lh1/v0;->T:LD1/m;

    iget-object v15, v4, LO0/M;->a0:LD1/c;

    iput-object v15, v1, Lh1/v0;->S:LD1/c;

    and-int/lit16 v15, v8, 0x1000

    if-eqz v15, :cond_2

    iput-wide v13, v1, Lh1/v0;->W:J

    :cond_2
    and-int/lit8 v13, v8, 0x1

    if-eqz v13, :cond_4

    iget-object v13, v1, Lh1/v0;->I:LR0/c;

    iget v14, v4, LO0/M;->J:F

    iget-object v13, v13, LR0/c;->a:LR0/e;

    invoke-interface {v13}, LR0/e;->g()F

    move-result v17

    cmpg-float v17, v17, v14

    if-nez v17, :cond_3

    goto :goto_0

    :cond_3
    invoke-interface {v13, v14}, LR0/e;->s(F)V

    :cond_4
    :goto_0
    and-int/lit8 v13, v8, 0x2

    if-eqz v13, :cond_6

    iget-object v13, v1, Lh1/v0;->I:LR0/c;

    iget v14, v4, LO0/M;->K:F

    iget-object v13, v13, LR0/c;->a:LR0/e;

    invoke-interface {v13}, LR0/e;->r()F

    move-result v17

    cmpg-float v17, v17, v14

    if-nez v17, :cond_5

    goto :goto_1

    :cond_5
    invoke-interface {v13, v14}, LR0/e;->h(F)V

    :cond_6
    :goto_1
    and-int/lit8 v13, v8, 0x4

    if-eqz v13, :cond_7

    iget-object v13, v1, Lh1/v0;->I:LR0/c;

    iget v14, v4, LO0/M;->L:F

    invoke-virtual {v13, v14}, LR0/c;->g(F)V

    :cond_7
    and-int/lit8 v13, v8, 0x8

    if-eqz v13, :cond_9

    iget-object v13, v1, Lh1/v0;->I:LR0/c;

    iget v14, v4, LO0/M;->M:F

    iget-object v13, v13, LR0/c;->a:LR0/e;

    invoke-interface {v13}, LR0/e;->N()F

    move-result v17

    cmpg-float v17, v17, v14

    if-nez v17, :cond_8

    goto :goto_2

    :cond_8
    invoke-interface {v13, v14}, LR0/e;->d(F)V

    :cond_9
    :goto_2
    and-int/lit8 v13, v8, 0x10

    if-eqz v13, :cond_b

    iget-object v13, v1, Lh1/v0;->I:LR0/c;

    iget v14, v4, LO0/M;->N:F

    iget-object v13, v13, LR0/c;->a:LR0/e;

    invoke-interface {v13}, LR0/e;->y()F

    move-result v17

    cmpg-float v17, v17, v14

    if-nez v17, :cond_a

    goto :goto_3

    :cond_a
    invoke-interface {v13, v14}, LR0/e;->n(F)V

    :cond_b
    :goto_3
    and-int/lit8 v13, v8, 0x20

    const/4 v14, 0x1

    if-eqz v13, :cond_d

    iget-object v13, v1, Lh1/v0;->I:LR0/c;

    iget v2, v4, LO0/M;->O:F

    iget-object v9, v13, LR0/c;->a:LR0/e;

    invoke-interface {v9}, LR0/e;->E()F

    move-result v10

    cmpg-float v10, v10, v2

    if-nez v10, :cond_c

    goto :goto_4

    :cond_c
    invoke-interface {v9, v2}, LR0/e;->i(F)V

    iput-boolean v14, v13, LR0/c;->g:Z

    invoke-virtual {v13}, LR0/c;->a()V

    :goto_4
    iget v2, v4, LO0/M;->O:F

    cmpl-float v2, v2, v5

    if-lez v2, :cond_d

    iget-boolean v2, v1, Lh1/v0;->b0:Z

    if-nez v2, :cond_d

    iget-object v2, v1, Lh1/v0;->M:Lg1/g0;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lg1/g0;->invoke()Ljava/lang/Object;

    :cond_d
    and-int/lit8 v2, v8, 0x40

    if-eqz v2, :cond_e

    iget-object v2, v1, Lh1/v0;->I:LR0/c;

    iget-wide v9, v4, LO0/M;->P:J

    iget-object v2, v2, LR0/c;->a:LR0/e;

    move-wide/from16 v20, v6

    invoke-interface {v2}, LR0/e;->K()J

    move-result-wide v5

    invoke-static {v9, v10, v5, v6}, LO0/u;->c(JJ)Z

    move-result v5

    if-nez v5, :cond_f

    invoke-interface {v2, v9, v10}, LR0/e;->o(J)V

    goto :goto_5

    :cond_e
    move-wide/from16 v20, v6

    :cond_f
    :goto_5
    and-int/lit16 v2, v8, 0x80

    if-eqz v2, :cond_10

    iget-object v2, v1, Lh1/v0;->I:LR0/c;

    iget-wide v5, v4, LO0/M;->Q:J

    iget-object v2, v2, LR0/c;->a:LR0/e;

    invoke-interface {v2}, LR0/e;->D()J

    move-result-wide v9

    invoke-static {v5, v6, v9, v10}, LO0/u;->c(JJ)Z

    move-result v7

    if-nez v7, :cond_10

    invoke-interface {v2, v5, v6}, LR0/e;->e(J)V

    :cond_10
    and-int/lit16 v2, v8, 0x400

    if-eqz v2, :cond_12

    iget-object v2, v1, Lh1/v0;->I:LR0/c;

    iget v5, v4, LO0/M;->T:F

    iget-object v2, v2, LR0/c;->a:LR0/e;

    invoke-interface {v2}, LR0/e;->I()F

    move-result v6

    cmpg-float v6, v6, v5

    if-nez v6, :cond_11

    goto :goto_6

    :cond_11
    invoke-interface {v2, v5}, LR0/e;->l(F)V

    :cond_12
    :goto_6
    and-int/lit16 v2, v8, 0x100

    if-eqz v2, :cond_14

    iget-object v2, v1, Lh1/v0;->I:LR0/c;

    iget v5, v4, LO0/M;->R:F

    iget-object v2, v2, LR0/c;->a:LR0/e;

    invoke-interface {v2}, LR0/e;->P()F

    move-result v6

    cmpg-float v6, v6, v5

    if-nez v6, :cond_13

    goto :goto_7

    :cond_13
    invoke-interface {v2, v5}, LR0/e;->t(F)V

    :cond_14
    :goto_7
    and-int/lit16 v2, v8, 0x200

    if-eqz v2, :cond_16

    iget-object v2, v1, Lh1/v0;->I:LR0/c;

    iget v5, v4, LO0/M;->S:F

    iget-object v2, v2, LR0/c;->a:LR0/e;

    invoke-interface {v2}, LR0/e;->B()F

    move-result v6

    cmpg-float v6, v6, v5

    if-nez v6, :cond_15

    goto :goto_8

    :cond_15
    invoke-interface {v2, v5}, LR0/e;->b(F)V

    :cond_16
    :goto_8
    and-int/lit16 v2, v8, 0x800

    if-eqz v2, :cond_18

    iget-object v2, v1, Lh1/v0;->I:LR0/c;

    iget v5, v4, LO0/M;->U:F

    iget-object v2, v2, LR0/c;->a:LR0/e;

    invoke-interface {v2}, LR0/e;->H()F

    move-result v6

    cmpg-float v6, v6, v5

    if-nez v6, :cond_17

    goto :goto_9

    :cond_17
    invoke-interface {v2, v5}, LR0/e;->p(F)V

    :cond_18
    :goto_9
    const/16 v2, 0x20

    const-wide v5, 0xffffffffL

    if-eqz v15, :cond_1a

    iget-wide v9, v1, Lh1/v0;->W:J

    move-wide/from16 v13, v20

    invoke-static {v9, v10, v13, v14}, LO0/T;->a(JJ)Z

    move-result v9

    if-eqz v9, :cond_19

    iget-object v9, v1, Lh1/v0;->I:LR0/c;

    iget-wide v13, v9, LR0/c;->v:J

    move v10, v8

    const-wide v7, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-static {v13, v14, v7, v8}, LN0/b;->c(JJ)Z

    move-result v13

    if-nez v13, :cond_1b

    iput-wide v7, v9, LR0/c;->v:J

    iget-object v9, v9, LR0/c;->a:LR0/e;

    invoke-interface {v9, v7, v8}, LR0/e;->J(J)V

    goto :goto_a

    :cond_19
    move v10, v8

    iget-object v7, v1, Lh1/v0;->I:LR0/c;

    iget-wide v8, v1, Lh1/v0;->W:J

    invoke-static {v8, v9}, LO0/T;->b(J)F

    move-result v8

    iget-wide v13, v1, Lh1/v0;->N:J

    shr-long/2addr v13, v2

    long-to-int v9, v13

    int-to-float v9, v9

    mul-float/2addr v8, v9

    iget-wide v13, v1, Lh1/v0;->W:J

    invoke-static {v13, v14}, LO0/T;->c(J)F

    move-result v9

    iget-wide v13, v1, Lh1/v0;->N:J

    and-long/2addr v13, v5

    long-to-int v13, v13

    int-to-float v13, v13

    mul-float/2addr v9, v13

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v13, v8

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    shl-long/2addr v13, v2

    and-long/2addr v8, v5

    or-long/2addr v8, v13

    iget-wide v13, v7, LR0/c;->v:J

    invoke-static {v13, v14, v8, v9}, LN0/b;->c(JJ)Z

    move-result v13

    if-nez v13, :cond_1b

    iput-wide v8, v7, LR0/c;->v:J

    iget-object v7, v7, LR0/c;->a:LR0/e;

    invoke-interface {v7, v8, v9}, LR0/e;->J(J)V

    goto :goto_a

    :cond_1a
    move v10, v8

    :cond_1b
    :goto_a
    and-int/lit16 v7, v10, 0x4000

    if-eqz v7, :cond_1c

    iget-object v8, v1, Lh1/v0;->I:LR0/c;

    iget-boolean v7, v4, LO0/M;->X:Z

    iget-boolean v9, v8, LR0/c;->w:Z

    if-eq v9, v7, :cond_1c

    iput-boolean v7, v8, LR0/c;->w:Z

    const/4 v7, 0x1

    iput-boolean v7, v8, LR0/c;->g:Z

    invoke-virtual {v8}, LR0/c;->a()V

    :cond_1c
    const/high16 v8, 0x20000

    and-int/2addr v8, v10

    if-eqz v8, :cond_1d

    iget-object v8, v1, Lh1/v0;->I:LR0/c;

    iget-object v9, v4, LO0/M;->c0:LG0/a;

    iget-object v8, v8, LR0/c;->a:LR0/e;

    invoke-interface {v8}, LR0/e;->z()LG0/a;

    move-result-object v13

    invoke-static {v13, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1d

    invoke-interface {v8, v9}, LR0/e;->v(LG0/a;)V

    :cond_1d
    const/high16 v8, 0x40000

    and-int/2addr v8, v10

    if-eqz v8, :cond_1e

    iget-object v8, v1, Lh1/v0;->I:LR0/c;

    iget-object v9, v4, LO0/M;->d0:LO0/n;

    iget-object v8, v8, LR0/c;->a:LR0/e;

    invoke-interface {v8}, LR0/e;->m()LO0/n;

    move-result-object v13

    invoke-static {v13, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1e

    invoke-interface {v8, v9}, LR0/e;->k(LO0/n;)V

    :cond_1e
    const/high16 v8, 0x80000

    and-int/2addr v8, v10

    if-eqz v8, :cond_1f

    iget-object v8, v1, Lh1/v0;->I:LR0/c;

    iget v9, v4, LO0/M;->e0:I

    iget-object v8, v8, LR0/c;->a:LR0/e;

    invoke-interface {v8}, LR0/e;->j()I

    move-result v13

    invoke-static {v13, v9}, LO0/q;->p(II)Z

    move-result v13

    if-nez v13, :cond_1f

    invoke-interface {v8, v9}, LR0/e;->u(I)V

    :cond_1f
    const v8, 0x8000

    and-int/2addr v8, v10

    if-eqz v8, :cond_23

    iget-object v8, v1, Lh1/v0;->I:LR0/c;

    iget v9, v4, LO0/M;->Y:I

    const/4 v13, 0x0

    invoke-static {v9, v13}, LO0/q;->q(II)Z

    move-result v14

    if-eqz v14, :cond_20

    const/4 v13, 0x0

    goto :goto_b

    :cond_20
    const/4 v7, 0x1

    invoke-static {v9, v7}, LO0/q;->q(II)Z

    move-result v13

    if-eqz v13, :cond_21

    const/4 v13, 0x1

    goto :goto_b

    :cond_21
    const/4 v13, 0x2

    invoke-static {v9, v13}, LO0/q;->q(II)Z

    move-result v9

    if-eqz v9, :cond_22

    :goto_b
    iget-object v8, v8, LR0/c;->a:LR0/e;

    invoke-interface {v8}, LR0/e;->O()I

    move-result v9

    invoke-static {v9, v13}, LO3/C3;->a(II)Z

    move-result v9

    if-nez v9, :cond_23

    invoke-interface {v8, v13}, LR0/e;->q(I)V

    goto :goto_c

    :cond_22
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Not supported composition strategy"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_23
    :goto_c
    and-int/lit16 v8, v10, 0x1f1b

    if-eqz v8, :cond_24

    const/4 v7, 0x1

    iput-boolean v7, v1, Lh1/v0;->Y:Z

    iput-boolean v7, v1, Lh1/v0;->Z:Z

    :cond_24
    iget-object v8, v1, Lh1/v0;->X:LO0/q;

    iget-object v9, v4, LO0/M;->f0:LO0/q;

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2b

    iget-object v8, v4, LO0/M;->f0:LO0/q;

    iput-object v8, v1, Lh1/v0;->X:LO0/q;

    if-nez v8, :cond_25

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    const/4 v7, 0x1

    goto/16 :goto_f

    :cond_25
    iget-object v9, v1, Lh1/v0;->I:LR0/c;

    instance-of v13, v8, LO0/I;

    if-eqz v13, :cond_26

    move-object v13, v8

    check-cast v13, LO0/I;

    iget-object v13, v13, LO0/I;->e:LN0/c;

    iget v14, v13, LN0/c;->a:F

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v5, v7

    iget v7, v13, LN0/c;->b:F

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v15

    move-object/from16 v26, v11

    move-object/from16 v27, v12

    int-to-long v11, v15

    shl-long/2addr v5, v2

    const-wide v15, 0xffffffffL

    and-long/2addr v11, v15

    or-long/2addr v5, v11

    iget v11, v13, LN0/c;->c:F

    sub-float/2addr v11, v14

    iget v12, v13, LN0/c;->d:F

    sub-float/2addr v12, v7

    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v13, v7

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v11, v7

    shl-long/2addr v13, v2

    const-wide v15, 0xffffffffL

    and-long/2addr v11, v15

    or-long v23, v13, v11

    const/16 v25, 0x0

    move-object/from16 v20, v9

    move-wide/from16 v21, v5

    invoke-virtual/range {v20 .. v25}, LR0/c;->h(JJF)V

    :goto_d
    const/4 v7, 0x1

    goto/16 :goto_e

    :cond_26
    move-object/from16 v26, v11

    move-object/from16 v27, v12

    instance-of v5, v8, LO0/H;

    const-wide/16 v11, 0x0

    if-eqz v5, :cond_27

    move-object v2, v8

    check-cast v2, LO0/H;

    const/4 v5, 0x0

    iput-object v5, v9, LR0/c;->k:LO0/q;

    const-wide v5, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v5, v9, LR0/c;->i:J

    iput-wide v11, v9, LR0/c;->h:J

    const/4 v5, 0x0

    iput v5, v9, LR0/c;->j:F

    const/4 v5, 0x1

    iput-boolean v5, v9, LR0/c;->g:Z

    const/4 v5, 0x0

    iput-boolean v5, v9, LR0/c;->n:Z

    iget-object v2, v2, LO0/H;->e:LO0/j;

    iput-object v2, v9, LR0/c;->l:LO0/j;

    invoke-virtual {v9}, LR0/c;->a()V

    goto :goto_d

    :cond_27
    instance-of v5, v8, LO0/J;

    if-eqz v5, :cond_2a

    move-object v5, v8

    check-cast v5, LO0/J;

    iget-object v6, v5, LO0/J;->f:LO0/j;

    if-eqz v6, :cond_28

    const/4 v14, 0x0

    iput-object v14, v9, LR0/c;->k:LO0/q;

    const-wide v14, 0x7fc000007fc00000L    # 2.247117487993712E307

    iput-wide v14, v9, LR0/c;->i:J

    iput-wide v11, v9, LR0/c;->h:J

    const/4 v2, 0x0

    iput v2, v9, LR0/c;->j:F

    const/4 v7, 0x1

    iput-boolean v7, v9, LR0/c;->g:Z

    const/4 v2, 0x0

    iput-boolean v2, v9, LR0/c;->n:Z

    iput-object v6, v9, LR0/c;->l:LO0/j;

    invoke-virtual {v9}, LR0/c;->a()V

    goto :goto_e

    :cond_28
    const/4 v7, 0x1

    iget-object v5, v5, LO0/J;->e:LN0/d;

    iget v6, v5, LN0/d;->a:F

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v11, v6

    iget v6, v5, LN0/d;->b:F

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v14, v6

    shl-long/2addr v11, v2

    const-wide v18, 0xffffffffL

    and-long v14, v14, v18

    or-long v21, v11, v14

    invoke-virtual {v5}, LN0/d;->b()F

    move-result v6

    invoke-virtual {v5}, LN0/d;->a()F

    move-result v11

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v14, v6

    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v11, v6

    shl-long/2addr v14, v2

    and-long v11, v11, v18

    or-long v23, v14, v11

    iget-wide v5, v5, LN0/d;->h:J

    shr-long/2addr v5, v2

    long-to-int v2, v5

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v25

    move-object/from16 v20, v9

    invoke-virtual/range {v20 .. v25}, LR0/c;->h(JJF)V

    :goto_e
    instance-of v2, v8, LO0/H;

    if-eqz v2, :cond_29

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    if-ge v2, v5, :cond_29

    iget-object v2, v1, Lh1/v0;->M:Lg1/g0;

    if-eqz v2, :cond_29

    invoke-virtual {v2}, Lg1/g0;->invoke()Ljava/lang/Object;

    :cond_29
    :goto_f
    move/from16 v20, v7

    goto :goto_10

    :cond_2a
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_2b
    move-object/from16 v26, v11

    move-object/from16 v27, v12

    const/4 v7, 0x1

    const/16 v20, 0x0

    :goto_10
    iget v2, v4, LO0/M;->I:I

    iput v2, v1, Lh1/v0;->V:I

    if-nez v10, :cond_2c

    if-eqz v20, :cond_2e

    :cond_2c
    iget-object v1, v1, Lh1/v0;->K:Lh1/v;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-interface {v2, v1, v1}, Landroid/view/ViewParent;->onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V

    :cond_2d
    iget-boolean v2, v1, Lh1/v;->N:Z

    if-eqz v2, :cond_2e

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lh1/v;->J(F)V

    :cond_2e
    iget-boolean v1, v0, Lg1/j0;->a0:Z

    iget-boolean v2, v4, LO0/M;->X:Z

    iput-boolean v2, v0, Lg1/j0;->a0:Z

    iget v2, v4, LO0/M;->L:F

    iput v2, v0, Lg1/j0;->e0:F

    move-object/from16 v2, v27

    iget v4, v2, Lg1/x;->a:F

    iget v5, v3, Lg1/x;->a:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->b:F

    iget v5, v3, Lg1/x;->b:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->c:F

    iget v5, v3, Lg1/x;->c:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->d:F

    iget v5, v3, Lg1/x;->d:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->e:F

    iget v5, v3, Lg1/x;->e:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->f:F

    iget v5, v3, Lg1/x;->f:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->g:F

    iget v5, v3, Lg1/x;->g:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget v4, v2, Lg1/x;->h:F

    iget v5, v3, Lg1/x;->h:F

    cmpg-float v4, v4, v5

    if-nez v4, :cond_2f

    iget-wide v4, v2, Lg1/x;->i:J

    iget-wide v2, v3, Lg1/x;->i:J

    invoke-static {v4, v5, v2, v3}, LO0/T;->a(JJ)Z

    move-result v2

    if-eqz v2, :cond_2f

    move v2, v7

    goto :goto_11

    :cond_2f
    const/4 v2, 0x0

    :goto_11
    xor-int/lit8 v3, v2, 0x1

    if-eqz p1, :cond_31

    if-eqz v2, :cond_30

    iget-boolean v2, v0, Lg1/j0;->a0:Z

    if-eq v1, v2, :cond_31

    :cond_30
    move-object/from16 v1, v26

    iget-object v2, v1, Lg1/I;->U:Lh1/v;

    if-eqz v2, :cond_31

    invoke-virtual {v2, v1}, Lh1/v;->w(Lg1/I;)V

    :cond_31
    return v3

    :cond_32
    const-string v1, "updateLayerParameters requires a non-null layerBlock"

    invoke-static {v1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v1

    throw v1

    :cond_33
    iget-object v1, v0, Lg1/j0;->b0:LK4/c;

    if-nez v1, :cond_34

    :goto_12
    const/4 v1, 0x0

    goto :goto_13

    :cond_34
    const-string v1, "null layer with a non-null layerBlock"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    goto :goto_12

    :goto_13
    return v1
.end method

.method public final T()Z
    .locals 1

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    return v0
.end method

.method public final T1(J)Z
    .locals 23

    move-object/from16 v0, p0

    const-wide v1, 0x7f8000007f800000L    # 1.404448428688076E306

    and-long v3, p1, v1

    xor-long/2addr v1, v3

    const-wide v3, 0x100000001L

    sub-long/2addr v1, v3

    const-wide v3, -0x7fffffff80000000L    # -1.0609978955E-314

    and-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_d

    iget-object v1, v0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v1, :cond_c

    iget-boolean v4, v0, Lg1/j0;->a0:Z

    if-eqz v4, :cond_c

    check-cast v1, Lh1/v0;

    const/16 v4, 0x20

    shr-long v5, p1, v4

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    const-wide v7, 0xffffffffL

    and-long v9, p1, v7

    long-to-int v5, v9

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    iget-object v1, v1, Lh1/v0;->I:LR0/c;

    iget-boolean v9, v1, LR0/c;->w:Z

    if-eqz v9, :cond_a

    invoke-virtual {v1}, LR0/c;->d()LO0/q;

    move-result-object v1

    instance-of v9, v1, LO0/I;

    if-eqz v9, :cond_1

    check-cast v1, LO0/I;

    iget-object v1, v1, LO0/I;->e:LN0/c;

    iget v4, v1, LN0/c;->a:F

    cmpg-float v4, v4, v6

    if-gtz v4, :cond_0

    iget v4, v1, LN0/c;->c:F

    cmpg-float v4, v6, v4

    if-gez v4, :cond_0

    iget v4, v1, LN0/c;->b:F

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_0

    iget v1, v1, LN0/c;->d:F

    cmpg-float v1, v5, v1

    if-gez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    :goto_0
    const/4 v1, 0x0

    goto/16 :goto_2

    :cond_1
    instance-of v9, v1, LO0/J;

    if-eqz v9, :cond_8

    check-cast v1, LO0/J;

    iget-object v1, v1, LO0/J;->e:LN0/d;

    iget v9, v1, LN0/d;->a:F

    cmpg-float v11, v6, v9

    if-ltz v11, :cond_0

    iget v11, v1, LN0/d;->c:F

    cmpl-float v12, v6, v11

    if-gez v12, :cond_0

    iget v12, v1, LN0/d;->b:F

    cmpg-float v13, v5, v12

    if-ltz v13, :cond_0

    iget v13, v1, LN0/d;->d:F

    cmpl-float v14, v5, v13

    if-ltz v14, :cond_2

    goto :goto_0

    :cond_2
    iget-wide v14, v1, LN0/d;->e:J

    shr-long v2, v14, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    move/from16 p2, v11

    iget-wide v10, v1, LN0/d;->f:J

    shr-long v7, v10, v4

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    add-float/2addr v8, v3

    invoke-virtual {v1}, LN0/d;->b()F

    move-result v3

    cmpg-float v3, v8, v3

    if-gtz v3, :cond_6

    move v8, v5

    move v3, v6

    iget-wide v5, v1, LN0/d;->h:J

    move/from16 v18, v7

    move/from16 v19, v8

    shr-long v7, v5, v4

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    move/from16 v20, v12

    move/from16 v21, v13

    iget-wide v12, v1, LN0/d;->g:J

    move/from16 v22, v3

    shr-long v3, v12, v4

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    add-float/2addr v4, v8

    invoke-virtual {v1}, LN0/d;->b()F

    move-result v8

    cmpg-float v4, v4, v8

    if-gtz v4, :cond_7

    const-wide v16, 0xffffffffL

    and-long v14, v14, v16

    long-to-int v4, v14

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    and-long v5, v5, v16

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    add-float/2addr v6, v8

    invoke-virtual {v1}, LN0/d;->a()F

    move-result v8

    cmpg-float v6, v6, v8

    if-gtz v6, :cond_7

    and-long v10, v10, v16

    long-to-int v6, v10

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    and-long v10, v12, v16

    long-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    add-float/2addr v11, v8

    invoke-virtual {v1}, LN0/d;->a()F

    move-result v8

    cmpg-float v8, v11, v8

    if-gtz v8, :cond_7

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    add-float v8, v2, v9

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    add-float v2, v2, v20

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    sub-float v4, p2, v4

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    add-float v11, v6, v20

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    sub-float v3, p2, v3

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    sub-float v10, v21, v6

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float v5, v21, v5

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    add-float/2addr v9, v6

    cmpg-float v6, v22, v8

    if-gez v6, :cond_3

    cmpg-float v6, v19, v2

    if-gez v6, :cond_3

    iget-wide v10, v1, LN0/d;->e:J

    move/from16 v6, v22

    move/from16 v7, v19

    move v9, v2

    invoke-static/range {v6 .. v11}, Lh1/J;->q(FFFFJ)Z

    move-result v1

    goto/16 :goto_2

    :cond_3
    cmpg-float v2, v22, v9

    if-gez v2, :cond_4

    cmpl-float v2, v19, v5

    if-lez v2, :cond_4

    iget-wide v10, v1, LN0/d;->h:J

    move/from16 v6, v22

    move/from16 v7, v19

    move v8, v9

    move v9, v5

    invoke-static/range {v6 .. v11}, Lh1/J;->q(FFFFJ)Z

    move-result v1

    goto/16 :goto_2

    :cond_4
    cmpl-float v2, v22, v4

    if-lez v2, :cond_5

    cmpg-float v2, v19, v11

    if-gez v2, :cond_5

    iget-wide v1, v1, LN0/d;->f:J

    move/from16 v6, v22

    move/from16 v7, v19

    move v8, v4

    move v9, v11

    move-wide v10, v1

    invoke-static/range {v6 .. v11}, Lh1/J;->q(FFFFJ)Z

    move-result v1

    goto :goto_2

    :cond_5
    cmpl-float v2, v22, v3

    if-lez v2, :cond_a

    cmpl-float v2, v19, v10

    if-lez v2, :cond_a

    iget-wide v1, v1, LN0/d;->g:J

    move/from16 v6, v22

    move/from16 v7, v19

    move v8, v3

    move v9, v10

    move-wide v10, v1

    invoke-static/range {v6 .. v11}, Lh1/J;->q(FFFFJ)Z

    move-result v1

    goto :goto_2

    :cond_6
    move/from16 v19, v5

    move/from16 v22, v6

    :cond_7
    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v2

    invoke-static {v2, v1}, LO0/j;->b(LO0/j;LN0/d;)V

    move/from16 v4, v19

    move/from16 v3, v22

    const/4 v1, 0x0

    invoke-static {v2, v3, v4, v1, v1}, Lh1/J;->p(LO0/j;FFLO0/j;LO0/j;)Z

    move-result v1

    goto :goto_2

    :cond_8
    move v4, v5

    move v3, v6

    instance-of v2, v1, LO0/H;

    if-eqz v2, :cond_9

    check-cast v1, LO0/H;

    iget-object v1, v1, LO0/H;->e:LO0/j;

    const/4 v2, 0x0

    invoke-static {v1, v3, v4, v2, v2}, Lh1/J;->p(LO0/j;FFLO0/j;LO0/j;)Z

    move-result v1

    goto :goto_2

    :cond_9
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_a
    :goto_1
    const/4 v1, 0x1

    :goto_2
    if-eqz v1, :cond_b

    goto :goto_3

    :cond_b
    const/4 v2, 0x0

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v2, 0x1

    :goto_4
    return v2

    :cond_d
    const/4 v1, 0x0

    return v1
.end method

.method public final U()Ljava/lang/Object;
    .locals 10

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v1, v0, Lg1/I;->m0:Lg1/f0;

    const/16 v2, 0x40

    invoke-virtual {v1, v2}, Lg1/f0;->d(I)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    move-object v1, v3

    :goto_0
    if-eqz v0, :cond_8

    iget v4, v0, LH0/p;->K:I

    and-int/2addr v4, v2

    if-eqz v4, :cond_7

    move-object v4, v0

    move-object v5, v3

    :goto_1
    if-eqz v4, :cond_7

    instance-of v6, v4, Lg1/v0;

    if-eqz v6, :cond_0

    check-cast v4, Lg1/v0;

    invoke-interface {v4, v1}, Lg1/v0;->G0(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_4

    :cond_0
    iget v6, v4, LH0/p;->K:I

    and-int/2addr v6, v2

    if-eqz v6, :cond_6

    instance-of v6, v4, Lg1/n;

    if-eqz v6, :cond_6

    move-object v6, v4

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x1

    if-eqz v6, :cond_5

    iget v9, v6, LH0/p;->K:I

    and-int/2addr v9, v2

    if-eqz v9, :cond_4

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_1

    move-object v4, v6

    goto :goto_3

    :cond_1
    if-nez v5, :cond_2

    new-instance v5, Lx0/b;

    const/16 v8, 0x10

    new-array v8, v8, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_2
    if-eqz v4, :cond_3

    invoke-virtual {v5, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_3
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_4
    :goto_3
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_5
    if-ne v7, v8, :cond_6

    goto :goto_1

    :cond_6
    :goto_4
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_1

    :cond_7
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_0

    :cond_8
    return-object v1

    :cond_9
    return-object v3
.end method

.method public final W0()Lg1/Q;
    .locals 1

    iget-object v0, p0, Lg1/j0;->X:Lg1/j0;

    return-object v0
.end method

.method public final X([F)V
    .locals 2

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v0

    invoke-static {p0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v1

    invoke-static {v1}, Lg1/j0;->M1(Le1/v;)Lg1/j0;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Lg1/j0;->Q1(Lg1/j0;[F)V

    check-cast v0, La1/f;

    check-cast v0, Lh1/v;

    invoke-virtual {v0, p1}, Lh1/v;->q([F)V

    return-void
.end method

.method public final Y0()Le1/v;
    .locals 0

    return-object p0
.end method

.method public final Z()Le1/v;
    .locals 1

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lg1/j0;->C1()V

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->d:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    return-object v0
.end method

.method public final Z0()Z
    .locals 1

    iget-object v0, p0, Lg1/j0;->f0:Le1/M;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final a1()Lg1/I;
    .locals 1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    return-object v0
.end method

.method public final b1()Le1/M;
    .locals 2

    iget-object v0, p0, Lg1/j0;->f0:Le1/M;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Asking for measurement result of unmeasured layout modifier"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c1()Lg1/Q;
    .locals 1

    iget-object v0, p0, Lg1/j0;->Y:Lg1/j0;

    return-object v0
.end method

.method public final d0(Le1/v;[F)V
    .locals 1

    invoke-static {p1}, Lg1/j0;->M1(Le1/v;)Lg1/j0;

    move-result-object p1

    invoke-virtual {p1}, Lg1/j0;->C1()V

    invoke-virtual {p0, p1}, Lg1/j0;->p1(Lg1/j0;)Lg1/j0;

    move-result-object v0

    invoke-static {p2}, LO0/G;->d([F)V

    invoke-virtual {p1, v0, p2}, Lg1/j0;->Q1(Lg1/j0;[F)V

    invoke-virtual {p0, v0, p2}, Lg1/j0;->P1(Lg1/j0;[F)V

    return-void
.end method

.method public final d1()J
    .locals 2

    iget-wide v0, p0, Lg1/j0;->h0:J

    return-wide v0
.end method

.method public final e0()J
    .locals 2

    iget-wide v0, p0, Le1/X;->K:J

    return-wide v0
.end method

.method public final g0(Le1/v;Z)LN0/c;
    .locals 7

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-interface {p1}, Le1/v;->T()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LayoutCoordinates "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is not attached!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    invoke-static {p1}, Lg1/j0;->M1(Le1/v;)Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->C1()V

    invoke-virtual {p0, v0}, Lg1/j0;->p1(Lg1/j0;)Lg1/j0;

    move-result-object v1

    iget-object v2, p0, Lg1/j0;->j0:LN0/a;

    if-nez v2, :cond_2

    new-instance v2, LN0/a;

    invoke-direct {v2}, LN0/a;-><init>()V

    iput-object v2, p0, Lg1/j0;->j0:LN0/a;

    :cond_2
    const/4 v3, 0x0

    iput v3, v2, LN0/a;->b:F

    iput v3, v2, LN0/a;->c:F

    invoke-interface {p1}, Le1/v;->e0()J

    move-result-wide v3

    const/16 v5, 0x20

    shr-long/2addr v3, v5

    long-to-int v3, v3

    int-to-float v3, v3

    iput v3, v2, LN0/a;->d:F

    invoke-interface {p1}, Le1/v;->e0()J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int p1, v3

    int-to-float p1, p1

    iput p1, v2, LN0/a;->e:F

    :goto_0
    if-eq v0, v1, :cond_4

    const/4 p1, 0x0

    invoke-virtual {v0, v2, p2, p1}, Lg1/j0;->J1(LN0/a;ZZ)V

    invoke-virtual {v2}, LN0/a;->f()Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, LN0/c;->e:LN0/c;

    return-object p1

    :cond_3
    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-virtual {p0, v1, v2, p2}, Lg1/j0;->i1(Lg1/j0;LN0/a;Z)V

    new-instance p1, LN0/c;

    iget p2, v2, LN0/a;->b:F

    iget v0, v2, LN0/a;->c:F

    iget v1, v2, LN0/a;->d:F

    iget v2, v2, LN0/a;->e:F

    invoke-direct {p1, p2, v0, v1, v2}, LN0/c;-><init>(FFFF)V

    return-object p1
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->g0:LD1/m;

    return-object v0
.end method

.method public final h1()V
    .locals 4

    iget-object v0, p0, Lg1/j0;->r0:LR0/c;

    if-eqz v0, :cond_0

    iget-wide v1, p0, Lg1/j0;->h0:J

    iget v3, p0, Lg1/j0;->i0:F

    invoke-virtual {p0, v1, v2, v3, v0}, Lg1/j0;->I0(JFLR0/c;)V

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lg1/j0;->h0:J

    iget v2, p0, Lg1/j0;->i0:F

    iget-object v3, p0, Lg1/j0;->b0:LK4/c;

    invoke-virtual {p0, v0, v1, v2, v3}, Le1/X;->H0(JFLK4/c;)V

    :goto_0
    return-void
.end method

.method public final i1(Lg1/j0;LN0/a;Z)V
    .locals 7

    if-ne p1, p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2, p3}, Lg1/j0;->i1(Lg1/j0;LN0/a;Z)V

    :cond_1
    iget-wide v0, p0, Lg1/j0;->h0:J

    const/16 p1, 0x20

    shr-long v2, v0, p1

    long-to-int v2, v2

    iget v3, p2, LN0/a;->b:F

    int-to-float v2, v2

    sub-float/2addr v3, v2

    iput v3, p2, LN0/a;->b:F

    iget v3, p2, LN0/a;->d:F

    sub-float/2addr v3, v2

    iput v3, p2, LN0/a;->d:F

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    iget v1, p2, LN0/a;->c:F

    int-to-float v0, v0

    sub-float/2addr v1, v0

    iput v1, p2, LN0/a;->c:F

    iget v1, p2, LN0/a;->e:F

    sub-float/2addr v1, v0

    iput v1, p2, LN0/a;->e:F

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_4

    check-cast v0, Lh1/v0;

    invoke-virtual {v0}, Lh1/v0;->a()[F

    move-result-object v1

    iget-boolean v0, v0, Lh1/v0;->a0:Z

    const/4 v4, 0x0

    if-nez v0, :cond_3

    if-nez v1, :cond_2

    iput v4, p2, LN0/a;->b:F

    iput v4, p2, LN0/a;->c:F

    iput v4, p2, LN0/a;->d:F

    iput v4, p2, LN0/a;->e:F

    goto :goto_0

    :cond_2
    invoke-static {v1, p2}, LO0/G;->c([FLN0/a;)V

    :cond_3
    :goto_0
    iget-boolean v0, p0, Lg1/j0;->a0:Z

    if-eqz v0, :cond_4

    if-eqz p3, :cond_4

    iget-wide v0, p0, Le1/X;->K:J

    shr-long v5, v0, p1

    long-to-int p1, v5

    int-to-float p1, p1

    and-long/2addr v0, v2

    long-to-int p3, v0

    int-to-float p3, p3

    invoke-virtual {p2, v4, v4, p1, p3}, LN0/a;->e(FFFF)V

    :cond_4
    return-void
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method

.method public final j0(J)J
    .locals 2

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lg1/j0;->C1()V

    move-object v0, p0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lg1/j0;->N1(JZ)J

    move-result-wide p1

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    goto :goto_0

    :cond_1
    return-wide p1
.end method

.method public final j1(Lg1/j0;JZ)J
    .locals 2

    if-ne p1, p0, :cond_0

    return-wide p2

    :cond_0
    iget-object v0, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v0, :cond_2

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, p1, p2, p3, p4}, Lg1/j0;->j1(Lg1/j0;JZ)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2, p4}, Lg1/j0;->q1(JZ)J

    move-result-wide p1

    return-wide p1

    :cond_2
    :goto_0
    invoke-virtual {p0, p2, p3, p4}, Lg1/j0;->q1(JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final k1(J)J
    .locals 6

    const/16 v0, 0x20

    shr-long v1, p1, v0

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-virtual {p0}, Le1/X;->F0()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    const-wide v2, 0xffffffffL

    and-long/2addr p1, v2

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-virtual {p0}, Le1/X;->C0()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr v1, p2

    const/4 v4, 0x0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr p1, p2

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v4, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long v0, v4, v0

    and-long/2addr p1, v2

    or-long/2addr p1, v0

    return-wide p1
.end method

.method public final l1(JJ)F
    .locals 8

    invoke-virtual {p0}, Le1/X;->F0()I

    move-result v0

    int-to-float v0, v0

    const/16 v1, 0x20

    shr-long v2, p3, v1

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    cmpl-float v0, v0, v2

    const/high16 v2, 0x7f800000    # Float.POSITIVE_INFINITY

    const-wide v3, 0xffffffffL

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Le1/X;->C0()I

    move-result v0

    int-to-float v0, v0

    and-long v5, p3, v3

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    cmpl-float v0, v0, v5

    if-ltz v0, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0, p3, p4}, Lg1/j0;->k1(J)J

    move-result-wide p3

    shr-long v5, p3, v1

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    and-long/2addr p3, v3

    long-to-int p3, p3

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    shr-long v5, p1, v1

    long-to-int p4, v5

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    const/4 v5, 0x0

    cmpg-float v6, p4, v5

    if-gez v6, :cond_1

    neg-float p4, p4

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Le1/X;->F0()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr p4, v6

    :goto_0
    invoke-static {v5, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    and-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    cmpg-float p2, p1, v5

    if-gez p2, :cond_2

    neg-float p1, p1

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Le1/X;->C0()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p1, p2

    :goto_1
    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v6, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long/2addr v6, v1

    and-long/2addr p1, v3

    or-long/2addr p1, v6

    cmpl-float p4, v0, v5

    if-gtz p4, :cond_3

    cmpl-float p4, p3, v5

    if-lez p4, :cond_4

    :cond_3
    shr-long v5, p1, v1

    long-to-int p4, v5

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_4

    and-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_4

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    mul-float/2addr p2, p2

    mul-float/2addr p1, p1

    add-float v2, p1, p2

    :cond_4
    return v2
.end method

.method public final m(J)J
    .locals 1

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0, p1, p2}, Lg1/j0;->j0(J)J

    move-result-wide p1

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-static {v0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0, p1, p2}, Lh1/v;->r(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final m1(LO0/s;LR0/c;)V
    .locals 5

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_1

    check-cast v0, Lh1/v0;

    invoke-virtual {v0}, Lh1/v0;->f()V

    iget-object v1, v0, Lh1/v0;->I:LR0/c;

    iget-object v1, v1, LR0/c;->a:LR0/e;

    invoke-interface {v1}, LR0/e;->E()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, v0, Lh1/v0;->b0:Z

    iget-object v1, v0, Lh1/v0;->U:LQ0/b;

    iget-object v2, v1, LQ0/b;->J:LB/d;

    invoke-virtual {v2, p1}, LB/d;->C(LO0/s;)V

    iput-object p2, v2, LB/d;->K:Ljava/lang/Object;

    iget-object p1, v0, Lh1/v0;->I:LR0/c;

    invoke-static {v1, p1}, LO3/D3;->a(LQ0/d;LR0/c;)V

    goto :goto_1

    :cond_1
    iget-wide v0, p0, Lg1/j0;->h0:J

    const/16 v2, 0x20

    shr-long v2, v0, v2

    long-to-int v2, v2

    int-to-float v2, v2

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    long-to-int v0, v0

    int-to-float v0, v0

    invoke-interface {p1, v2, v0}, LO0/s;->q(FF)V

    invoke-virtual {p0, p1, p2}, Lg1/j0;->n1(LO0/s;LR0/c;)V

    neg-float p2, v2

    neg-float v0, v0

    invoke-interface {p1, p2, v0}, LO0/s;->q(FF)V

    :goto_1
    return-void
.end method

.method public final n0(Le1/v;J)J
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lg1/j0;->B(Le1/v;JZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final n1(LO0/s;LR0/c;)V
    .locals 14

    move-object v7, p0

    const/4 v8, 0x4

    invoke-virtual {p0, v8}, Lg1/j0;->u1(I)LH0/p;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual/range {p0 .. p2}, Lg1/j0;->H1(LO0/s;LR0/c;)V

    goto/16 :goto_4

    :cond_0
    iget-object v1, v7, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSharedDrawScope()Lg1/K;

    move-result-object v9

    iget-wide v1, v7, Le1/X;->K:J

    invoke-static {v1, v2}, LO3/C;->a(J)J

    move-result-wide v10

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v12, 0x0

    move-object v13, v12

    :goto_0
    if-eqz v0, :cond_8

    instance-of v1, v0, Lg1/p;

    if-eqz v1, :cond_1

    move-object v5, v0

    check-cast v5, Lg1/p;

    move-object v0, v9

    move-object v1, p1

    move-wide v2, v10

    move-object v4, p0

    move-object/from16 v6, p2

    invoke-virtual/range {v0 .. v6}, Lg1/K;->m(LO0/s;JLg1/j0;Lg1/p;LR0/c;)V

    goto :goto_3

    :cond_1
    iget v1, v0, LH0/p;->K:I

    and-int/2addr v1, v8

    if-eqz v1, :cond_7

    instance-of v1, v0, Lg1/n;

    if-eqz v1, :cond_7

    move-object v1, v0

    check-cast v1, Lg1/n;

    iget-object v1, v1, Lg1/n;->X:LH0/p;

    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x1

    if-eqz v1, :cond_6

    iget v4, v1, LH0/p;->K:I

    and-int/2addr v4, v8

    if-eqz v4, :cond_5

    add-int/lit8 v2, v2, 0x1

    if-ne v2, v3, :cond_2

    move-object v0, v1

    goto :goto_2

    :cond_2
    if-nez v13, :cond_3

    new-instance v13, Lx0/b;

    const/16 v3, 0x10

    new-array v3, v3, [LH0/p;

    invoke-direct {v13, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v0, :cond_4

    invoke-virtual {v13, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v0, v12

    :cond_4
    invoke-virtual {v13, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_2
    iget-object v1, v1, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_6
    if-ne v2, v3, :cond_7

    goto :goto_0

    :cond_7
    :goto_3
    invoke-static {v13}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v0

    goto :goto_0

    :cond_8
    :goto_4
    return-void
.end method

.method public abstract o1()V
.end method

.method public final p1(Lg1/j0;)Lg1/j0;
    .locals 5

    iget-object v0, p1, Lg1/j0;->W:Lg1/I;

    iget-object v1, p0, Lg1/j0;->W:Lg1/I;

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    iget-object v2, v1, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_0

    const-string v2, "visitLocalAncestors called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v1, v1, LH0/p;->I:LH0/p;

    iget-object v1, v1, LH0/p;->M:LH0/p;

    :goto_0
    if-eqz v1, :cond_2

    iget v2, v1, LH0/p;->K:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_1

    if-ne v1, v0, :cond_1

    return-object p1

    :cond_1
    iget-object v1, v1, LH0/p;->M:LH0/p;

    goto :goto_0

    :cond_2
    return-object p0

    :cond_3
    :goto_1
    iget v2, v0, Lg1/I;->W:I

    iget v3, v1, Lg1/I;->W:I

    if-le v2, v3, :cond_4

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    move-object v2, v1

    :goto_2
    iget v3, v2, Lg1/I;->W:I

    iget v4, v0, Lg1/I;->W:I

    if-le v3, v4, :cond_5

    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    :goto_3
    if-eq v0, v2, :cond_7

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    if-eqz v0, :cond_6

    if-eqz v2, :cond_6

    goto :goto_3

    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "layouts are not part of the same hierarchy"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    if-ne v2, v1, :cond_8

    move-object p1, p0

    goto :goto_4

    :cond_8
    iget-object v1, p1, Lg1/j0;->W:Lg1/I;

    if-ne v0, v1, :cond_9

    goto :goto_4

    :cond_9
    iget-object p1, v0, Lg1/I;->m0:Lg1/f0;

    iget-object p1, p1, Lg1/f0;->c:Lg1/u;

    :goto_4
    return-object p1
.end method

.method public final q1(JZ)J
    .locals 5

    if-nez p3, :cond_0

    iget-boolean p3, p0, Lg1/Q;->Q:Z

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lg1/j0;->h0:J

    const/16 p3, 0x20

    shr-long v2, p1, p3

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    shr-long v3, v0, p3

    long-to-int v3, v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    const-wide v3, 0xffffffffL

    and-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    and-long/2addr v0, v3

    long-to-int p2, v0

    int-to-float p2, p2

    sub-float/2addr p1, p2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v0, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long/2addr v0, p3

    and-long/2addr p1, v3

    or-long/2addr p1, v0

    :goto_0
    iget-object p3, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz p3, :cond_1

    const/4 v0, 0x1

    check-cast p3, Lh1/v0;

    invoke-virtual {p3, p1, p2, v0}, Lh1/v0;->c(JZ)J

    move-result-wide p1

    :cond_1
    return-wide p1
.end method

.method public final r0()Z
    .locals 1

    iget-object v0, p0, Lg1/j0;->q0:Lg1/r0;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lg1/j0;->Z:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->H()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public abstract r1()Lg1/S;
.end method

.method public final s1()J
    .locals 3

    iget-object v0, p0, Lg1/j0;->c0:LD1/c;

    iget-object v1, p0, Lg1/j0;->W:Lg1/I;

    iget-object v1, v1, Lg1/I;->h0:Lh1/O0;

    invoke-interface {v1}, Lh1/O0;->g()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, LD1/c;->f0(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract t1()LH0/p;
.end method

.method public final u1(I)LH0/p;
    .locals 3

    invoke-static {p1}, Lg1/k0;->g(I)Z

    move-result v0

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v1, LH0/p;->M:LH0/p;

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lg1/j0;->v1(Z)LH0/p;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_3

    iget v2, v0, LH0/p;->L:I

    and-int/2addr v2, p1

    if-eqz v2, :cond_3

    iget v2, v0, LH0/p;->K:I

    and-int/2addr v2, p1

    if-eqz v2, :cond_2

    return-object v0

    :cond_2
    if-eq v0, v1, :cond_3

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_3
    :goto_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public final v1(Z)LH0/p;
    .locals 2

    iget-object v0, p0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v0, Lg1/f0;->d:Lg1/j0;

    if-ne v1, p0, :cond_0

    iget-object p1, v0, Lg1/f0;->f:LH0/p;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p1, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_1
    move-object p1, v0

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lg1/j0;->Y:Lg1/j0;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final w1(LH0/p;Lg1/d;JLg1/s;IZ)V
    .locals 10

    move-object v0, p1

    move-object v8, p5

    if-nez v0, :cond_0

    move-object v0, p0

    move-object v1, p2

    move-wide v2, p3

    move-object v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-virtual/range {v0 .. v6}, Lg1/j0;->z1(Lg1/d;JLg1/s;IZ)V

    goto :goto_0

    :cond_0
    iget v9, v8, Lg1/s;->K:I

    add-int/lit8 v1, v9, 0x1

    iget-object v2, v8, Lg1/s;->I:LO/H;

    iget v3, v2, LO/H;->b:I

    invoke-virtual {p5, v1, v3}, Lg1/s;->c(II)V

    iget v1, v8, Lg1/s;->K:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v8, Lg1/s;->K:I

    invoke-virtual {v2, p1}, LO/H;->a(Ljava/lang/Object;)V

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x0

    move/from16 v7, p7

    invoke-static {v1, v7, v2}, Lg1/f;->a(FZZ)J

    move-result-wide v1

    iget-object v3, v8, Lg1/s;->J:LO/A;

    invoke-virtual {v3, v1, v2}, LO/A;->a(J)V

    invoke-virtual {p2}, Lg1/d;->b()I

    move-result v1

    invoke-static {p1, v1}, Lg1/f;->e(Lg1/m;I)LH0/p;

    move-result-object v1

    move-object v0, p0

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Lg1/j0;->w1(LH0/p;Lg1/d;JLg1/s;IZ)V

    iput v9, v8, Lg1/s;->K:I

    :goto_0
    return-void
.end method

.method public final x1(LH0/p;Lg1/d;JLg1/s;IZF)V
    .locals 12

    move-object v0, p1

    move-object/from16 v10, p5

    if-nez v0, :cond_0

    move-object v0, p0

    move-object v1, p2

    move-wide v2, p3

    move-object/from16 v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-virtual/range {v0 .. v6}, Lg1/j0;->z1(Lg1/d;JLg1/s;IZ)V

    goto :goto_0

    :cond_0
    iget v11, v10, Lg1/s;->K:I

    add-int/lit8 v1, v11, 0x1

    iget-object v2, v10, Lg1/s;->I:LO/H;

    iget v3, v2, LO/H;->b:I

    invoke-virtual {v10, v1, v3}, Lg1/s;->c(II)V

    iget v1, v10, Lg1/s;->K:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v10, Lg1/s;->K:I

    invoke-virtual {v2, p1}, LO/H;->a(Ljava/lang/Object;)V

    const/4 v1, 0x0

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-static {v8, v7, v1}, Lg1/f;->a(FZZ)J

    move-result-wide v1

    iget-object v3, v10, Lg1/s;->J:LO/A;

    invoke-virtual {v3, v1, v2}, LO/A;->a(J)V

    invoke-virtual {p2}, Lg1/d;->b()I

    move-result v1

    invoke-static {p1, v1}, Lg1/f;->e(Lg1/m;I)LH0/p;

    move-result-object v1

    const/4 v9, 0x1

    move-object v0, p0

    move-object v2, p2

    move-wide v3, p3

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Lg1/j0;->G1(LH0/p;Lg1/d;JLg1/s;IZFZ)V

    iput v11, v10, Lg1/s;->K:I

    :goto_0
    return-void
.end method

.method public final y1(Lg1/d;JLg1/s;IZ)V
    .locals 16

    move-object/from16 v10, p0

    move-wide/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p5

    invoke-virtual/range {p1 .. p1}, Lg1/d;->b()I

    move-result v0

    invoke-virtual {v10, v0}, Lg1/j0;->u1(I)LH0/p;

    move-result-object v1

    invoke-virtual {v10, v3, v4}, Lg1/j0;->T1(J)Z

    move-result v0

    const/4 v2, 0x0

    const/high16 v7, 0x7f800000    # Float.POSITIVE_INFINITY

    const v8, 0x7fffffff

    const/4 v9, 0x1

    if-nez v0, :cond_1

    invoke-static {v6, v9}, La1/q;->f(II)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual/range {p0 .. p0}, Lg1/j0;->s1()J

    move-result-wide v11

    invoke-virtual {v10, v3, v4, v11, v12}, Lg1/j0;->l1(JJ)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v8

    if-ge v0, v7, :cond_8

    iget v0, v5, Lg1/s;->K:I

    invoke-static/range {p4 .. p4}, LP3/v5;->c(Ljava/util/List;)I

    move-result v7

    if-ne v0, v7, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v9, v2, v2}, Lg1/f;->a(FZZ)J

    move-result-wide v7

    invoke-virtual/range {p4 .. p4}, Lg1/s;->b()J

    move-result-wide v11

    invoke-static {v11, v12, v7, v8}, Lg1/f;->h(JJ)I

    move-result v0

    if-lez v0, :cond_8

    :goto_0
    const/4 v7, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p5

    move v8, v9

    invoke-virtual/range {v0 .. v8}, Lg1/j0;->x1(LH0/p;Lg1/d;JLg1/s;IZF)V

    goto/16 :goto_4

    :cond_1
    if-nez v1, :cond_2

    invoke-virtual/range {p0 .. p6}, Lg1/j0;->z1(Lg1/d;JLg1/s;IZ)V

    goto/16 :goto_4

    :cond_2
    const/16 v0, 0x20

    shr-long v11, v3, v0

    long-to-int v0, v11

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    const-wide v11, 0xffffffffL

    and-long/2addr v11, v3

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    const/4 v12, 0x0

    cmpl-float v13, v0, v12

    if-ltz v13, :cond_3

    cmpl-float v12, v11, v12

    if-ltz v12, :cond_3

    invoke-virtual/range {p0 .. p0}, Le1/X;->F0()I

    move-result v12

    int-to-float v12, v12

    cmpg-float v0, v0, v12

    if-gez v0, :cond_3

    invoke-virtual/range {p0 .. p0}, Le1/X;->C0()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, v11, v0

    if-gez v0, :cond_3

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    invoke-virtual/range {v0 .. v7}, Lg1/j0;->w1(LH0/p;Lg1/d;JLg1/s;IZ)V

    goto :goto_4

    :cond_3
    invoke-static {v6, v9}, La1/q;->f(II)Z

    move-result v0

    if-nez v0, :cond_4

    const/high16 v0, 0x7f800000    # Float.POSITIVE_INFINITY

    :goto_1
    move v11, v0

    goto :goto_2

    :cond_4
    invoke-virtual/range {p0 .. p0}, Lg1/j0;->s1()J

    move-result-wide v11

    invoke-virtual {v10, v3, v4, v11, v12}, Lg1/j0;->l1(JJ)F

    move-result v0

    goto :goto_1

    :goto_2
    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/2addr v0, v8

    if-ge v0, v7, :cond_6

    iget v0, v5, Lg1/s;->K:I

    invoke-static/range {p4 .. p4}, LP3/v5;->c(Ljava/util/List;)I

    move-result v7

    if-ne v0, v7, :cond_5

    move/from16 v7, p6

    goto :goto_3

    :cond_5
    move/from16 v7, p6

    invoke-static {v11, v7, v2}, Lg1/f;->a(FZZ)J

    move-result-wide v12

    invoke-virtual/range {p4 .. p4}, Lg1/s;->b()J

    move-result-wide v14

    invoke-static {v14, v15, v12, v13}, Lg1/f;->h(JJ)I

    move-result v0

    if-lez v0, :cond_7

    goto :goto_3

    :cond_6
    move/from16 v7, p6

    :cond_7
    move v9, v2

    :goto_3
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move v8, v11

    invoke-virtual/range {v0 .. v9}, Lg1/j0;->G1(LH0/p;Lg1/d;JLg1/s;IZFZ)V

    :cond_8
    :goto_4
    return-void
.end method

.method public z1(Lg1/d;JLg1/s;IZ)V
    .locals 7

    iget-object v0, p0, Lg1/j0;->X:Lg1/j0;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, p2, p3, v1}, Lg1/j0;->q1(JZ)J

    move-result-wide v2

    move-object v1, p1

    move-object v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lg1/j0;->y1(Lg1/d;JLg1/s;IZ)V

    :cond_0
    return-void
.end method
