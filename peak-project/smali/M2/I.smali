.class public abstract LM2/I;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/i0;

.field public static final b:LR/i0;

.field public static final c:LR/i0;

.field public static final d:LR/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const-wide v0, 0x80000000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    const-wide v0, 0xff212124L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    sget-object v0, Le0/g;->a:Le0/f;

    const v0, 0x3f2e147b    # 0.68f

    const/high16 v1, 0x43020000    # 130.0f

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/I;->a:LR/i0;

    const v0, 0x3f4ccccd    # 0.8f

    const/high16 v1, 0x44020000    # 520.0f

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/I;->b:LR/i0;

    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v1, 0x43be0000    # 380.0f

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/I;->c:LR/i0;

    const v0, 0x3f19999a    # 0.6f

    const/high16 v1, 0x43660000    # 230.0f

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/I;->d:LR/i0;

    return-void
.end method

.method public static final a(Ljava/util/List;ILK4/c;LN2/a;LD0/g;LH0/q;Lv0/r;I)V
    .locals 35

    move-object/from16 v1, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v0, p3

    move-object/from16 v15, p5

    move-object/from16 v13, p6

    move/from16 v14, p7

    const/16 v10, 0xc00

    const/4 v7, 0x1

    const-string v2, "onSelect"

    invoke-static {v9, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "backdrop"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x30dae828

    invoke-virtual {v13, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v14, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v13, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v14

    goto :goto_1

    :cond_1
    move v2, v14

    :goto_1
    and-int/lit8 v3, v14, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v13, v8}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit16 v3, v14, 0x180

    if-nez v3, :cond_5

    invoke-virtual {v13, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x100

    goto :goto_3

    :cond_4
    const/16 v3, 0x80

    :goto_3
    or-int/2addr v2, v3

    :cond_5
    and-int/lit16 v3, v14, 0xc00

    if-nez v3, :cond_7

    invoke-virtual {v13, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x800

    goto :goto_4

    :cond_6
    const/16 v3, 0x400

    :goto_4
    or-int/2addr v2, v3

    :cond_7
    and-int/lit16 v3, v14, 0x6000

    move-object/from16 v6, p4

    if-nez v3, :cond_9

    invoke-virtual {v13, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/16 v3, 0x4000

    goto :goto_5

    :cond_8
    const/16 v3, 0x2000

    :goto_5
    or-int/2addr v2, v3

    :cond_9
    const/high16 v3, 0x30000

    and-int/2addr v3, v14

    if-nez v3, :cond_b

    invoke-virtual {v13, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/high16 v3, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v3, 0x10000

    :goto_6
    or-int/2addr v2, v3

    :cond_b
    move/from16 v16, v2

    const v2, 0x12493

    and-int v2, v16, v2

    const v3, 0x12492

    if-eq v2, v3, :cond_c

    move v2, v7

    goto :goto_7

    :cond_c
    const/4 v2, 0x0

    :goto_7
    and-int/lit8 v3, v16, 0x1

    invoke-virtual {v13, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v5

    int-to-float v2, v5

    const/high16 v3, 0x42c00000    # 96.0f

    mul-float/2addr v2, v3

    const/high16 v17, 0x41000000    # 8.0f

    add-float v2, v2, v17

    invoke-static/range {p6 .. p6}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v11

    sget-object v10, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v13, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LD1/c;

    invoke-interface {v10}, LD1/c;->j()F

    move-result v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v4, v7, :cond_d

    invoke-static/range {p6 .. p6}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v4

    invoke-virtual {v13, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v4, LU4/w;

    invoke-static {v9, v13}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v12

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v13}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v3

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_e

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v13, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object/from16 v23, v0

    check-cast v23, Lv0/Y;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_f

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v13, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v0, Lv0/Y;

    move/from16 v21, v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_10

    new-instance v2, Lv0/d0;

    invoke-direct {v2, v8}, Lv0/d0;-><init>(I)V

    invoke-virtual {v13, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object/from16 v24, v2

    check-cast v24, Lv0/d0;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_11

    int-to-float v2, v8

    const/high16 v20, 0x42c00000    # 96.0f

    mul-float v2, v2, v20

    invoke-static {v2}, LR/d;->a(F)LR/c;

    move-result-object v2

    invoke-virtual {v13, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_8

    :cond_11
    const/high16 v20, 0x42c00000    # 96.0f

    :goto_8
    check-cast v2, LR/c;

    invoke-virtual {v13, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v22

    move-object/from16 v25, v3

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v22, :cond_13

    if-ne v3, v7, :cond_12

    goto :goto_9

    :cond_12
    move-object/from16 v22, v4

    goto :goto_a

    :cond_13
    :goto_9
    new-instance v3, LM2/s;

    move-object/from16 v22, v4

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v13, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_a
    check-cast v3, LK4/a;

    invoke-virtual {v13, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    move/from16 v26, v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_15

    if-ne v5, v7, :cond_14

    goto :goto_b

    :cond_14
    const/4 v4, 0x1

    goto :goto_c

    :cond_15
    :goto_b
    new-instance v5, LM2/s;

    const/4 v4, 0x1

    invoke-direct {v5, v2, v4}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v13, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_c
    check-cast v5, LK4/a;

    invoke-static {v3, v5, v13}, LM2/e;->d(LK4/a;LK4/a;Lv0/r;)LM2/L;

    move-result-object v5

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface/range {v23 .. v23}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v8, v19

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    and-int/lit8 v4, v16, 0x70

    move-object/from16 v27, v3

    const/16 v3, 0x20

    if-ne v4, v3, :cond_16

    const/4 v4, 0x1

    goto :goto_d

    :cond_16
    const/4 v4, 0x0

    :goto_d
    invoke-virtual {v13, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v3, v4

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_18

    if-ne v4, v7, :cond_17

    goto :goto_e

    :cond_17
    move-object/from16 v28, v2

    move-object/from16 v34, v5

    move-object v9, v7

    move/from16 v29, v21

    move-object/from16 v32, v22

    move-object/from16 v30, v25

    move/from16 v22, v26

    move-object/from16 v31, v27

    goto :goto_f

    :cond_18
    :goto_e
    new-instance v4, LM2/D;

    const/16 v18, 0x0

    move-object/from16 v28, v2

    move/from16 v3, v21

    move-object v2, v4

    move/from16 v29, v3

    move-object/from16 v30, v25

    move-object/from16 v31, v27

    move/from16 v3, p1

    move-object/from16 v33, v4

    move-object/from16 v32, v22

    const/16 v19, 0x1

    move-object/from16 v4, v28

    move-object/from16 v34, v5

    move/from16 v22, v26

    move-object/from16 v5, v23

    move-object v6, v0

    move-object v9, v7

    move-object/from16 v7, v18

    invoke-direct/range {v2 .. v7}, LM2/D;-><init>(ILR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    move-object/from16 v2, v33

    invoke-virtual {v13, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v2

    :goto_f
    check-cast v4, LK4/e;

    move-object/from16 v2, v31

    invoke-static {v2, v8, v4, v13}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    invoke-interface/range {v23 .. v23}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_10

    :cond_19
    const/4 v7, 0x0

    goto :goto_11

    :cond_1a
    :goto_10
    const/4 v7, 0x1

    :goto_11
    if-eqz v7, :cond_1b

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_12

    :cond_1b
    const/4 v0, 0x0

    :goto_12
    if-eqz v7, :cond_1c

    sget-object v2, LM2/I;->c:LR/i0;

    goto :goto_13

    :cond_1c
    sget-object v2, LM2/I;->d:LR/i0;

    :goto_13
    const-string v3, "pillGrow"

    const/16 v4, 0xc00

    invoke-static {v0, v2, v3, v13, v4}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v0

    invoke-interface/range {v23 .. v23}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-virtual/range {v24 .. v24}, Lv0/d0;->h()I

    move-result v2

    goto :goto_14

    :cond_1d
    move/from16 v2, p1

    :goto_14
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v9, :cond_1e

    new-instance v3, LN0/b;

    const-wide/16 v4, 0x0

    invoke-direct {v3, v4, v5}, LN0/b;-><init>(J)V

    invoke-static {v3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v3

    invoke-virtual {v13, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v3, Lv0/Y;

    const/high16 v4, 0x42740000    # 61.0f

    move/from16 v5, v29

    invoke-static {v15, v5, v4}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v4

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v9, :cond_1f

    new-instance v6, LI2/h;

    const/4 v7, 0x1

    invoke-direct {v6, v3, v7}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v13, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    check-cast v6, LK4/c;

    sget v7, LM2/r;->b:I

    const-string v7, "<this>"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "onChange"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, LF0/p;

    const/4 v8, 0x1

    invoke-direct {v7, v8, v6}, LF0/p;-><init>(ILK4/c;)V

    invoke-static {v4, v7}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v13, v10}, Lv0/r;->c(F)Z

    move-result v7

    move/from16 v8, v22

    invoke-virtual {v13, v8}, Lv0/r;->d(I)Z

    move-result v17

    or-int v7, v7, v17

    invoke-virtual {v13, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v7, v7, v17

    move/from16 v29, v5

    move-object/from16 v5, v28

    invoke-virtual {v13, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v7, v7, v17

    move-object/from16 v14, v32

    invoke-virtual {v13, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v7, v7, v17

    move-object/from16 v15, v30

    invoke-virtual {v13, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v7, v7, v17

    invoke-virtual {v13, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v7, v7, v17

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v7, :cond_20

    if-ne v1, v9, :cond_21

    :cond_20
    new-instance v1, LM2/H;

    move-object/from16 v17, v1

    move-object/from16 v18, v11

    move-object/from16 v19, v5

    move-object/from16 v20, v14

    move/from16 v21, v10

    move/from16 v22, v8

    move-object/from16 v25, v15

    move-object/from16 v26, v12

    invoke-direct/range {v17 .. v26}, LM2/H;-><init>(LL2/j;LR/c;LU4/w;FILv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    check-cast v1, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v4, v6, v1}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    sget-object v4, LH0/c;->I:LH0/h;

    const/4 v6, 0x0

    invoke-static {v4, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v7, v13, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v1, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v14, v13, Lv0/r;->S:Z

    if-eqz v14, :cond_22

    invoke-virtual {v13, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_15

    :cond_22
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_15
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v4, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v8, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v13, Lv0/r;->S:Z

    if-nez v8, :cond_23

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v8, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_24

    :cond_23
    invoke-static {v7, v13, v7, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_24
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v1, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v4, Le0/g;->a:Le0/f;

    const-wide v7, 0xff8e8e93L

    invoke-static {v7, v8}, LO0/q;->d(J)J

    move-result-wide v14

    sget-object v11, LN2/n;->j:Lv0/c0;

    invoke-virtual {v11}, Lv0/c0;->h()F

    move-result v11

    invoke-static {v14, v15, v11}, LO0/u;->b(JF)J

    move-result-wide v14

    sget-object v11, LH0/n;->a:LH0/n;

    invoke-virtual {v1}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v1

    shr-int/lit8 v16, v16, 0x9

    and-int/lit8 v20, v16, 0xe

    and-int/lit8 v21, v16, 0x70

    and-int/lit8 v19, v16, 0x7e

    const/16 v16, 0x0

    const/16 v17, 0x0

    move v6, v10

    move-object/from16 v10, p3

    move-object v7, v11

    const/4 v8, 0x2

    move-object/from16 v11, p4

    move-object/from16 v24, v12

    const/4 v8, 0x0

    move-object v12, v4

    move-object v4, v13

    move-wide v13, v14

    move-object v15, v1

    move-object/from16 v18, p6

    invoke-static/range {v10 .. v19}, LN2/c;->a(LN2/a;LD0/g;Le0/f;JLH0/q;FZLv0/r;I)V

    new-instance v1, LL2/l;

    const/4 v10, 0x1

    invoke-direct {v1, v5, v6, v10}, LL2/l;-><init>(LR/c;FI)V

    invoke-static {v7, v1}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/high16 v6, 0x42540000    # 53.0f

    const/high16 v7, 0x42c00000    # 96.0f

    invoke-static {v1, v7, v6}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v1

    new-instance v6, LM2/v;

    move-object/from16 v7, v34

    invoke-direct {v6, v0, v7, v8}, LM2/v;-><init>(Lv0/T0;LM2/L;I)V

    invoke-static {v1, v6}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v9, :cond_25

    new-instance v6, LE0/g;

    const/16 v10, 0xd

    invoke-direct {v6, v10}, LE0/g;-><init>(I)V

    invoke-virtual {v4, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_25
    check-cast v6, LK4/c;

    invoke-static {v1, v6}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    invoke-static {v1, v4, v8}, LY/l;->a(LH0/q;Lv0/r;I)V

    const v1, -0xabf673d

    invoke-virtual {v4, v1}, Lv0/r;->Z(I)V

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v10, v8

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_27

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    const/4 v11, 0x1

    add-int/lit8 v17, v10, 0x1

    if-ltz v10, :cond_26

    move-object v12, v6

    check-cast v12, Ljava/lang/String;

    invoke-interface/range {v24 .. v24}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    move-object v14, v6

    check-cast v14, LK4/c;

    const/16 v16, 0xc00

    const/4 v13, 0x0

    move v11, v2

    move-object/from16 v15, p6

    invoke-static/range {v10 .. v16}, LM2/I;->b(IILjava/lang/String;ZLK4/c;Lv0/r;I)V

    move/from16 v10, v17

    goto :goto_16

    :cond_26
    invoke-static {}, LP3/v5;->j()V

    const/4 v0, 0x0

    throw v0

    :cond_27
    invoke-virtual {v4, v8}, Lv0/r;->p(Z)V

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_28

    new-instance v1, LI2/f;

    const/4 v2, 0x2

    invoke-direct {v1, v3, v2}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v4, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    move-object v12, v1

    check-cast v12, LK4/a;

    const-wide v1, 0xff8e8e93L

    invoke-static {v1, v2}, LO0/q;->d(J)J

    move-result-wide v1

    sget-object v3, LN2/n;->j:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v1, v2, v3}, LO0/u;->b(JF)J

    move-result-wide v13

    invoke-virtual {v4, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_29

    if-ne v2, v9, :cond_2a

    :cond_29
    new-instance v2, LM2/s;

    const/4 v1, 0x2

    invoke-direct {v2, v5, v1}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2a
    move-object/from16 v16, v2

    check-cast v16, LK4/a;

    invoke-virtual {v4, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_2b

    if-ne v2, v9, :cond_2c

    :cond_2b
    new-instance v2, LA2/e;

    const/4 v1, 0x5

    invoke-direct {v2, v1, v7}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2c
    move-object/from16 v17, v2

    check-cast v17, LK4/a;

    invoke-virtual {v4, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_2d

    if-ne v2, v9, :cond_2e

    :cond_2d
    new-instance v2, LM2/x;

    invoke-direct {v2, v0, v8}, LM2/x;-><init>(Lv0/T0;I)V

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2e
    move-object/from16 v18, v2

    check-cast v18, LK4/a;

    new-instance v0, LE0/a;

    const/4 v2, 0x2

    move-object/from16 v1, p0

    invoke-direct {v0, v2, v1}, LE0/a;-><init>(ILjava/lang/Object;)V

    const v2, 0x276cd124

    invoke-static {v2, v0, v4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v19

    const v0, 0x6db0180

    or-int v0, v20, v0

    or-int v21, v0, v21

    const/16 v22, 0x180

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move/from16 v15, v29

    move-object/from16 v20, p6

    invoke-static/range {v10 .. v22}, LM2/r;->a(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;LD0/g;Lv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Lv0/r;->p(Z)V

    goto :goto_17

    :cond_2f
    move-object v4, v13

    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_17
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_30

    new-instance v9, LM2/y;

    move-object v0, v9

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LM2/y;-><init>(Ljava/util/List;ILK4/c;LN2/a;LD0/g;LH0/q;I)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_30
    return-void
.end method

.method public static final b(IILjava/lang/String;ZLK4/c;Lv0/r;I)V
    .locals 30

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v0, p2

    move/from16 v15, p3

    move-object/from16 v5, p4

    move-object/from16 v3, p5

    move/from16 v14, p6

    const v4, 0x73b3d93a

    invoke-virtual {v3, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v14, 0x6

    const/4 v12, 0x4

    if-nez v4, :cond_1

    invoke-virtual {v3, v1}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v12

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v14

    goto :goto_1

    :cond_1
    move v4, v14

    :goto_1
    and-int/lit8 v6, v14, 0x30

    if-nez v6, :cond_3

    invoke-virtual {v3, v2}, Lv0/r;->d(I)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v4, v6

    :cond_3
    and-int/lit16 v6, v14, 0x180

    const/16 v13, 0x100

    if-nez v6, :cond_5

    invoke-virtual {v3, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v6, v13

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v4, v6

    :cond_5
    and-int/lit16 v6, v14, 0xc00

    if-nez v6, :cond_7

    invoke-virtual {v3, v15}, Lv0/r;->g(Z)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x800

    goto :goto_4

    :cond_6
    const/16 v6, 0x400

    :goto_4
    or-int/2addr v4, v6

    :cond_7
    and-int/lit16 v6, v14, 0x6000

    const/16 v11, 0x4000

    if-nez v6, :cond_9

    invoke-virtual {v3, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    move v6, v11

    goto :goto_5

    :cond_8
    const/16 v6, 0x2000

    :goto_5
    or-int/2addr v4, v6

    :cond_9
    and-int/lit16 v6, v4, 0x2493

    const/16 v7, 0x2492

    if-eq v6, v7, :cond_a

    const/4 v6, 0x1

    goto :goto_6

    :cond_a
    const/4 v6, 0x0

    :goto_6
    and-int/lit8 v7, v4, 0x1

    invoke-virtual {v3, v7, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_15

    if-nez v15, :cond_c

    if-ne v1, v2, :cond_b

    goto :goto_7

    :cond_b
    sget-wide v6, LO2/a;->j:J

    goto :goto_8

    :cond_c
    :goto_7
    sget-wide v6, LO0/u;->c:J

    :goto_8
    const/high16 v8, 0x435c0000    # 220.0f

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v8, v9, v12}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v8

    const/16 v18, 0x1b0

    const-string v9, "segTint"

    const/4 v10, 0x0

    move-object/from16 v10, p5

    move v12, v11

    move/from16 v11, v18

    invoke-static/range {v6 .. v11}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v6

    sget-object v7, LH0/n;->a:LH0/n;

    int-to-float v8, v1

    const/high16 v9, 0x42c00000    # 96.0f

    mul-float/2addr v8, v9

    const/high16 v10, 0x40800000    # 4.0f

    add-float/2addr v8, v10

    invoke-static {v7, v8, v10}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v7

    const/high16 v8, 0x42540000    # 53.0f

    invoke-static {v7, v9, v8}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v7

    and-int/lit16 v8, v4, 0x380

    if-ne v8, v13, :cond_d

    const/4 v10, 0x1

    goto :goto_9

    :cond_d
    const/4 v10, 0x0

    :goto_9
    const v8, 0xe000

    and-int/2addr v8, v4

    if-ne v8, v12, :cond_e

    const/4 v8, 0x1

    goto :goto_a

    :cond_e
    const/4 v8, 0x0

    :goto_a
    or-int/2addr v8, v10

    and-int/lit8 v9, v4, 0xe

    const/4 v10, 0x4

    if-ne v9, v10, :cond_f

    const/4 v10, 0x1

    goto :goto_b

    :cond_f
    const/4 v10, 0x0

    :goto_b
    or-int/2addr v8, v10

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_10

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v9, v8, :cond_11

    :cond_10
    new-instance v9, LM2/t;

    const/4 v8, 0x0

    invoke-direct {v9, v0, v5, v1, v8}, LM2/t;-><init>(Ljava/lang/String;LK4/c;II)V

    invoke-virtual {v3, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v9, LK4/c;

    invoke-static {v7, v9}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v7

    sget-object v8, LH0/c;->M:LH0/h;

    const/4 v9, 0x0

    invoke-static {v8, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    iget-wide v9, v3, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v7, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v12, v3, Lv0/r;->S:Z

    if-eqz v12, :cond_12

    invoke-virtual {v3, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_12
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_c
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v8, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v10, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v3, Lv0/r;->S:Z

    if-nez v10, :cond_13

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_14

    :cond_13
    invoke-static {v9, v3, v9, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_14
    sget-object v8, Lg1/j;->d:Lg1/h;

    invoke-static {v8, v7, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v23, LO2/b;->g:Lr1/N;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LO0/u;

    iget-wide v12, v6, LO0/u;->a:J

    new-instance v6, LC1/k;

    const/4 v7, 0x3

    invoke-direct {v6, v7}, LC1/k;-><init>(I)V

    shr-int/lit8 v4, v4, 0x6

    and-int/lit8 v25, v4, 0xe

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v28, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const v26, 0x180d80

    const v27, 0xcdfa

    move-object/from16 v3, p2

    move-object/from16 v24, v6

    move-wide/from16 v5, v28

    move-object/from16 v15, v24

    move-object/from16 v24, p5

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v3, p5

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_15
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_16

    new-instance v8, LM2/u;

    move-object v0, v8

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LM2/u;-><init>(IILjava/lang/String;ZLK4/c;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_16
    return-void
.end method
