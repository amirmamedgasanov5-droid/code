.class public abstract LO3/Q2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V
    .locals 14

    move-object v7, p0

    move-object/from16 v8, p5

    move/from16 v9, p6

    const-string v0, "painter"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x5fb38516

    invoke-virtual {v8, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v8, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v9

    goto :goto_1

    :cond_1
    move v0, v9

    :goto_1
    and-int/lit8 v1, v9, 0x30

    move-object v10, p1

    if-nez v1, :cond_3

    invoke-virtual {v8, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, p7, 0x4

    if-eqz v1, :cond_5

    or-int/lit16 v0, v0, 0x180

    :cond_4
    move-object/from16 v2, p2

    goto :goto_4

    :cond_5
    and-int/lit16 v2, v9, 0x180

    if-nez v2, :cond_4

    move-object/from16 v2, p2

    invoke-virtual {v8, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x100

    goto :goto_3

    :cond_6
    const/16 v3, 0x80

    :goto_3
    or-int/2addr v0, v3

    :goto_4
    and-int/lit16 v3, v9, 0xc00

    move-wide/from16 v11, p3

    if-nez v3, :cond_8

    invoke-virtual {v8, v11, v12}, Lv0/r;->e(J)Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 v3, 0x800

    goto :goto_5

    :cond_7
    const/16 v3, 0x400

    :goto_5
    or-int/2addr v0, v3

    :cond_8
    and-int/lit16 v3, v0, 0x493

    const/16 v4, 0x492

    if-eq v3, v4, :cond_9

    const/4 v3, 0x1

    goto :goto_6

    :cond_9
    const/4 v3, 0x0

    :goto_6
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {v8, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual/range {p5 .. p5}, Lv0/r;->W()V

    and-int/lit8 v3, v9, 0x1

    if-eqz v3, :cond_b

    invoke-virtual/range {p5 .. p5}, Lv0/r;->A()Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-object v13, v2

    goto :goto_9

    :cond_b
    :goto_7
    if-eqz v1, :cond_c

    sget-object v1, LH0/n;->a:LH0/n;

    goto :goto_8

    :cond_c
    move-object v1, v2

    :goto_8
    move-object v13, v1

    :goto_9
    invoke-virtual/range {p5 .. p5}, Lv0/r;->q()V

    const-string v1, "icon"

    invoke-static {v13, v1}, Landroidx/compose/ui/platform/a;->a(LH0/q;Ljava/lang/String;)LH0/q;

    move-result-object v2

    and-int/lit16 v6, v0, 0x1c7e

    move-object v0, p0

    move-object v1, p1

    move-wide/from16 v3, p3

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v6}, Ls0/q;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;I)V

    move-object v3, v13

    goto :goto_a

    :cond_d
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-object v3, v2

    :goto_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_e

    new-instance v13, LL2/k;

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

    move-wide/from16 v4, p3

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LL2/k;-><init>(LT0/b;Ljava/lang/String;LH0/q;JII)V

    iput-object v13, v8, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method
