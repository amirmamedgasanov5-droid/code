.class public abstract LX2/A1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, LX2/t0;

    const-string v1, "add an exercise"

    const-string v2, "tap + and search the library, or type your own."

    invoke-direct {v0, v1, v2}, LX2/t0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, LX2/t0;

    const-string v2, "change weight and reps"

    const-string v3, "drag a number up or down, or tap it and type."

    invoke-direct {v1, v2, v3}, LX2/t0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, LX2/t0;

    const-string v3, "delete a set"

    const-string v4, "swipe it to the left. you can undo it right after."

    invoke-direct {v2, v3, v4}, LX2/t0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, LX2/t0;

    const-string v4, "finish"

    const-string v5, "press and hold the timers. while a workout runs, the + in the tab bar shows its time."

    invoke-direct {v3, v4, v5}, LX2/t0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array {v0, v1, v2, v3}, [LX2/t0;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LX2/A1;->a:Ljava/util/List;

    return-void
.end method

.method public static final a(FLv0/r;I)V
    .locals 16

    move/from16 v0, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    const v1, -0x4aba45b1

    invoke-virtual {v9, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v10, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v9, v0}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v10

    goto :goto_1

    :cond_1
    move v1, v10

    :goto_1
    and-int/lit8 v3, v1, 0x3

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eq v3, v2, :cond_2

    move v2, v12

    goto :goto_2

    :cond_2
    move v2, v11

    :goto_2
    and-int/2addr v1, v12

    invoke-virtual {v9, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_d

    const v1, 0x3ec28f5c    # 0.38f

    const v2, 0x3eeb851f    # 0.46f

    invoke-static {v0, v1, v2}, LX2/A1;->h(FFF)F

    move-result v2

    const v3, 0x3f051eb8    # 0.52f

    const v4, 0x3f1eb852    # 0.62f

    invoke-static {v0, v3, v4}, LX2/A1;->h(FFF)F

    move-result v3

    sub-float v13, v2, v3

    const v2, 0x3ed70a3d    # 0.42f

    const v3, 0x3f59999a    # 0.85f

    invoke-static {v0, v2, v3}, LX2/A1;->h(FFF)F

    move-result v2

    const v3, 0x3d23d70a    # 0.04f

    invoke-static {v0, v3, v1}, LX2/A1;->h(FFF)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v14, v3, v1

    sget-object v15, LH0/n;->a:LH0/n;

    const/16 v1, 0x96

    int-to-float v1, v1

    invoke-static {v15, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->M:LH0/h;

    invoke-static {v4, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v9, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v3, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v12, v9, Lv0/r;->S:Z

    if-eqz v12, :cond_3

    invoke-virtual {v9, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v5, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v9, Lv0/r;->S:Z

    if-nez v11, :cond_4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v11, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    invoke-static {v6, v9, v6, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v15, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-virtual {v9, v2}, Lv0/r;->c(F)Z

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_6

    if-ne v6, v11, :cond_7

    :cond_6
    new-instance v6, LX2/u0;

    const/4 v3, 0x2

    invoke-direct {v6, v3, v2}, LX2/u0;-><init>(IF)V

    invoke-virtual {v9, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v6, LK4/c;

    invoke-static {v1, v6}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v9, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/16 v1, 0x38

    int-to-float v1, v1

    invoke-static {v15, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-virtual {v9, v13}, Lv0/r;->c(F)Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_8

    if-ne v3, v11, :cond_9

    :cond_8
    new-instance v3, LX2/u0;

    const/4 v2, 0x3

    invoke-direct {v3, v2, v13}, LX2/u0;-><init>(IF)V

    invoke-virtual {v9, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v3, LK4/c;

    invoke-static {v1, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    sget-object v2, Le0/g;->a:Le0/f;

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v2, LO2/a;->f:J

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v1, v2, v3, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v4, v2}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v10, v9, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v6, v9, Lv0/r;->S:Z

    if-eqz v6, :cond_a

    invoke-virtual {v9, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_a
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_4
    invoke-static {v12, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v4, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v9, Lv0/r;->S:Z

    if-nez v3, :cond_b

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    :cond_b
    invoke-static {v2, v9, v2, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    invoke-static {v0, v1, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v0, 0x7f07007a

    const/4 v1, 0x0

    invoke-static {v0, v9, v1}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v0

    sget-wide v4, LO0/u;->c:J

    const/16 v1, 0x18

    int-to-float v1, v1

    invoke-static {v15, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v3

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/16 v7, 0xdb0

    move-object v1, v0

    move-object/from16 v6, p1

    invoke-static/range {v1 .. v8}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lv0/r;->p(Z)V

    invoke-static/range {p0 .. p0}, LX2/A1;->g(F)F

    move-result v0

    const/16 v1, 0x2e

    int-to-float v1, v1

    mul-float/2addr v1, v14

    const/16 v2, 0x36

    int-to-float v2, v2

    mul-float/2addr v2, v14

    invoke-static {v15, v1, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v13, v1, v9, v2}, LX2/A1;->e(FFLH0/q;Lv0/r;I)V

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_d
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_e

    new-instance v1, LX2/w1;

    const/4 v2, 0x1

    move/from16 v3, p0

    move/from16 v4, p2

    invoke-direct {v1, v3, v4, v2}, LX2/w1;-><init>(FII)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final b(FLv0/r;I)V
    .locals 34

    move/from16 v0, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    const v1, 0x5b1c859b

    invoke-virtual {v3, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v4, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v3, v0}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v4

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    and-int/lit8 v5, v1, 0x3

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-eq v5, v2, :cond_2

    move v5, v15

    goto :goto_2

    :cond_2
    move v5, v14

    :goto_2
    and-int/2addr v1, v15

    invoke-virtual {v3, v1, v5}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_c

    const v1, 0x3e3851ec    # 0.18f

    const v5, 0x3ed70a3d    # 0.42f

    invoke-static {v0, v1, v5}, LX2/A1;->h(FFF)F

    move-result v1

    const v5, 0x3f428f5c    # 0.76f

    const v6, 0x3f70a3d7    # 0.94f

    invoke-static {v0, v5, v6}, LX2/A1;->h(FFF)F

    move-result v5

    sub-float v13, v1, v5

    sget-object v12, LH0/n;->a:LH0/n;

    const/16 v1, 0x104

    int-to-float v1, v1

    const/16 v5, 0x3c

    int-to-float v5, v5

    invoke-static {v12, v1, v5}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v1

    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v1, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-object v5, LH0/c;->L:LH0/h;

    invoke-static {v5, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v3, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v8, v3, Lv0/r;->S:Z

    if-eqz v8, :cond_3

    invoke-virtual {v3, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v7, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v3, Lv0/r;->S:Z

    if-nez v5, :cond_4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    :cond_4
    invoke-static {v6, v3, v6, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v1, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v1, 0x46

    int-to-float v1, v1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xe

    move-object v5, v12

    move v6, v1

    move-object v14, v7

    move/from16 v7, v18

    move-object v15, v8

    move/from16 v8, v16

    move-object/from16 v26, v9

    move/from16 v9, v17

    move-object/from16 v27, v10

    move/from16 v10, v19

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    const/16 v6, -0x30

    int-to-float v6, v6

    mul-float/2addr v6, v13

    const/4 v10, 0x0

    invoke-static {v6, v10, v2, v5}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    sget-object v5, LH0/c;->S:LH0/g;

    sget-object v6, LY/i;->a:LY/b;

    const/16 v7, 0x30

    invoke-static {v6, v5, v3, v7}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v5

    iget-wide v6, v3, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v8, v3, Lv0/r;->S:Z

    if-eqz v8, :cond_6

    invoke-virtual {v3, v11}, Lv0/r;->k(LK4/a;)V

    :goto_4
    move-object/from16 v8, v27

    goto :goto_5

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_4

    :goto_5
    invoke-static {v8, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v5, v26

    invoke-static {v5, v7, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v3, Lv0/r;->S:Z

    if-nez v5, :cond_7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    :cond_7
    invoke-static {v6, v3, v6, v15}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    invoke-static {v14, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v26, LO2/b;->b:Lr1/N;

    sget-wide v27, LO2/a;->j:J

    const/16 v2, 0x24

    int-to-float v2, v2

    invoke-static {v12, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v20, 0x0

    const/16 v23, 0x1b6

    const-string v5, "2 "

    move/from16 v29, v1

    move-object v1, v5

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v14, 0x0

    move/from16 v30, v10

    move-wide v10, v14

    const/4 v14, 0x0

    move-object v15, v12

    move-object v12, v14

    move/from16 v31, v13

    move-object v13, v14

    const-wide/16 v16, 0x0

    move-object/from16 v32, v15

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfff8

    move-wide/from16 v3, v27

    move-object/from16 v21, v26

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-wide v3, LO0/u;->c:J

    const/16 v20, 0x0

    const/16 v23, 0x186

    const-string v1, "20 \u00d7 10"

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-object/from16 v21, v26

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v1, 0x8

    int-to-float v1, v1

    move-object/from16 v3, v32

    invoke-static {v3, v1}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    move-object/from16 v4, p1

    invoke-static {v1, v4}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v21, LO2/b;->f:Lr1/N;

    sget-wide v26, LO2/a;->d:J

    move/from16 v14, v31

    invoke-virtual {v4, v14}, Lv0/r;->c(F)Z

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_9

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v2, v1, :cond_a

    :cond_9
    new-instance v2, LX2/u0;

    const/4 v1, 0x4

    invoke-direct {v2, v1, v14}, LX2/u0;-><init>(IF)V

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v2, LK4/c;

    invoke-static {v3, v2}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    const/16 v20, 0x0

    const/16 v23, 0x186

    const-string v1, "delete"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move/from16 v28, v14

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfff8

    move-object/from16 v33, v3

    move-wide/from16 v3, v26

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-static/range {p0 .. p0}, LX2/A1;->g(F)F

    move-result v3

    invoke-static/range {v28 .. v28}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3ca3d70a    # 0.02f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_b

    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_b
    move/from16 v10, v30

    :goto_6
    const/16 v4, 0xbe

    int-to-float v4, v4

    mul-float v5, v29, v28

    sub-float/2addr v4, v5

    const/16 v5, 0xe

    int-to-float v5, v5

    move-object/from16 v6, v33

    invoke-static {v6, v4, v5}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v3, v10, v4, v1, v5}, LX2/A1;->e(FFLH0/q;Lv0/r;I)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_c
    move-object v1, v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_d

    new-instance v2, LX2/w1;

    const/4 v3, 0x3

    move/from16 v4, p2

    invoke-direct {v2, v0, v4, v3}, LX2/w1;-><init>(FII)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final c(FLv0/r;I)V
    .locals 16

    move/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const v1, -0x2779677d

    invoke-virtual {v8, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v9, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v8, v0}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v9

    goto :goto_1

    :cond_1
    move v1, v9

    :goto_1
    and-int/lit8 v3, v1, 0x3

    const/4 v4, 0x0

    const/4 v10, 0x1

    if-eq v3, v2, :cond_2

    move v2, v10

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_2
    and-int/2addr v1, v10

    invoke-virtual {v8, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_8

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_3

    const v1, 0x3f6147ae    # 0.88f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_3

    move v11, v10

    goto :goto_3

    :cond_3
    move v11, v4

    :goto_3
    const v1, 0x3e8f5c29    # 0.28f

    sub-float v1, v0, v1

    const v2, 0x3f051eb8    # 0.52f

    div-float/2addr v1, v2

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v1, v12, v13}, LO3/y3;->d(FFF)F

    move-result v1

    sget-object v14, LH0/n;->a:LH0/n;

    const/16 v2, 0xc8

    int-to-float v2, v2

    const/16 v3, 0x5a

    int-to-float v3, v3

    invoke-static {v14, v2, v3}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->M:LH0/h;

    invoke-static {v3, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v5, v8, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v15, v8, Lv0/r;->S:Z

    if-eqz v15, :cond_4

    invoke-virtual {v8, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_4
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_4
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v3, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v6, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v8, Lv0/r;->S:Z

    if-nez v6, :cond_5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    :cond_5
    invoke-static {v5, v8, v5, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_6
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/16 v3, 0xdc

    const/4 v5, 0x0

    const/4 v6, 0x6

    invoke-static {v3, v4, v5, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    new-instance v4, LV2/j0;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v1}, LV2/j0;-><init>(IF)V

    const v1, 0x51ffc81e

    invoke-static {v1, v4, v8}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    const/4 v4, 0x0

    const-string v6, "demoFinish"

    const/16 v7, 0x6d80

    move-object v1, v2

    move-object v2, v4

    move-object v4, v6

    move-object/from16 v6, p1

    invoke-static/range {v1 .. v7}, LO3/z3;->b(Ljava/lang/Object;LH0/q;LR/z;Ljava/lang/String;LD0/g;Lv0/r;I)V

    invoke-static/range {p0 .. p0}, LX2/A1;->g(F)F

    move-result v1

    if-eqz v11, :cond_7

    move v12, v13

    :cond_7
    const/16 v2, -0x12

    int-to-float v2, v2

    const/16 v3, 0x22

    int-to-float v3, v3

    invoke-static {v14, v2, v3}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v3, 0x180

    invoke-static {v1, v12, v2, v8, v3}, LX2/A1;->e(FFLH0/q;Lv0/r;I)V

    invoke-virtual {v8, v10}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_9

    new-instance v2, LX2/w1;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v9, v3}, LX2/w1;-><init>(FII)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method

.method public static final d(FLv0/r;I)V
    .locals 37

    move/from16 v0, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    const v1, -0x5a3dfb0e

    invoke-virtual {v14, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v15, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v14, v0}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v15

    goto :goto_1

    :cond_1
    move v1, v15

    :goto_1
    and-int/lit8 v3, v1, 0x3

    const/4 v13, 0x0

    const/4 v12, 0x1

    if-eq v3, v2, :cond_2

    move v2, v12

    goto :goto_2

    :cond_2
    move v2, v13

    :goto_2
    and-int/2addr v1, v12

    invoke-virtual {v14, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_d

    const v1, 0x3e3851ec    # 0.18f

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v0, v1, v2}, LX2/A1;->h(FFF)F

    move-result v7

    const v1, 0x3f147ae1    # 0.58f

    const v2, 0x3f5c28f6    # 0.86f

    invoke-static {v0, v1, v2}, LX2/A1;->h(FFF)F

    move-result v8

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v2, v7, v1

    const/high16 v3, 0x41a00000    # 20.0f

    add-float/2addr v2, v3

    mul-float/2addr v1, v8

    sub-float v26, v2, v1

    const v1, 0x3e0f5c29    # 0.14f

    cmpg-float v1, v1, v0

    if-gtz v1, :cond_3

    const v1, 0x3f6147ae    # 0.88f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_3

    move/from16 v27, v12

    goto :goto_3

    :cond_3
    move/from16 v27, v13

    :goto_3
    if-eqz v27, :cond_4

    sget-wide v1, LO2/a;->g:J

    goto :goto_4

    :cond_4
    sget-wide v1, LO0/u;->c:J

    :goto_4
    const/16 v3, 0xc8

    const/4 v4, 0x0

    const/4 v10, 0x6

    invoke-static {v3, v13, v4, v10}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    const/16 v6, 0x1b0

    const-string v4, "demoSpin"

    move-object/from16 v5, p1

    invoke-static/range {v1 .. v6}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v28

    const/high16 v1, -0x3ea00000    # -14.0f

    mul-float/2addr v7, v1

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v8, v1

    add-float v29, v8, v7

    sget-object v1, LH0/c;->S:LH0/g;

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v2, LY/i;->a:LY/b;

    const/16 v4, 0x30

    invoke-static {v2, v1, v14, v4}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v4, v14, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v3, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v6, v14, Lv0/r;->S:Z

    if-eqz v6, :cond_5

    invoke-virtual {v14, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_5
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_5
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v1, v14, Lv0/r;->S:Z

    if-nez v1, :cond_6

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    :cond_6
    invoke-static {v2, v14, v2, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v5, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v30, LO2/b;->b:Lr1/N;

    sget-wide v21, LO2/a;->j:J

    const/16 v1, 0x24

    int-to-float v1, v1

    invoke-static {v3, v1}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v20, 0x0

    const/16 v23, 0x1b6

    const-string v1, "1 "

    const-wide/16 v5, 0x0

    const/16 v16, 0x0

    move-object/from16 v31, v7

    move-object/from16 v7, v16

    move-object/from16 v32, v8

    move-object/from16 v8, v16

    move-object/from16 v33, v9

    move-object/from16 v9, v16

    const-wide/16 v16, 0x0

    move-object/from16 v34, v11

    move-wide/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v12, v16

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfff8

    move-object/from16 v35, v3

    move-object/from16 v36, v4

    move-wide/from16 v3, v21

    move-object/from16 v21, v30

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v1, LH0/c;->M:LH0/h;

    const/4 v9, 0x0

    invoke-static {v1, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    move-object/from16 v14, p1

    iget-wide v2, v14, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    move-object/from16 v10, v35

    invoke-static {v10, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v5, v14, Lv0/r;->S:Z

    if-eqz v5, :cond_8

    move-object/from16 v5, v34

    invoke-virtual {v14, v5}, Lv0/r;->k(LK4/a;)V

    :goto_6
    move-object/from16 v5, v33

    goto :goto_7

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_6

    :goto_7
    invoke-static {v5, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v1, v32

    invoke-static {v1, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v14, Lv0/r;->S:Z

    if-nez v1, :cond_9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    :cond_9
    move-object/from16 v1, v36

    goto :goto_9

    :cond_a
    :goto_8
    move-object/from16 v1, v31

    goto :goto_a

    :goto_9
    invoke-static {v2, v14, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_8

    :goto_a
    invoke-static {v1, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_b

    sget-object v1, LX2/y1;->I:LX2/y1;

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object v4, v1

    check-cast v4, LK4/c;

    invoke-interface/range {v28 .. v28}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/u;

    iget-wide v5, v1, LO0/u;->a:J

    const/4 v2, 0x0

    const/high16 v3, 0x43fa0000    # 500.0f

    const/16 v8, 0x6db0

    move/from16 v1, v26

    move-object/from16 v7, p1

    invoke-static/range {v1 .. v8}, LX2/s0;->a(FFFLK4/c;JLv0/r;I)V

    invoke-static/range {p0 .. p0}, LX2/A1;->g(F)F

    move-result v1

    if-eqz v27, :cond_c

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_b
    const/4 v3, 0x6

    goto :goto_c

    :cond_c
    const/4 v2, 0x0

    goto :goto_b

    :goto_c
    int-to-float v3, v3

    const/16 v4, 0x18

    int-to-float v4, v4

    add-float v4, v4, v29

    invoke-static {v10, v3, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    invoke-static {v1, v2, v3, v14, v9}, LX2/A1;->e(FFLH0/q;Lv0/r;I)V

    const/4 v3, 0x1

    invoke-virtual {v14, v3}, Lv0/r;->p(Z)V

    sget-wide v21, LO0/u;->c:J

    const/16 v20, 0x0

    const/16 v23, 0x186

    const-string v1, " \u00d7 10"

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move-object v4, v14

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-wide/from16 v3, v21

    move-object/from16 v21, v30

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_d
    move-object v1, v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_e

    new-instance v2, LX2/w1;

    const/4 v3, 0x2

    move/from16 v4, p2

    invoke-direct {v2, v0, v4, v3}, LX2/w1;-><init>(FII)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final e(FFLH0/q;Lv0/r;I)V
    .locals 9

    const v0, 0x4d4fa5b3    # 2.1773394E8f

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->c(F)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v2, p4, 0x30

    const/16 v3, 0x20

    if-nez v2, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->c(F)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, p4, 0x180

    if-nez v2, :cond_5

    invoke-virtual {p3, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit16 v2, v0, 0x93

    const/4 v4, 0x1

    const/16 v5, 0x92

    const/4 v6, 0x0

    if-eq v2, v5, :cond_6

    move v2, v4

    goto :goto_4

    :cond_6
    move v2, v6

    :goto_4
    and-int/lit8 v5, v0, 0x1

    invoke-virtual {p3, v5, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_b

    const/16 v2, 0x1e

    int-to-float v2, v2

    invoke-static {p2, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v2

    and-int/lit8 v5, v0, 0xe

    if-ne v5, v1, :cond_7

    move v1, v4

    goto :goto_5

    :cond_7
    move v1, v6

    :goto_5
    and-int/lit8 v0, v0, 0x70

    if-ne v0, v3, :cond_8

    move v0, v4

    goto :goto_6

    :cond_8
    move v0, v6

    :goto_6
    or-int/2addr v0, v1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_9

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_a

    :cond_9
    new-instance v1, LX2/Z;

    const/4 v0, 0x1

    invoke-direct {v1, p0, p1, v0}, LX2/Z;-><init>(FFI)V

    invoke-virtual {p3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v1, LK4/c;

    invoke-static {v2, v1}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    sget-object v1, Le0/g;->a:Le0/f;

    invoke-static {v0, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    sget-wide v2, LO0/u;->c:J

    const v5, 0x3da3d70a    # 0.08f

    mul-float/2addr v5, p1

    const v7, 0x3e23d70a    # 0.16f

    add-float/2addr v5, v7

    invoke-static {v2, v3, v5}, LO0/u;->b(JF)J

    move-result-wide v7

    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v0, v7, v8, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    int-to-float v4, v4

    const v5, 0x3ea3d70a    # 0.32f

    invoke-static {v2, v3, v5}, LO0/u;->b(JF)J

    move-result-wide v2

    invoke-static {v0, v4, v2, v3, v1}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v0

    invoke-static {v0, p3, v6}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_7

    :cond_b
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_7
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_c

    new-instance v0, LX2/x1;

    invoke-direct {v0, p0, p1, p4, p2}, LX2/x1;-><init>(FFILH0/q;)V

    iput-object v0, p3, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final f(LK4/a;Lv0/r;I)V
    .locals 45

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    const-string v1, "onDone"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0x287d6b58

    invoke-virtual {v3, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v4, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v3, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v4

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    and-int/lit8 v5, v1, 0x3

    const/4 v15, 0x0

    if-eq v5, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    move v2, v15

    :goto_2
    and-int/lit8 v5, v1, 0x1

    invoke-virtual {v3, v5, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-ne v2, v12, :cond_3

    new-instance v2, Lv0/d0;

    invoke-direct {v2, v15}, Lv0/d0;-><init>(I)V

    invoke-virtual {v3, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v10, v2

    check-cast v10, Lv0/d0;

    invoke-virtual {v10}, Lv0/d0;->h()I

    move-result v2

    sget-object v26, LX2/A1;->a:Ljava/util/List;

    invoke-static/range {v26 .. v26}, LP3/v5;->c(Ljava/util/List;)I

    move-result v5

    if-ne v2, v5, :cond_4

    const/4 v11, 0x1

    goto :goto_3

    :cond_4
    move v11, v15

    :goto_3
    sget-wide v8, LO2/a;->j:J

    sget-object v7, LH0/n;->a:LH0/n;

    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v5, LO0/u;->b:J

    move-object/from16 v16, v10

    sget-object v10, LO0/q;->a:LO0/L;

    invoke-static {v2, v5, v6, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    sget-object v5, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v12, :cond_5

    sget-object v6, LX2/C0;->c:LX2/C0;

    invoke-virtual {v3, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v5, v6}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    sget-object v5, LH0/c;->I:LH0/h;

    invoke-static {v5, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v13, v3, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v2, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v14, Lg1/k;->f:Lg1/j;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v15, v3, Lv0/r;->S:Z

    if-eqz v15, :cond_6

    invoke-virtual {v3, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_4
    sget-object v15, Lg1/j;->f:Lg1/h;

    invoke-static {v15, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v13, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v13, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v3, Lv0/r;->S:Z

    if-nez v4, :cond_7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v21, v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_5

    :cond_7
    move-object/from16 v21, v5

    :goto_5
    invoke-static {v6, v3, v6, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-object v2, LH0/c;->K:LH0/h;

    invoke-virtual {v5, v7, v2}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    invoke-static {v2}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v27

    const/16 v2, 0x8

    int-to-float v2, v2

    const/16 v6, 0xc

    int-to-float v6, v6

    const/16 v28, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x9

    move/from16 v29, v2

    move/from16 v30, v6

    invoke-static/range {v27 .. v32}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    move-object/from16 v24, v14

    sget-object v14, LL2/g;->J:LL2/g;

    and-int/lit8 v1, v1, 0xe

    move-object/from16 v25, v13

    const/4 v13, 0x4

    if-ne v1, v13, :cond_9

    const/16 v17, 0x1

    goto :goto_6

    :cond_9
    const/16 v17, 0x0

    :goto_6
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v17, :cond_b

    if-ne v13, v12, :cond_a

    goto :goto_7

    :cond_a
    move/from16 v17, v1

    goto :goto_8

    :cond_b
    :goto_7
    new-instance v13, LM2/f;

    move/from16 v17, v1

    const/16 v1, 0x11

    invoke-direct {v13, v0, v1}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v3, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_8
    check-cast v13, LK4/a;

    move-object/from16 v18, v12

    const/4 v1, 0x0

    const/4 v12, 0x1

    invoke-static {v6, v1, v14, v13, v12}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v6

    invoke-static {v6, v2}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v20, 0x0

    const/16 v23, 0x186

    const-string v6, "skip"

    move/from16 v13, v17

    move/from16 v17, v1

    move-object v1, v6

    const-wide/16 v28, 0x0

    move-object/from16 v34, v5

    move-object/from16 v33, v21

    move-wide/from16 v5, v28

    const/16 v19, 0x0

    move-object/from16 v35, v7

    move-object/from16 v7, v19

    move-wide/from16 v28, v8

    move-object/from16 v8, v19

    const/4 v9, 0x0

    const-wide/16 v30, 0x0

    move-object/from16 v37, v10

    move/from16 v36, v11

    move-object/from16 v32, v16

    move-wide/from16 v10, v30

    const/16 v16, 0x0

    move-object/from16 v38, v18

    move/from16 v18, v12

    move-object/from16 v12, v16

    move/from16 v40, v13

    move-object/from16 v39, v25

    const/16 v18, 0x4

    move-object/from16 v13, v16

    move-object/from16 v43, v14

    move-object/from16 v42, v15

    move-object/from16 v41, v24

    move-wide/from16 v14, v30

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfff8

    move-object/from16 v44, v4

    move-wide/from16 v3, v28

    move-object/from16 v21, v22

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {v32 .. v32}, Lv0/d0;->h()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v11, LH0/c;->M:LH0/h;

    move-object/from16 v13, v34

    move-object/from16 v12, v35

    invoke-virtual {v13, v12, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v14, v38

    if-ne v3, v14, :cond_c

    new-instance v3, LV2/n;

    const/16 v4, 0x19

    invoke-direct {v3, v4}, LV2/n;-><init>(I)V

    move-object/from16 v15, p1

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_9

    :cond_c
    move-object/from16 v15, p1

    :goto_9
    check-cast v3, LK4/c;

    new-instance v4, LM2/b;

    const/4 v5, 0x2

    move-wide/from16 v6, v28

    invoke-direct {v4, v5, v6, v7}, LM2/b;-><init>(IJ)V

    const v5, -0x6672c508

    invoke-static {v5, v4, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v7

    const-string v5, "tutorialPage"

    const/4 v6, 0x0

    const/4 v4, 0x0

    const v9, 0x186180

    const/16 v10, 0x28

    move-object/from16 v8, p1

    invoke-static/range {v1 .. v10}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    sget-object v1, LH0/c;->P:LH0/h;

    invoke-virtual {v13, v12, v1}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    invoke-static {v1}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v2

    const/16 v1, 0x24

    int-to-float v6, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    const/4 v7, 0x7

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->V:LH0/f;

    sget-object v3, LY/i;->c:LY/d;

    const/16 v8, 0x30

    invoke-static {v3, v2, v15, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    iget-wide v3, v15, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-eqz v5, :cond_d

    move-object/from16 v5, v41

    invoke-virtual {v15, v5}, Lv0/r;->k(LK4/a;)V

    :goto_a
    move-object/from16 v6, v42

    goto :goto_b

    :cond_d
    move-object/from16 v5, v41

    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_a

    :goto_b
    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v33

    invoke-static {v2, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v15, Lv0/r;->S:Z

    if-nez v4, :cond_e

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    :cond_e
    move-object/from16 v4, v39

    goto :goto_d

    :cond_f
    move-object/from16 v4, v39

    :goto_c
    move-object/from16 v3, v44

    goto :goto_e

    :goto_d
    invoke-static {v3, v15, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_c

    :goto_e
    invoke-static {v3, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v9, 0x6

    int-to-float v10, v9

    invoke-static {v10}, LY/i;->g(F)LY/g;

    move-result-object v1

    sget-object v7, LH0/c;->S:LH0/g;

    const/16 v13, 0x36

    invoke-static {v1, v7, v15, v13}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    move/from16 v16, v10

    iget-wide v9, v15, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v12, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v13, v15, Lv0/r;->S:Z

    if-eqz v13, :cond_10

    invoke-virtual {v15, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_10
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_f
    invoke-static {v6, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v2, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v15, Lv0/r;->S:Z

    if-nez v1, :cond_11

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    :cond_11
    invoke-static {v7, v15, v7, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_12
    invoke-static {v3, v10, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v1, 0x206d17de

    invoke-virtual {v15, v1}, Lv0/r;->Z(I)V

    invoke-static/range {v26 .. v26}, LP3/v5;->b(Ljava/util/Collection;)LP4/e;

    move-result-object v1

    invoke-virtual {v1}, LP4/c;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_10
    move-object v1, v9

    check-cast v1, LP4/d;

    iget-boolean v1, v1, LP4/d;->K:Z

    if-eqz v1, :cond_1f

    move-object v1, v9

    check-cast v1, Ly4/w;

    invoke-virtual {v1}, Ly4/w;->a()I

    move-result v10

    invoke-virtual/range {v32 .. v32}, Lv0/d0;->h()I

    move-result v1

    if-ne v10, v1, :cond_13

    const/4 v1, 0x1

    goto :goto_11

    :cond_13
    const/4 v1, 0x0

    :goto_11
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "dot"

    invoke-static {v1, v2, v15, v8}, LR/C0;->d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;

    move-result-object v1

    sget-object v5, LR/d;->l:LR/E0;

    invoke-virtual {v1}, LR/x0;->g()Z

    move-result v2

    const/4 v13, 0x0

    iget-object v3, v1, LR/x0;->a:LG0/a;

    if-nez v2, :cond_17

    const v2, 0x63564970

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_15

    if-ne v4, v14, :cond_14

    goto :goto_13

    :cond_14
    :goto_12
    const/4 v7, 0x0

    goto :goto_15

    :cond_15
    :goto_13
    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v2

    if-eqz v2, :cond_16

    invoke-virtual {v2}, LF0/h;->e()LK4/c;

    move-result-object v4

    goto :goto_14

    :cond_16
    move-object v4, v13

    :goto_14
    invoke-static {v2}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v6

    :try_start_0
    invoke-virtual {v3}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v6, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v3

    goto :goto_12

    :goto_15
    invoke-virtual {v15, v7}, Lv0/r;->p(Z)V

    goto :goto_16

    :catchall_0
    move-exception v0

    move-object v1, v0

    invoke-static {v2, v6, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v1

    :cond_17
    const/4 v7, 0x0

    const v2, 0x635a29cd

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v15, v7}, Lv0/r;->p(Z)V

    invoke-virtual {v3}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v4

    :goto_16
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const v3, -0x431b9ddb

    invoke-virtual {v15, v3}, Lv0/r;->Z(I)V

    const/16 v4, 0x12

    if-eqz v2, :cond_18

    int-to-float v2, v4

    goto :goto_17

    :cond_18
    move/from16 v2, v16

    :goto_17
    invoke-virtual {v15, v7}, Lv0/r;->p(Z)V

    new-instance v6, LD1/f;

    invoke-direct {v6, v2}, LD1/f;-><init>(F)V

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v2, :cond_19

    if-ne v8, v14, :cond_1a

    :cond_19
    new-instance v2, LQ/C;

    const/4 v8, 0x2

    invoke-direct {v2, v8, v1}, LQ/C;-><init>(ILjava/lang/Object;)V

    invoke-static {v2}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v8

    invoke-virtual {v15, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v8, Lv0/T0;

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v15, v3}, Lv0/r;->Z(I)V

    if-eqz v2, :cond_1b

    int-to-float v2, v4

    goto :goto_18

    :cond_1b
    move/from16 v2, v16

    :goto_18
    invoke-virtual {v15, v7}, Lv0/r;->p(Z)V

    new-instance v3, LD1/f;

    invoke-direct {v3, v2}, LD1/f;-><init>(F)V

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_1c

    if-ne v4, v14, :cond_1d

    :cond_1c
    new-instance v2, LQ/C;

    const/4 v4, 0x3

    invoke-direct {v2, v4, v1}, LQ/C;-><init>(ILjava/lang/Object;)V

    invoke-static {v2}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v4

    invoke-virtual {v15, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v4, Lv0/T0;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LR/s0;

    const-string v4, "$this$animateDp"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x57690658

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    const/high16 v2, 0x43c80000    # 400.0f

    const v4, 0x3f4ccccd    # 0.8f

    const/4 v8, 0x4

    invoke-static {v4, v2, v13, v8}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    invoke-virtual {v15, v7}, Lv0/r;->p(Z)V

    const/high16 v19, 0x30000

    move-object v2, v6

    move-object/from16 v6, p1

    move v8, v7

    move/from16 v7, v19

    invoke-static/range {v1 .. v7}, LR/C0;->c(LR/x0;Ljava/lang/Comparable;Ljava/lang/Comparable;LR/z;LR/E0;Lv0/r;I)LR/u0;

    move-result-object v7

    invoke-virtual/range {v32 .. v32}, Lv0/d0;->h()I

    move-result v1

    if-ne v10, v1, :cond_1e

    sget-wide v1, LO2/a;->g:J

    goto :goto_19

    :cond_1e
    sget-wide v1, LO0/u;->c:J

    const v3, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v2, v3}, LO0/u;->b(JF)J

    move-result-wide v1

    :goto_19
    const/16 v3, 0xc8

    const/4 v10, 0x6

    invoke-static {v3, v8, v13, v10}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    const/16 v6, 0x1b0

    const-string v4, "c"

    move-object/from16 v5, p1

    invoke-static/range {v1 .. v6}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    iget-object v2, v7, LR/u0;->R:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/f;

    iget v2, v2, LD1/f;->I:F

    move/from16 v3, v16

    invoke-static {v12, v2, v3}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v4, Le0/g;->a:Le0/f;

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/u;

    iget-wide v4, v1, LO0/u;->a:J

    move-object/from16 v1, v37

    invoke-static {v2, v4, v5, v1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v2, v15, v8}, LY/l;->a(LH0/q;Lv0/r;I)V

    move-object/from16 v37, v1

    move/from16 v16, v3

    const/16 v8, 0x30

    goto/16 :goto_10

    :cond_1f
    move-object/from16 v1, v37

    const/4 v8, 0x0

    invoke-virtual {v15, v8}, Lv0/r;->p(Z)V

    const/4 v3, 0x1

    invoke-virtual {v15, v3}, Lv0/r;->p(Z)V

    const/16 v2, 0x18

    int-to-float v2, v2

    invoke-static {v12, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    move/from16 v13, v36

    invoke-virtual {v15, v13}, Lv0/r;->g(Z)Z

    move-result v2

    move/from16 v5, v40

    const/4 v4, 0x4

    if-ne v5, v4, :cond_20

    move v4, v3

    goto :goto_1a

    :cond_20
    move v4, v8

    :goto_1a
    or-int/2addr v2, v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_21

    if-ne v4, v14, :cond_22

    :cond_21
    new-instance v4, LV2/C0;

    move-object/from16 v2, v32

    invoke-direct {v4, v13, v0, v2}, LV2/C0;-><init>(ZLK4/a;Lv0/d0;)V

    invoke-virtual {v15, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    check-cast v4, LK4/a;

    move-object/from16 v2, v43

    invoke-static {v12, v8, v2, v4, v3}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    const/16 v4, 0xa0

    int-to-float v4, v4

    const/16 v5, 0x2e

    int-to-float v5, v5

    invoke-static {v2, v4, v5}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v4, 0x17

    int-to-float v4, v4

    invoke-static {v4}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v4, LO2/a;->g:J

    invoke-static {v2, v4, v5, v1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    invoke-static {v11, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-eqz v7, :cond_23

    invoke-virtual {v15, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_1b

    :cond_23
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_1b
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-nez v5, :cond_24

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_25

    :cond_24
    invoke-static {v4, v15, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_25
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v13, :cond_26

    const-string v1, "got it"

    goto :goto_1c

    :cond_26
    const-string v1, "next"

    :goto_1c
    sget-object v21, LO2/b;->r:Lr1/N;

    sget-wide v26, LO0/u;->b:J

    const/16 v20, 0x0

    const/16 v23, 0x180

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v16, 0x0

    move-object v4, v15

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-wide/from16 v3, v26

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_1d

    :cond_27
    move-object v1, v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_1d
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_28

    new-instance v2, LR2/u;

    const/16 v3, 0x8

    move/from16 v4, p2

    invoke-direct {v2, v0, v4, v3}, LR2/u;-><init>(LK4/a;II)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_28
    return-void
.end method

.method public static final g(F)F
    .locals 3

    const v0, 0x3ca3d70a    # 0.02f

    const v1, 0x3df5c28f    # 0.12f

    invoke-static {p0, v0, v1}, LX2/A1;->h(FFF)F

    move-result v0

    const v1, 0x3f51eb85    # 0.82f

    const v2, 0x3f70a3d7    # 0.94f

    invoke-static {p0, v1, v2}, LX2/A1;->h(FFF)F

    move-result p0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p0

    mul-float/2addr v1, v0

    return v1
.end method

.method public static final h(FFF)F
    .locals 0

    sub-float/2addr p0, p1

    sub-float/2addr p2, p1

    div-float/2addr p0, p2

    const/4 p1, 0x0

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p1, p2}, LO3/y3;->d(FFF)F

    move-result p0

    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p2, p1

    return p2
.end method
