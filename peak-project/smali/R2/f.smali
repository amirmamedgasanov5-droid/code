.class public abstract LR2/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LP4/e;

.field public static final b:LP4/e;

.field public static final c:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, LP4/e;

    const/16 v1, 0xa

    const/16 v2, 0x64

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, LP4/c;-><init>(III)V

    sput-object v0, LR2/f;->a:LP4/e;

    new-instance v0, LP4/e;

    const/4 v1, 0x7

    invoke-direct {v0, v3, v1, v3}, LP4/c;-><init>(III)V

    sput-object v0, LR2/f;->b:LP4/e;

    const/16 v0, 0x30

    int-to-float v0, v0

    sput v0, LR2/f;->c:F

    return-void
.end method

.method public static final a(ILK4/c;LK4/a;Lv0/r;I)V
    .locals 7

    const-string v0, "onAgeChange"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onNext"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x470929ea

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->d(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v1, p4, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p4, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    const/4 v3, 0x1

    if-eq v1, v2, :cond_6

    move v1, v3

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/2addr v0, v3

    invoke-virtual {p3, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, LR2/c;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, LR2/c;-><init>(ILK4/c;LK4/a;I)V

    const v1, 0x4342c6ea

    invoke-static {v1, v0, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    invoke-static {v1, v0, p3, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_5

    :cond_7
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_8

    new-instance v6, LR2/d;

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LR2/d;-><init>(ILK4/c;LK4/a;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final b(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;Lv0/r;II)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v14, p4

    move-object/from16 v0, p10

    move/from16 v15, p11

    const/16 v3, 0x20

    const/16 v4, 0x10

    const-string v5, "$this$BottomButton"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "onClick"

    invoke-static {v14, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v5, -0x29ac0743

    invoke-virtual {v0, v5}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v5, v15, 0x6

    if-nez v5, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v15

    goto :goto_1

    :cond_1
    move v5, v15

    :goto_1
    and-int/lit8 v6, v15, 0x30

    move-object/from16 v13, p1

    if-nez v6, :cond_3

    invoke-virtual {v0, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, v3

    goto :goto_2

    :cond_2
    move v6, v4

    :goto_2
    or-int/2addr v5, v6

    :cond_3
    and-int/lit16 v6, v15, 0x180

    move/from16 v12, p2

    if-nez v6, :cond_5

    invoke-virtual {v0, v12}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v5, v6

    :cond_5
    and-int/lit16 v6, v15, 0xc00

    if-nez v6, :cond_7

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    invoke-virtual {v0, v6}, Lv0/r;->d(I)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x800

    goto :goto_4

    :cond_6
    const/16 v6, 0x400

    :goto_4
    or-int/2addr v5, v6

    :cond_7
    and-int/lit16 v6, v15, 0x6000

    if-nez v6, :cond_9

    invoke-virtual {v0, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    const/16 v6, 0x4000

    goto :goto_5

    :cond_8
    const/16 v6, 0x2000

    :goto_5
    or-int/2addr v5, v6

    :cond_9
    and-int/lit8 v6, p12, 0x10

    const/high16 v7, 0x30000

    if-eqz v6, :cond_b

    or-int/2addr v5, v7

    :cond_a
    move-wide/from16 v7, p5

    goto :goto_7

    :cond_b
    and-int/2addr v7, v15

    if-nez v7, :cond_a

    move-wide/from16 v7, p5

    invoke-virtual {v0, v7, v8}, Lv0/r;->e(J)Z

    move-result v9

    if-eqz v9, :cond_c

    const/high16 v9, 0x20000

    goto :goto_6

    :cond_c
    const/high16 v9, 0x10000

    :goto_6
    or-int/2addr v5, v9

    :goto_7
    and-int/lit8 v3, p12, 0x20

    const/high16 v9, 0x180000

    if-eqz v3, :cond_e

    or-int/2addr v5, v9

    :cond_d
    move-wide/from16 v9, p7

    goto :goto_9

    :cond_e
    and-int/2addr v9, v15

    if-nez v9, :cond_d

    move-wide/from16 v9, p7

    invoke-virtual {v0, v9, v10}, Lv0/r;->e(J)Z

    move-result v11

    if-eqz v11, :cond_f

    const/high16 v11, 0x100000

    goto :goto_8

    :cond_f
    const/high16 v11, 0x80000

    :goto_8
    or-int/2addr v5, v11

    :goto_9
    and-int/lit8 v11, p12, 0x40

    const/high16 v16, 0xc00000

    if-eqz v11, :cond_10

    or-int v5, v5, v16

    move-object/from16 v4, p9

    goto :goto_b

    :cond_10
    and-int v16, v15, v16

    move-object/from16 v4, p9

    if-nez v16, :cond_12

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_11

    const/high16 v17, 0x800000

    goto :goto_a

    :cond_11
    const/high16 v17, 0x400000

    :goto_a
    or-int v5, v5, v17

    :cond_12
    :goto_b
    const v17, 0x492493

    and-int v2, v5, v17

    const v4, 0x492492

    if-eq v2, v4, :cond_13

    const/4 v2, 0x1

    :goto_c
    const/4 v4, 0x1

    goto :goto_d

    :cond_13
    const/4 v2, 0x0

    goto :goto_c

    :goto_d
    and-int/2addr v4, v5

    invoke-virtual {v0, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_18

    if-eqz v6, :cond_14

    sget-wide v6, LO2/a;->g:J

    move-wide/from16 v17, v6

    goto :goto_e

    :cond_14
    move-wide/from16 v17, v7

    :goto_e
    if-eqz v3, :cond_15

    sget-wide v2, LO2/a;->h:J

    move-wide/from16 v19, v2

    goto :goto_f

    :cond_15
    move-wide/from16 v19, v9

    :goto_f
    if-eqz v11, :cond_17

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_16

    new-instance v2, LB2/a;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, LB2/a;-><init>(I)V

    invoke-virtual {v0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v2, LK4/a;

    move-object/from16 v21, v2

    goto :goto_10

    :cond_17
    move-object/from16 v21, p9

    :goto_10
    sget-object v2, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static/range {p10 .. p10}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object v2

    iget-object v2, v2, LY/q0;->e:LY/a;

    invoke-static {v2, v0}, LY/c;->e(LY/a;Lv0/r;)LY/S;

    move-result-object v2

    invoke-virtual {v2}, LY/S;->c()F

    move-result v2

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v4, LH0/c;->P:LH0/h;

    invoke-virtual {v1, v3, v4}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v6

    const/16 v3, 0x10

    int-to-float v9, v3

    const/16 v3, 0x25

    int-to-float v3, v3

    new-instance v4, LD1/f;

    invoke-direct {v4, v3}, LD1/f;-><init>(F)V

    const/16 v3, 0x8

    int-to-float v3, v3

    add-float/2addr v2, v3

    new-instance v3, LD1/f;

    invoke-direct {v3, v2}, LD1/f;-><init>(F)V

    invoke-static {v4, v3}, LO3/l;->c(LD1/f;LD1/f;)Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, LD1/f;

    const/4 v8, 0x0

    iget v10, v2, LD1/f;->I:F

    const/4 v11, 0x2

    move v7, v9

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    shr-int/lit8 v2, v5, 0x3

    and-int/lit8 v2, v2, 0x7e

    shr-int/lit8 v3, v5, 0x6

    and-int/lit16 v3, v3, 0x380

    or-int/2addr v2, v3

    const v3, 0xe000

    shl-int/lit8 v4, v5, 0x3

    and-int/2addr v3, v4

    or-int/2addr v2, v3

    const/high16 v3, 0x70000

    and-int/2addr v3, v5

    or-int/2addr v2, v3

    const/high16 v3, 0x380000

    and-int/2addr v3, v5

    or-int/2addr v2, v3

    const/high16 v3, 0x1c00000

    and-int/2addr v3, v5

    or-int v16, v2, v3

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p4

    move-object v5, v6

    move-object/from16 v6, p3

    move-wide/from16 v7, v17

    move-wide/from16 v9, v19

    move-object/from16 v11, v21

    move-object/from16 v12, p10

    move/from16 v13, v16

    invoke-static/range {v2 .. v13}, LM2/e;->a(Ljava/lang/String;FLK4/a;LH0/q;LL2/g;JJLK4/a;Lv0/r;I)V

    move-wide/from16 v6, v17

    move-wide/from16 v8, v19

    move-object/from16 v10, v21

    goto :goto_11

    :cond_18
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    move-wide v6, v7

    move-wide v8, v9

    move-object/from16 v10, p9

    :goto_11
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v13

    if-eqz v13, :cond_19

    new-instance v12, LR2/e;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v11, p11

    move-object v14, v12

    move/from16 v12, p12

    invoke-direct/range {v0 .. v12}, LR2/e;-><init>(LL2/f;Ljava/lang/String;FLL2/g;LK4/a;JJLK4/a;II)V

    iput-object v14, v13, Lv0/p0;->d:LK4/e;

    :cond_19
    return-void
.end method

.method public static final c(ILK4/c;LK4/a;Lv0/r;I)V
    .locals 7

    const-string v0, "onWorkoutsChange"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDone"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x27040dd7

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->d(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v1, p4, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p4, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    const/4 v3, 0x1

    if-eq v1, v2, :cond_6

    move v1, v3

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/2addr v0, v3

    invoke-virtual {p3, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, LR2/c;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, LR2/c;-><init>(ILK4/c;LK4/a;I)V

    const v1, -0x5969a2b

    invoke-static {v1, v0, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    invoke-static {v1, v0, p3, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_5

    :cond_7
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_8

    new-instance v6, LR2/d;

    const/4 v5, 0x1

    move-object v0, v6

    move v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LR2/d;-><init>(ILK4/c;LK4/a;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method
