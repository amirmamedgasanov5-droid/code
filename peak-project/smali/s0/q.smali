.class public abstract Ls0/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LH0/q;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, LH0/n;->a:LH0/n;

    sget v1, Lu0/e;->a:F

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    sput-object v0, Ls0/q;->a:LH0/q;

    return-void
.end method

.method public static final a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;I)V
    .locals 16

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move-object/from16 v0, p5

    move/from16 v6, p6

    const v1, -0x7faffaf9

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v6, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x4

    goto :goto_0

    :cond_0
    const/4 v7, 0x2

    :goto_0
    or-int/2addr v7, v6

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v7, v6

    :goto_1
    and-int/lit8 v8, v6, 0x30

    const/16 v9, 0x20

    if-nez v8, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move v8, v9

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v7, v8

    :cond_3
    and-int/lit16 v8, v6, 0x180

    if-nez v8, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v7, v8

    :cond_5
    and-int/lit16 v8, v6, 0xc00

    const/16 v10, 0x800

    if-nez v8, :cond_7

    invoke-virtual {v0, v4, v5}, Lv0/r;->e(J)Z

    move-result v8

    if-eqz v8, :cond_6

    move v8, v10

    goto :goto_4

    :cond_6
    const/16 v8, 0x400

    :goto_4
    or-int/2addr v7, v8

    :cond_7
    and-int/lit16 v8, v7, 0x493

    const/16 v11, 0x492

    if-ne v8, v11, :cond_9

    invoke-virtual/range {p5 .. p5}, Lv0/r;->D()Z

    move-result v8

    if-nez v8, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    goto/16 :goto_d

    :cond_9
    :goto_5
    invoke-virtual/range {p5 .. p5}, Lv0/r;->W()V

    and-int/lit8 v8, v6, 0x1

    if-eqz v8, :cond_b

    invoke-virtual/range {p5 .. p5}, Lv0/r;->A()Z

    move-result v8

    if-eqz v8, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :cond_b
    :goto_6
    invoke-virtual/range {p5 .. p5}, Lv0/r;->q()V

    and-int/lit16 v8, v7, 0x1c00

    xor-int/lit16 v8, v8, 0xc00

    const/4 v11, 0x1

    if-le v8, v10, :cond_c

    invoke-virtual {v0, v4, v5}, Lv0/r;->e(J)Z

    move-result v8

    if-nez v8, :cond_d

    :cond_c
    and-int/lit16 v8, v7, 0xc00

    if-ne v8, v10, :cond_e

    :cond_d
    move v8, v11

    goto :goto_7

    :cond_e
    const/4 v8, 0x0

    :goto_7
    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-nez v8, :cond_f

    if-ne v10, v12, :cond_11

    :cond_f
    sget-wide v14, LO0/u;->g:J

    invoke-static {v4, v5, v14, v15}, LO0/u;->c(JJ)Z

    move-result v8

    if-eqz v8, :cond_10

    const/4 v8, 0x0

    :goto_8
    move-object v10, v8

    goto :goto_9

    :cond_10
    new-instance v8, LO0/n;

    const/4 v10, 0x5

    invoke-direct {v8, v10, v4, v5}, LO0/n;-><init>(IJ)V

    goto :goto_8

    :goto_9
    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    move-object v13, v10

    check-cast v13, LO0/n;

    const v8, -0x7fd87200

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    sget-object v8, LH0/n;->a:LH0/n;

    if-eqz v2, :cond_15

    and-int/lit8 v7, v7, 0x70

    if-ne v7, v9, :cond_12

    goto :goto_a

    :cond_12
    const/4 v11, 0x0

    :goto_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v11, :cond_13

    if-ne v7, v12, :cond_14

    :cond_13
    new-instance v7, Lo1/m;

    const/4 v9, 0x1

    invoke-direct {v7, v9, v2}, Lo1/m;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v7, LK4/c;

    invoke-static {v8, v7}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v7

    move-object v14, v7

    :goto_b
    const/4 v7, 0x0

    goto :goto_c

    :cond_15
    move-object v14, v8

    goto :goto_b

    :goto_c
    invoke-virtual {v0, v7}, Lv0/r;->p(Z)V

    invoke-virtual/range {p0 .. p0}, LT0/b;->d()J

    move-result-wide v9

    const-wide v11, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-static {v9, v10, v11, v12}, LN0/e;->a(JJ)Z

    move-result v7

    if-nez v7, :cond_16

    invoke-virtual/range {p0 .. p0}, LT0/b;->d()J

    move-result-wide v9

    invoke-static {v9, v10}, LN0/e;->d(J)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-static {v9, v10}, LN0/e;->b(J)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v7

    if-eqz v7, :cond_17

    :cond_16
    sget-object v8, Ls0/q;->a:LH0/q;

    :cond_17
    invoke-interface {v3, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v7

    sget-object v10, Le1/i;->b:Le1/S;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v15, 0x16

    move-object/from16 v8, p0

    move-object v12, v13

    move v13, v15

    invoke-static/range {v7 .. v13}, Landroidx/compose/ui/draw/a;->d(LH0/q;LT0/b;LH0/d;Le1/S;FLO0/n;I)LH0/q;

    move-result-object v7

    invoke-interface {v7, v14}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v7

    const/4 v8, 0x0

    invoke-static {v7, v0, v8}, LY/l;->a(LH0/q;Lv0/r;I)V

    :goto_d
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_18

    new-instance v8, Ls0/p;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Ls0/p;-><init>(LT0/b;Ljava/lang/String;LH0/q;JI)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_18
    return-void
.end method
