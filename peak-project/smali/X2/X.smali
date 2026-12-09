.class public abstract LX2/X;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:J

.field public static final d:J

.field public static final synthetic e:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff791a1cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LX2/X;->a:J

    const-wide v0, 0xff7b4c00L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LX2/X;->b:J

    const-wide v0, 0xffff383cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LX2/X;->c:J

    const-wide v0, 0xffffb01eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LX2/X;->d:J

    return-void
.end method

.method public static final a(Ljava/lang/Boolean;LH0/q;Lv0/r;I)V
    .locals 10

    const v0, -0x7104bd14

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    or-int/lit8 v0, v0, 0x30

    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_2

    move v1, v4

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    and-int/2addr v0, v4

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object p1, LH0/n;->a:LH0/n;

    if-nez p0, :cond_3

    sget-wide v0, LO0/u;->f:J

    :goto_3
    move-wide v4, v0

    goto :goto_4

    :cond_3
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-wide v0, LX2/X;->a:J

    goto :goto_3

    :cond_4
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-wide v0, LX2/X;->b:J

    goto :goto_3

    :goto_4
    const/16 v0, 0x208

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {v0, v3, v1, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    const/16 v9, 0x1b0

    const-string v7, "prGlow"

    move-object v8, p2

    invoke-static/range {v4 .. v9}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v0

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual {p2, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_5

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v4, v2, :cond_6

    :cond_5
    new-instance v4, LM2/M;

    const/4 v2, 0x6

    invoke-direct {v4, v0, v2}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v4, LK4/c;

    invoke-static {v1, v4}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-static {v0, p2, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_5

    :cond_7
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_8
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_9

    new-instance v0, LD0/e;

    const/16 v1, 0xd

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method

.method public static final b(LX2/T;LH0/q;Lv0/r;I)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v10, p2

    move/from16 v11, p3

    const v1, 0x18ed74c

    invoke-virtual {v10, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v11, 0x6

    const/4 v2, 0x4

    const/4 v3, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v10, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    or-int/2addr v1, v11

    goto :goto_1

    :cond_1
    move v1, v11

    :goto_1
    or-int/lit8 v1, v1, 0x30

    and-int/lit8 v4, v1, 0x13

    const/16 v6, 0x12

    const/4 v7, 0x0

    if-eq v4, v6, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    move v4, v7

    :goto_2
    and-int/lit8 v6, v1, 0x1

    invoke-virtual {v10, v6, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_12

    sget-object v12, LH0/n;->a:LH0/n;

    invoke-static/range {p2 .. p2}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v6, v8, :cond_3

    invoke-static/range {p0 .. p0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v6, Lv0/Y;

    if-eqz v0, :cond_4

    invoke-interface {v6, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_4
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v8, :cond_5

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v10, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v9, Lv0/Y;

    const/4 v13, 0x0

    if-eqz v0, :cond_6

    iget-object v14, v0, LX2/T;->a:LX2/V;

    goto :goto_3

    :cond_6
    move-object v14, v13

    :goto_3
    if-eqz v0, :cond_7

    iget-object v15, v0, LX2/T;->b:Ljava/lang/String;

    goto :goto_4

    :cond_7
    move-object v15, v13

    :goto_4
    and-int/lit8 v5, v1, 0xe

    if-ne v5, v2, :cond_8

    const/4 v5, 0x1

    goto :goto_5

    :cond_8
    move v5, v7

    :goto_5
    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v5, v5, v17

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v5, :cond_9

    if-ne v2, v8, :cond_a

    :cond_9
    new-instance v2, LX2/W;

    invoke-direct {v2, v0, v4, v9, v13}, LX2/W;-><init>(LX2/T;LL2/j;Lv0/Y;LB4/d;)V

    invoke-virtual {v10, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v2, LK4/e;

    invoke-static {v14, v15, v2, v10}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    if-eqz v0, :cond_b

    const/16 v16, 0x1

    goto :goto_6

    :cond_b
    move/from16 v16, v7

    :goto_6
    const/16 v2, 0x8c

    const/4 v4, 0x6

    invoke-static {v2, v7, v13, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    invoke-static {v5, v3}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v5

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v9, 0x43d20000    # 420.0f

    const/4 v14, 0x4

    invoke-static {v8, v9, v13, v14}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v15

    const/4 v2, 0x0

    invoke-static {v2, v8}, LO0/q;->h(FF)J

    move-result-wide v3

    invoke-static {v8, v3, v4, v15}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v3

    invoke-virtual {v5, v3}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v3

    const v4, 0x3f333333    # 0.7f

    invoke-static {v4, v9, v13, v14}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    const/16 v9, 0xe

    const/4 v14, 0x1

    and-int/lit8 v15, v9, 0x1

    if-eqz v15, :cond_c

    int-to-long v9, v14

    const/16 v5, 0x20

    shl-long v18, v9, v5

    const-wide v20, 0xffffffffL

    and-long v9, v9, v20

    or-long v9, v18, v9

    new-instance v5, LD1/l;

    invoke-direct {v5, v9, v10}, LD1/l;-><init>(J)V

    const/4 v9, 0x0

    const/high16 v10, 0x43c80000    # 400.0f

    invoke-static {v9, v10, v5, v14}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    :cond_c
    sget-object v9, LH0/c;->W:LH0/f;

    sget-object v10, LQ/c;->S:LQ/c;

    sget-object v15, LH0/c;->U:LH0/f;

    invoke-static {v9, v15}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_d

    sget-object v9, LH0/c;->L:LH0/h;

    goto :goto_7

    :cond_d
    invoke-static {v9, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    sget-object v9, LH0/c;->N:LH0/h;

    goto :goto_7

    :cond_e
    sget-object v9, LH0/c;->M:LH0/h;

    :goto_7
    new-instance v15, LQ/J;

    const/4 v4, 0x0

    invoke-direct {v15, v4, v10}, LQ/J;-><init>(ILK4/c;)V

    invoke-static {v9, v15, v5, v14}, LQ/K;->a(LH0/d;LK4/c;LR/z;Z)LQ/P;

    move-result-object v4

    invoke-virtual {v3, v4}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v3

    const/16 v4, 0x6e

    const/4 v5, 0x6

    invoke-static {v4, v7, v13, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    const/4 v9, 0x2

    invoke-static {v4, v9}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    const/16 v9, 0x8c

    invoke-static {v9, v7, v13, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v9

    invoke-static {v2, v8}, LO0/q;->h(FF)J

    move-result-wide v14

    new-instance v2, LQ/Q;

    new-instance v5, LQ/c0;

    new-instance v8, LQ/X;

    const v10, 0x3f333333    # 0.7f

    invoke-direct {v8, v10, v14, v15, v9}, LQ/X;-><init>(FJLR/z;)V

    const/16 v23, 0x0

    const/16 v27, 0x37

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v20, v5

    move-object/from16 v24, v8

    invoke-direct/range {v20 .. v27}, LQ/c0;-><init>(LQ/S;LQ/a0;LQ/A;LQ/X;ZLjava/util/LinkedHashMap;I)V

    invoke-direct {v2, v5}, LQ/Q;-><init>(LQ/c0;)V

    invoke-virtual {v4, v2}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v2

    const/16 v4, 0xa0

    const/4 v5, 0x6

    invoke-static {v4, v7, v13, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    const/4 v5, 0x1

    const/16 v7, 0xe

    and-int/2addr v7, v5

    if-eqz v7, :cond_f

    int-to-long v7, v5

    const/16 v4, 0x20

    shl-long v9, v7, v4

    const-wide v13, 0xffffffffL

    and-long/2addr v7, v13

    or-long/2addr v7, v9

    new-instance v4, LD1/l;

    invoke-direct {v4, v7, v8}, LD1/l;-><init>(J)V

    const/4 v7, 0x0

    const/high16 v8, 0x43c80000    # 400.0f

    invoke-static {v7, v8, v4, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    :cond_f
    sget-object v7, LH0/c;->W:LH0/f;

    sget-object v8, LQ/c;->U:LQ/c;

    sget-object v9, LH0/c;->U:LH0/f;

    invoke-static {v7, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10

    sget-object v7, LH0/c;->L:LH0/h;

    goto :goto_8

    :cond_10
    invoke-static {v7, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    sget-object v7, LH0/c;->N:LH0/h;

    goto :goto_8

    :cond_11
    sget-object v7, LH0/c;->M:LH0/h;

    :goto_8
    new-instance v9, LQ/J;

    const/4 v10, 0x2

    invoke-direct {v9, v10, v8}, LQ/J;-><init>(ILK4/c;)V

    invoke-static {v7, v9, v4, v5}, LQ/K;->g(LH0/d;LK4/c;LR/z;Z)LQ/Q;

    move-result-object v4

    invoke-virtual {v2, v4}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v4

    new-instance v2, LW2/m;

    const/4 v5, 0x1

    invoke-direct {v2, v6, v5}, LW2/m;-><init>(Lv0/Y;I)V

    const v5, 0x1b216224

    move-object/from16 v10, p2

    invoke-static {v5, v2, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    and-int/lit8 v1, v1, 0x70

    const/high16 v2, 0x30000

    or-int v8, v1, v2

    const/16 v9, 0x10

    const/4 v5, 0x0

    move/from16 v1, v16

    move-object v2, v12

    move-object/from16 v7, p2

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    goto :goto_9

    :cond_12
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    move-object/from16 v12, p1

    :goto_9
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_13

    new-instance v2, LD0/e;

    const/16 v3, 0xc

    invoke-direct {v2, v0, v12, v11, v3}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method
