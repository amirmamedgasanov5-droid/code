.class public abstract LN2/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;

.field public static final b:LD0/g;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LN2/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LN2/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, 0x1bf087dc

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LN2/c;->a:LD0/g;

    new-instance v0, LN2/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LN2/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x61af137b

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LN2/c;->b:LD0/g;

    return-void
.end method

.method public static final a(LN2/a;LD0/g;Le0/f;JLH0/q;FZLv0/r;I)V
    .locals 29

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v12, p2

    move-wide/from16 v13, p3

    move-object/from16 v15, p5

    move-object/from16 v1, p8

    move/from16 v10, p9

    const/4 v11, 0x1

    const-string v0, "backdrop"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shape"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7b9e4c34

    invoke-virtual {v1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v10, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v1, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v10

    goto :goto_1

    :cond_1
    move v0, v10

    :goto_1
    and-int/lit8 v4, v10, 0x30

    const/16 v16, 0x20

    if-nez v4, :cond_3

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move/from16 v4, v16

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v0, v4

    :cond_3
    and-int/lit16 v4, v10, 0x180

    if-nez v4, :cond_5

    invoke-virtual {v1, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v0, v4

    :cond_5
    and-int/lit16 v4, v10, 0xc00

    if-nez v4, :cond_7

    invoke-virtual {v1, v13, v14}, Lv0/r;->e(J)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v0, v4

    :cond_7
    and-int/lit16 v4, v10, 0x6000

    if-nez v4, :cond_9

    invoke-virtual {v1, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x4000

    goto :goto_5

    :cond_8
    const/16 v4, 0x2000

    :goto_5
    or-int/2addr v0, v4

    :cond_9
    const/high16 v4, 0x1b0000

    or-int/2addr v4, v0

    const v0, 0x92493

    and-int/2addr v0, v4

    const v5, 0x92492

    if-eq v0, v5, :cond_a

    move v0, v11

    goto :goto_6

    :cond_a
    const/4 v0, 0x0

    :goto_6
    and-int/lit8 v5, v4, 0x1

    invoke-virtual {v1, v5, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_33

    const/16 v0, 0x9

    int-to-float v5, v0

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v1, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, LD1/c;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 p6, v7

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v0, v7, :cond_b

    new-instance v0, LN0/b;

    const-wide/16 v9, 0x0

    invoke-direct {v0, v9, v10}, LN0/b;-><init>(J)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object v10, v0

    check-cast v10, Lv0/Y;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1f

    if-lt v0, v9, :cond_c

    move v9, v11

    goto :goto_7

    :cond_c
    const/4 v9, 0x0

    :goto_7
    const/high16 v18, 0x380000

    and-int v6, v4, v18

    const/high16 v11, 0x100000

    if-ne v6, v11, :cond_d

    const/16 v19, 0x1

    goto :goto_8

    :cond_d
    const/16 v19, 0x0

    :goto_8
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    const/16 v21, 0x0

    const/16 v11, 0x21

    if-nez v19, :cond_e

    if-ne v8, v7, :cond_11

    :cond_e
    if-lt v0, v11, :cond_10

    :try_start_0
    invoke-static {}, LL2/i;->h()V

    invoke-static {}, LL2/i;->b()Landroid/graphics/RuntimeShader;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_9

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_9
    instance-of v8, v0, Lx4/h;

    if-eqz v8, :cond_f

    move-object/from16 v0, v21

    :cond_f
    invoke-static {v0}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    move-object v8, v0

    goto :goto_a

    :cond_10
    move-object/from16 v8, v21

    :goto_a
    invoke-virtual {v1, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    invoke-static {v8}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v8

    const/high16 v11, 0x100000

    if-ne v6, v11, :cond_12

    const/4 v0, 0x1

    goto :goto_b

    :cond_12
    const/4 v0, 0x0

    :goto_b
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v0, :cond_13

    if-ne v6, v7, :cond_16

    :cond_13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    if-lt v0, v6, :cond_15

    :try_start_1
    invoke-static {}, LL2/i;->h()V

    invoke-static {}, LL2/i;->b()Landroid/graphics/RuntimeShader;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_c
    instance-of v6, v0, Lx4/h;

    if-eqz v6, :cond_14

    goto :goto_d

    :cond_14
    move-object/from16 v21, v0

    :goto_d
    invoke-static/range {v21 .. v21}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v21

    :cond_15
    move-object/from16 v0, v21

    invoke-virtual {v1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v6, v0

    :cond_16
    invoke-static {v6}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    const/16 v6, 0xa

    int-to-float v6, v6

    move v11, v4

    move/from16 v19, v5

    sget-wide v4, LO0/u;->b:J

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v4, v5, v2}, LO0/u;->b(JF)J

    move-result-wide v21

    invoke-static {v4, v5, v2}, LO0/u;->b(JF)J

    move-result-wide v23

    const/4 v2, 0x0

    int-to-float v4, v2

    invoke-static {v6, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-gtz v4, :cond_17

    move-object v13, v7

    move-object/from16 v27, v8

    move/from16 v26, v9

    move-object v14, v10

    move/from16 v28, v11

    move-object v4, v15

    move/from16 v2, v19

    const/4 v3, 0x3

    goto :goto_e

    :cond_17
    new-instance v5, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;

    const/16 v20, 0x0

    move-object v4, v5

    move-object/from16 v25, v5

    move/from16 v2, v19

    move v5, v6

    const/16 v13, 0x100

    move-object/from16 v6, p2

    move-object/from16 v14, p6

    move-object v13, v7

    const/4 v3, 0x3

    move/from16 v7, v20

    move-object/from16 v27, v8

    move/from16 v26, v9

    move-wide/from16 v8, v21

    move/from16 v28, v11

    move-object v14, v10

    move-wide/from16 v10, v23

    invoke-direct/range {v4 .. v11}, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;-><init>(FLO0/P;ZJJ)V

    move-object/from16 v4, v25

    invoke-interface {v15, v4}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v4

    :goto_e
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v13, :cond_18

    new-instance v5, LI2/h;

    invoke-direct {v5, v14, v3}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v5, LK4/c;

    invoke-static {v4, v5}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->I:LH0/h;

    const/4 v6, 0x0

    invoke-static {v5, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v8, v1, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v4, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v11, v1, Lv0/r;->S:Z

    if-eqz v11, :cond_19

    invoke-virtual {v1, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_19
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_f
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v7, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v1, Lv0/r;->S:Z

    if-nez v3, :cond_1a

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    :cond_1a
    invoke-static {v8, v1, v8, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1b
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    move/from16 v8, v26

    if-eqz v8, :cond_29

    invoke-virtual/range {p0 .. p0}, LN2/a;->a()J

    move-result-wide v17

    move-object/from16 p7, v7

    shr-long v6, v17, v16

    long-to-int v6, v6

    if-lez v6, :cond_29

    const v6, -0x99b446b

    invoke-virtual {v1, v6}, Lv0/r;->Z(I)V

    sget-object v6, LH0/n;->a:LH0/n;

    invoke-virtual {v4}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v7

    invoke-static {v7, v12}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v7

    if-eqz v0, :cond_1f

    const v15, -0x999258e

    invoke-virtual {v1, v15}, Lv0/r;->Z(I)V

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v15

    const/high16 v17, 0x70000

    move/from16 v26, v8

    move/from16 v8, v28

    and-int v12, v8, v17

    move-object/from16 v17, v4

    const/high16 v4, 0x20000

    if-ne v12, v4, :cond_1c

    const/4 v4, 0x1

    goto :goto_10

    :cond_1c
    const/4 v4, 0x0

    :goto_10
    or-int/2addr v4, v15

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v4, :cond_1e

    if-ne v12, v13, :cond_1d

    goto :goto_11

    :cond_1d
    const/4 v4, 0x0

    goto :goto_12

    :cond_1e
    :goto_11
    new-instance v12, LN2/d;

    const/4 v4, 0x0

    invoke-direct {v12, v0, v2, v4}, LN2/d;-><init>(Ljava/lang/Object;FI)V

    invoke-virtual {v1, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_12
    check-cast v12, LK4/c;

    invoke-static {v6, v12}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual {v1, v4}, Lv0/r;->p(Z)V

    goto :goto_13

    :cond_1f
    move-object/from16 v17, v4

    move/from16 v26, v8

    move/from16 v8, v28

    const/4 v4, 0x0

    const v0, -0x9782117

    invoke-virtual {v1, v0}, Lv0/r;->Z(I)V

    invoke-virtual {v1, v4}, Lv0/r;->p(Z)V

    invoke-static {v6, v2}, LO3/M2;->a(LH0/q;F)LH0/q;

    move-result-object v0

    :goto_13
    invoke-interface {v7, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    sget-object v4, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v13, :cond_20

    sget-object v7, LN2/h;->a:LN2/h;

    invoke-virtual {v1, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v0, v4, v7}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v13, :cond_21

    new-instance v4, LE0/g;

    const/16 v7, 0x19

    invoke-direct {v4, v7}, LE0/g;-><init>(I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    check-cast v4, LK4/c;

    sget-object v7, Lo1/l;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v7, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;

    invoke-direct {v7, v4}, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;-><init>(LK4/c;)V

    invoke-interface {v0, v7}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v5, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    move-object v4, v14

    iget-wide v14, v1, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v12

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v0, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v15, v1, Lv0/r;->S:Z

    if-eqz v15, :cond_22

    invoke-virtual {v1, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_14

    :cond_22
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_14
    invoke-static {v11, v7, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v7, p7

    invoke-static {v7, v14, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v14, v1, Lv0/r;->S:Z

    if-nez v14, :cond_23

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_24

    :cond_23
    invoke-static {v12, v1, v12, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_24
    invoke-static {v3, v0, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v12, 0x1

    invoke-static {v6, v5, v12}, Landroidx/compose/foundation/layout/c;->q(LH0/q;LH0/d;Z)LH0/q;

    move-result-object v0

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v13, :cond_25

    new-instance v6, LI2/h;

    const/4 v14, 0x4

    invoke-direct {v6, v4, v14}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_25
    check-cast v6, LK4/c;

    invoke-static {v0, v6}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, LN2/a;->a()J

    move-result-wide v14

    shr-long v14, v14, v16

    long-to-int v4, v14

    move-object/from16 v6, p6

    invoke-interface {v6, v4}, LD1/c;->L0(I)F

    move-result v4

    invoke-virtual/range {p0 .. p0}, LN2/a;->a()J

    move-result-wide v14

    const-wide v20, 0xffffffffL

    and-long v14, v14, v20

    long-to-int v14, v14

    invoke-interface {v6, v14}, LD1/c;->L0(I)F

    move-result v6

    invoke-static {v0, v4, v6}, Landroidx/compose/foundation/layout/c;->i(LH0/q;FF)LH0/q;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v5, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v14, v1, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v0, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v14, v1, Lv0/r;->S:Z

    if-eqz v14, :cond_26

    invoke-virtual {v1, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_15

    :cond_26
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_15
    invoke-static {v11, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v6, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_27

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    :cond_27
    invoke-static {v4, v1, v4, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_28
    invoke-static {v3, v0, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v3, 0x3

    shr-int/lit8 v0, v8, 0x3

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move v4, v3

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v0}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v12}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v12}, Lv0/r;->p(Z)V

    const/4 v5, 0x0

    :goto_16
    invoke-virtual {v1, v5}, Lv0/r;->p(Z)V

    goto :goto_17

    :cond_29
    move-object/from16 v3, p1

    move-object/from16 v17, v4

    move/from16 v26, v8

    move/from16 v8, v28

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v12, 0x1

    const v0, -0x9dea00c

    invoke-virtual {v1, v0}, Lv0/r;->Z(I)V

    goto :goto_16

    :goto_17
    invoke-virtual/range {v17 .. v17}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v0

    and-int/lit16 v5, v8, 0x380

    const/16 v6, 0x100

    if-ne v5, v6, :cond_2a

    move v11, v12

    goto :goto_18

    :cond_2a
    const/4 v11, 0x0

    :goto_18
    and-int/lit16 v5, v8, 0x1c00

    const/16 v6, 0x800

    if-ne v5, v6, :cond_2b

    move v5, v12

    goto :goto_19

    :cond_2b
    const/4 v5, 0x0

    :goto_19
    or-int/2addr v5, v11

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_2d

    if-ne v6, v13, :cond_2c

    goto :goto_1a

    :cond_2c
    move-object/from16 v5, p2

    move-wide/from16 v7, p3

    goto :goto_1b

    :cond_2d
    :goto_1a
    new-instance v6, LN2/e;

    move-object/from16 v5, p2

    move-wide/from16 v7, p3

    move/from16 v11, v26

    invoke-direct {v6, v5, v11, v7, v8}, LN2/e;-><init>(Le0/f;ZJ)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1b
    check-cast v6, LK4/c;

    invoke-static {v0, v6}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    const/4 v6, 0x0

    invoke-static {v0, v1, v6}, LY/l;->a(LH0/q;Lv0/r;I)V

    move-object/from16 v6, v27

    if-eqz v6, :cond_32

    const v0, -0x94c502d

    invoke-virtual {v1, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v0

    invoke-static {v0, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v9, :cond_2e

    if-ne v10, v13, :cond_2f

    :cond_2e
    new-instance v10, LE0/e;

    invoke-direct {v10, v4, v6}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2f
    check-cast v10, LK4/c;

    invoke-static {v0, v10}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v13, :cond_30

    new-instance v4, LE0/g;

    const/16 v6, 0x1a

    invoke-direct {v4, v6}, LE0/g;-><init>(I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_30
    check-cast v4, LK4/c;

    invoke-static {v0, v4}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v13, :cond_31

    new-instance v4, LE0/g;

    const/16 v6, 0x1b

    invoke-direct {v4, v6}, LE0/g;-><init>(I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_31
    check-cast v4, LK4/c;

    sget-object v6, Lo1/l;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v6, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;

    invoke-direct {v6, v4}, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;-><init>(LK4/c;)V

    invoke-interface {v0, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v0, v1, v4}, LY/l;->a(LH0/q;Lv0/r;I)V

    :goto_1c
    invoke-virtual {v1, v4}, Lv0/r;->p(Z)V

    goto :goto_1d

    :cond_32
    const v0, -0x9dea00c

    const/4 v4, 0x0

    invoke-virtual {v1, v0}, Lv0/r;->Z(I)V

    goto :goto_1c

    :goto_1d
    invoke-virtual {v1, v12}, Lv0/r;->p(Z)V

    move v0, v2

    move v9, v12

    goto :goto_1e

    :cond_33
    move-object v5, v12

    move-wide v7, v13

    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    move/from16 v0, p6

    move/from16 v9, p7

    :goto_1e
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_34

    new-instance v12, LN2/f;

    move-object v1, v12

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-wide/from16 v5, p3

    move-object/from16 v7, p5

    move v8, v0

    move/from16 v10, p9

    invoke-direct/range {v1 .. v10}, LN2/f;-><init>(LN2/a;LD0/g;Le0/f;JLH0/q;FZI)V

    iput-object v12, v11, Lv0/p0;->d:LK4/e;

    :cond_34
    return-void
.end method

.method public static final b(ILv0/r;)V
    .locals 4

    const v0, -0x45759076

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/lit8 v1, p0, 0x1

    invoke-virtual {p1, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p1, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalLifecycleOwner()Lv0/o0;

    move-result-object v1

    invoke-virtual {p1, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/u;

    invoke-virtual {p1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v3, v2, :cond_2

    :cond_1
    new-instance v3, LL2/n;

    const/4 v2, 0x1

    invoke-direct {v3, v0, v2, v1}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v3, LK4/c;

    invoke-static {v1, v3, p1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v0, LI2/d;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_4
    return-void
.end method

.method public static final c(LH0/q;LN2/a;)LH0/q;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LE0/e;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p1}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p0, v0}, Landroidx/compose/ui/layout/a;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final d(FF)J
    .locals 9

    sget-object v0, LN2/i;->a:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    sget-object v1, LN2/i;->b:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    const-wide v5, 0xffffffffL

    and-long/2addr v0, v5

    or-long/2addr v0, v2

    invoke-static {v0, v1}, LN0/b;->d(J)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v2, v3}, LO3/y3;->a(FF)F

    move-result v2

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p0, p1

    shr-long v7, v0, v4

    long-to-int p1, v7

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    div-float/2addr p1, v2

    mul-float/2addr p1, p0

    and-long/2addr v0, v5

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    div-float/2addr v0, v2

    mul-float/2addr v0, p0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long p0, p0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long/2addr p0, v4

    and-long/2addr v0, v5

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static final e(Lv0/r;)LN2/a;
    .locals 2

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_0

    new-instance v0, LN2/a;

    invoke-direct {v0}, LN2/a;-><init>()V

    invoke-virtual {p0, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast v0, LN2/a;

    return-object v0
.end method
