.class public final LQ/O;
.super LQ/W;
.source "SourceFile"


# instance fields
.field public W:LR/x0;

.field public X:LR/r0;

.field public Y:LR/r0;

.field public Z:LR/r0;

.field public a0:LQ/P;

.field public b0:LQ/Q;

.field public c0:LK4/a;

.field public d0:LQ/F;

.field public e0:J

.field public f0:LH0/d;

.field public final g0:LQ/N;

.field public final h0:LQ/N;


# direct methods
.method public constructor <init>(LR/x0;LR/r0;LR/r0;LR/r0;LQ/P;LQ/Q;LK4/a;LQ/F;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, LQ/O;->W:LR/x0;

    iput-object p2, p0, LQ/O;->X:LR/r0;

    iput-object p3, p0, LQ/O;->Y:LR/r0;

    iput-object p4, p0, LQ/O;->Z:LR/r0;

    iput-object p5, p0, LQ/O;->a0:LQ/P;

    iput-object p6, p0, LQ/O;->b0:LQ/Q;

    iput-object p7, p0, LQ/O;->c0:LK4/a;

    iput-object p8, p0, LQ/O;->d0:LQ/F;

    sget-wide p1, LQ/z;->a:J

    iput-wide p1, p0, LQ/O;->e0:J

    const/16 p1, 0xf

    const/4 p2, 0x0

    invoke-static {p2, p2, p1}, LD1/b;->b(III)J

    new-instance p1, LQ/N;

    invoke-direct {p1, p0, p2}, LQ/N;-><init>(LQ/O;I)V

    iput-object p1, p0, LQ/O;->g0:LQ/N;

    new-instance p1, LQ/N;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, LQ/N;-><init>(LQ/O;I)V

    iput-object p1, p0, LQ/O;->h0:LQ/N;

    return-void
.end method


# virtual methods
.method public final c1()V
    .locals 2

    sget-wide v0, LQ/z;->a:J

    iput-wide v0, p0, LQ/O;->e0:J

    return-void
.end method

.method public final k1()LH0/d;
    .locals 3

    iget-object v0, p0, LQ/O;->W:LR/x0;

    invoke-virtual {v0}, LR/x0;->f()LR/s0;

    move-result-object v0

    sget-object v1, LQ/E;->I:LQ/E;

    sget-object v2, LQ/E;->J:LQ/E;

    invoke-interface {v0, v1, v2}, LR/s0;->c(LQ/E;LQ/E;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, LQ/O;->a0:LQ/P;

    iget-object v0, v0, LQ/P;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->c:LQ/A;

    if-eqz v0, :cond_1

    iget-object v0, v0, LQ/A;->a:LH0/d;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    goto :goto_1

    :cond_1
    :goto_0
    iget-object v0, p0, LQ/O;->b0:LQ/Q;

    iget-object v0, v0, LQ/Q;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->c:LQ/A;

    if-eqz v0, :cond_4

    iget-object v1, v0, LQ/A;->a:LH0/d;

    goto :goto_1

    :cond_2
    iget-object v0, p0, LQ/O;->b0:LQ/Q;

    iget-object v0, v0, LQ/Q;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->c:LQ/A;

    if-eqz v0, :cond_3

    iget-object v0, v0, LQ/A;->a:LH0/d;

    if-nez v0, :cond_0

    :cond_3
    iget-object v0, p0, LQ/O;->a0:LQ/P;

    iget-object v0, v0, LQ/P;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->c:LQ/A;

    if-eqz v0, :cond_4

    iget-object v1, v0, LQ/A;->a:LH0/d;

    :cond_4
    :goto_1
    return-object v1
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, LQ/O;->W:LR/x0;

    iget-object v2, v2, LR/x0;->a:LG0/a;

    invoke-virtual {v2}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, v0, LQ/O;->W:LR/x0;

    iget-object v3, v3, LR/x0;->d:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-ne v2, v3, :cond_0

    iput-object v4, v0, LQ/O;->f0:LH0/d;

    goto :goto_0

    :cond_0
    iget-object v2, v0, LQ/O;->f0:LH0/d;

    if-nez v2, :cond_2

    invoke-virtual/range {p0 .. p0}, LQ/O;->k1()LH0/d;

    move-result-object v2

    if-nez v2, :cond_1

    sget-object v2, LH0/c;->I:LH0/h;

    :cond_1
    iput-object v2, v0, LQ/O;->f0:LH0/d;

    :cond_2
    :goto_0
    invoke-interface/range {p1 .. p1}, Le1/q;->c0()Z

    move-result v2

    sget-object v3, Ly4/t;->I:Ly4/t;

    const-wide v5, 0xffffffffL

    const/16 v7, 0x20

    if-eqz v2, :cond_3

    invoke-interface/range {p2 .. p4}, Le1/K;->q(J)Le1/X;

    move-result-object v2

    iget v4, v2, Le1/X;->I:I

    iget v8, v2, Le1/X;->J:I

    int-to-long v9, v4

    shl-long/2addr v9, v7

    int-to-long v11, v8

    and-long/2addr v11, v5

    or-long v8, v9, v11

    iput-wide v8, v0, LQ/O;->e0:J

    shr-long v10, v8, v7

    long-to-int v4, v10

    and-long/2addr v5, v8

    long-to-int v5, v5

    new-instance v6, LH1/s;

    const/4 v7, 0x3

    invoke-direct {v6, v2, v7}, LH1/s;-><init>(Le1/X;I)V

    invoke-interface {v1, v4, v5, v3, v6}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v1

    return-object v1

    :cond_3
    iget-object v2, v0, LQ/O;->c0:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_11

    iget-object v2, v0, LQ/O;->d0:LQ/F;

    iget-object v8, v2, LQ/F;->a:LR/r0;

    iget-object v9, v2, LQ/F;->d:LQ/P;

    iget-object v10, v2, LQ/F;->e:LQ/Q;

    if-eqz v8, :cond_4

    new-instance v11, LQ/G;

    const/4 v12, 0x0

    invoke-direct {v11, v9, v10, v12}, LQ/G;-><init>(LQ/P;LQ/Q;I)V

    new-instance v12, LQ/G;

    const/4 v13, 0x1

    invoke-direct {v12, v9, v10, v13}, LQ/G;-><init>(LQ/P;LQ/Q;I)V

    invoke-virtual {v8, v11, v12}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object v8

    goto :goto_1

    :cond_4
    move-object v8, v4

    :goto_1
    iget-object v11, v2, LQ/F;->b:LR/r0;

    if-eqz v11, :cond_5

    new-instance v12, LQ/G;

    const/4 v13, 0x2

    invoke-direct {v12, v9, v10, v13}, LQ/G;-><init>(LQ/P;LQ/Q;I)V

    new-instance v13, LQ/G;

    const/4 v14, 0x3

    invoke-direct {v13, v9, v10, v14}, LQ/G;-><init>(LQ/P;LQ/Q;I)V

    invoke-virtual {v11, v12, v13}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object v11

    goto :goto_2

    :cond_5
    move-object v11, v4

    :goto_2
    iget-object v12, v2, LQ/F;->c:LR/x0;

    iget-object v12, v12, LR/x0;->a:LG0/a;

    invoke-virtual {v12}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v12

    sget-object v13, LQ/E;->I:LQ/E;

    iget-object v14, v9, LQ/P;->a:LQ/c0;

    if-ne v12, v13, :cond_8

    iget-object v12, v14, LQ/c0;->d:LQ/X;

    if-eqz v12, :cond_6

    new-instance v13, LO0/T;

    iget-wide v14, v12, LQ/X;->b:J

    invoke-direct {v13, v14, v15}, LO0/T;-><init>(J)V

    goto :goto_3

    :cond_6
    iget-object v12, v10, LQ/Q;->a:LQ/c0;

    iget-object v12, v12, LQ/c0;->d:LQ/X;

    if-eqz v12, :cond_7

    new-instance v13, LO0/T;

    iget-wide v14, v12, LQ/X;->b:J

    invoke-direct {v13, v14, v15}, LO0/T;-><init>(J)V

    goto :goto_3

    :cond_7
    move-object v13, v4

    goto :goto_3

    :cond_8
    iget-object v12, v10, LQ/Q;->a:LQ/c0;

    iget-object v12, v12, LQ/c0;->d:LQ/X;

    if-eqz v12, :cond_9

    new-instance v13, LO0/T;

    iget-wide v14, v12, LQ/X;->b:J

    invoke-direct {v13, v14, v15}, LO0/T;-><init>(J)V

    goto :goto_3

    :cond_9
    iget-object v12, v14, LQ/c0;->d:LQ/X;

    if-eqz v12, :cond_7

    new-instance v13, LO0/T;

    iget-wide v14, v12, LQ/X;->b:J

    invoke-direct {v13, v14, v15}, LO0/T;-><init>(J)V

    :goto_3
    iget-object v2, v2, LQ/F;->f:LR/r0;

    if-eqz v2, :cond_a

    sget-object v12, LQ/c;->R:LQ/c;

    new-instance v14, LG1/i;

    const/4 v15, 0x6

    invoke-direct {v14, v13, v9, v10, v15}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v12, v14}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object v2

    goto :goto_4

    :cond_a
    move-object v2, v4

    :goto_4
    new-instance v9, LG1/i;

    const/4 v10, 0x5

    invoke-direct {v9, v8, v11, v2, v10}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface/range {p2 .. p4}, Le1/K;->q(J)Le1/X;

    move-result-object v13

    iget v2, v13, Le1/X;->I:I

    iget v8, v13, Le1/X;->J:I

    int-to-long v10, v2

    shl-long/2addr v10, v7

    int-to-long v14, v8

    and-long/2addr v14, v5

    or-long/2addr v10, v14

    iget-wide v14, v0, LQ/O;->e0:J

    sget-wide v4, LQ/z;->a:J

    invoke-static {v14, v15, v4, v5}, LD1/l;->a(JJ)Z

    move-result v4

    if-nez v4, :cond_b

    iget-wide v4, v0, LQ/O;->e0:J

    goto :goto_5

    :cond_b
    move-wide v4, v10

    :goto_5
    iget-object v6, v0, LQ/O;->X:LR/r0;

    if-eqz v6, :cond_c

    new-instance v2, LQ/M;

    const/4 v8, 0x0

    invoke-direct {v2, v0, v4, v5, v8}, LQ/M;-><init>(LQ/O;JI)V

    iget-object v8, v0, LQ/O;->g0:LQ/N;

    invoke-virtual {v6, v8, v2}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object v2

    goto :goto_6

    :cond_c
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_d

    invoke-virtual {v2}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/l;

    iget-wide v10, v2, LD1/l;->a:J

    :cond_d
    move-wide/from16 v14, p3

    invoke-static {v14, v15, v10, v11}, LD1/b;->d(JJ)J

    move-result-wide v10

    iget-object v2, v0, LQ/O;->Y:LR/r0;

    if-eqz v2, :cond_e

    sget-object v6, LQ/c;->W:LQ/c;

    new-instance v8, LQ/M;

    const/4 v12, 0x1

    invoke-direct {v8, v0, v4, v5, v12}, LQ/M;-><init>(LQ/O;JI)V

    invoke-virtual {v2, v6, v8}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object v2

    invoke-virtual {v2}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/j;

    iget-wide v14, v2, LD1/j;->a:J

    move-wide/from16 v24, v14

    goto :goto_7

    :cond_e
    const-wide/16 v24, 0x0

    :goto_7
    iget-object v2, v0, LQ/O;->Z:LR/r0;

    if-eqz v2, :cond_f

    new-instance v6, LQ/M;

    const/4 v8, 0x2

    invoke-direct {v6, v0, v4, v5, v8}, LQ/M;-><init>(LQ/O;JI)V

    iget-object v8, v0, LQ/O;->h0:LQ/N;

    invoke-virtual {v2, v8, v6}, LR/r0;->a(LK4/c;LK4/c;)LR/q0;

    move-result-object v2

    invoke-virtual {v2}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/j;

    iget-wide v14, v2, LD1/j;->a:J

    goto :goto_8

    :cond_f
    const-wide/16 v14, 0x0

    :goto_8
    iget-object v2, v0, LQ/O;->f0:LH0/d;

    if-eqz v2, :cond_10

    sget-object v23, LD1/m;->I:LD1/m;

    move-object/from16 v18, v2

    move-wide/from16 v19, v4

    move-wide/from16 v21, v10

    invoke-interface/range {v18 .. v23}, LH0/d;->a(JJLD1/m;)J

    move-result-wide v4

    goto :goto_9

    :cond_10
    const-wide/16 v4, 0x0

    :goto_9
    invoke-static {v4, v5, v14, v15}, LD1/j;->d(JJ)J

    move-result-wide v14

    shr-long v4, v10, v7

    long-to-int v2, v4

    const-wide v4, 0xffffffffL

    and-long/2addr v4, v10

    long-to-int v4, v4

    new-instance v5, LQ/L;

    move-object v12, v5

    move-wide/from16 v16, v24

    move-object/from16 v18, v9

    invoke-direct/range {v12 .. v18}, LQ/L;-><init>(Le1/X;JJLG1/i;)V

    invoke-interface {v1, v2, v4, v3, v5}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v1

    return-object v1

    :cond_11
    move-wide/from16 v14, p3

    invoke-interface/range {p2 .. p4}, Le1/K;->q(J)Le1/X;

    move-result-object v2

    iget v4, v2, Le1/X;->I:I

    iget v5, v2, Le1/X;->J:I

    new-instance v6, LH1/s;

    const/4 v7, 0x4

    invoke-direct {v6, v2, v7}, LH1/s;-><init>(Le1/X;I)V

    invoke-interface {v1, v4, v5, v3, v6}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v1

    return-object v1
.end method
