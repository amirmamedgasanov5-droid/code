.class public abstract LR2/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LN2/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LN2/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, 0x193ba007    # 9.699991E-24f

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LR2/a;->a:LD0/g;

    return-void
.end method

.method public static final a(LK4/a;Lv0/r;I)V
    .locals 20

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    const-string v0, "onRegistered"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0xc9a2200

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v15, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {v14, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, v15

    goto :goto_1

    :cond_1
    move v0, v15

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v2, v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v4

    :goto_2
    and-int/2addr v0, v3

    invoke-virtual {v14, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v14, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_3

    invoke-static/range {p1 .. p1}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v5, v0

    check-cast v5, LU4/w;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_4

    new-instance v0, LJ2/g;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "getApplicationContext(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v6}, LJ2/g;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v6, v0

    check-cast v6, LJ2/g;

    invoke-static/range {p1 .. p1}, LO3/P2;->a(Lv0/r;)LL2/j;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_5

    new-instance v7, LB2/a;

    const/16 v8, 0x11

    invoke-direct {v7, v8}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v7, LK4/a;

    invoke-static {v0, v7, v14}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lv0/Y;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    new-instance v7, LB2/a;

    const/16 v9, 0x12

    invoke-direct {v7, v9}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v7, LK4/a;

    invoke-static {v0, v7, v14}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lv0/Y;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_7

    new-instance v7, LB2/a;

    const/16 v10, 0x13

    invoke-direct {v7, v10}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v7, LK4/a;

    invoke-static {v0, v7, v14}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lv0/Y;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_8

    new-instance v7, LB2/a;

    const/16 v11, 0x14

    invoke-direct {v7, v11}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v7, LK4/a;

    invoke-static {v0, v7, v14}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lv0/Y;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v1, :cond_9

    new-instance v11, LB2/a;

    const/16 v12, 0x15

    invoke-direct {v11, v12}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v11, LK4/a;

    invoke-static {v0, v11, v14}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lv0/Y;

    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v1, :cond_a

    new-instance v12, LB2/a;

    const/16 v3, 0x16

    invoke-direct {v12, v3}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v12, LK4/a;

    invoke-static {v0, v12, v14}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_b

    sget-object v0, LR2/b;->I:LR2/b;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object/from16 v17, v0

    check-cast v17, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x0

    if-ne v0, v1, :cond_c

    invoke-static {v3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object/from16 v18, v0

    check-cast v18, Lv0/Y;

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-virtual {v14, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v19, :cond_d

    if-ne v4, v1, :cond_e

    :cond_d
    new-instance v4, LR2/v;

    invoke-direct {v4, v2, v3}, LR2/v;-><init>(Landroid/content/Context;LB4/d;)V

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v4, LK4/e;

    invoke-static {v4, v0, v14}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LR2/y;

    sget-object v3, LR2/y;->I:LR2/y;

    if-eq v0, v3, :cond_f

    const/4 v3, 0x1

    goto :goto_3

    :cond_f
    const/4 v3, 0x0

    :goto_3
    invoke-virtual {v14, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v0, :cond_10

    if-ne v4, v1, :cond_11

    :cond_10
    new-instance v4, LI2/f;

    const/4 v0, 0x6

    invoke-direct {v4, v8, v0}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v4, LK4/a;

    const/4 v0, 0x0

    invoke-static {v3, v4, v14, v0, v0}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, LR2/y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_12

    new-instance v0, LR/F0;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object/from16 v19, v0

    check-cast v19, LK4/c;

    new-instance v4, LR2/t;

    move-object v0, v4

    move-object v1, v5

    move-object v3, v7

    move-object v7, v4

    move-object v4, v6

    move-object/from16 v5, p0

    move-object v6, v11

    move-object v11, v7

    move-object v7, v12

    move-object v12, v11

    move-object/from16 v11, v17

    move-object v13, v12

    move-object/from16 v12, v18

    invoke-direct/range {v0 .. v12}, LR2/t;-><init>(LU4/w;Landroid/content/Context;Lv0/Y;LJ2/g;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v0, 0x34ff6625

    invoke-static {v0, v13, v14}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const-string v4, "register"

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const v8, 0x186180

    const/16 v9, 0x2a

    move-object/from16 v0, v16

    move-object/from16 v2, v19

    move-object/from16 v7, p1

    invoke-static/range {v0 .. v9}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    goto :goto_4

    :cond_13
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_14

    new-instance v1, LR2/u;

    const/4 v2, 0x0

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v15, v2}, LR2/u;-><init>(LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_14
    return-void
.end method

.method public static final b(LR2/b;LK4/a;LK4/a;LK4/a;Lv0/r;I)V
    .locals 7

    const-string v0, "phase"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onGoogleClick"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x492bb29e

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-virtual {p4, v0}, Lv0/r;->d(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p5

    goto :goto_1

    :cond_1
    move v0, p5

    :goto_1
    and-int/lit8 v1, p5, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p4, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p5, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p4, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, p5, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {p4, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v0, 0x493

    const/16 v2, 0x492

    const/4 v3, 0x1

    if-eq v1, v2, :cond_8

    move v1, v3

    goto :goto_5

    :cond_8
    const/4 v1, 0x0

    :goto_5
    and-int/2addr v0, v3

    invoke-virtual {p4, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v0, LR2/z;

    invoke-direct {v0, p2, p0, p1, p3}, LR2/z;-><init>(LK4/a;LR2/b;LK4/a;LK4/a;)V

    const v1, -0x6860d8ca

    invoke-static {v1, v0, p4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    invoke-static {v1, v0, p4, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_6

    :cond_9
    invoke-virtual {p4}, Lv0/r;->U()V

    :goto_6
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object p4

    if-eqz p4, :cond_a

    new-instance v6, LD0/c;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, LD0/c;-><init>(LR2/b;LK4/a;LK4/a;LK4/a;I)V

    iput-object v6, p4, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method
