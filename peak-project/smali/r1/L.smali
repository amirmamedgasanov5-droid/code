.class public final Lr1/L;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lv1/m;

.field public final b:LD1/c;

.field public final c:LD1/m;

.field public final d:LB/d;


# direct methods
.method public constructor <init>(Lv1/m;LD1/c;LD1/m;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr1/L;->a:Lv1/m;

    iput-object p2, p0, Lr1/L;->b:LD1/c;

    iput-object p3, p0, Lr1/L;->c:LD1/m;

    if-lez p4, :cond_0

    new-instance p1, LB/d;

    invoke-direct {p1, p4}, LB/d;-><init>(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lr1/L;->d:LB/d;

    return-void
.end method

.method public static a(Lr1/L;Ljava/lang/String;Lr1/N;)Lr1/J;
    .locals 13

    const/16 v1, 0xf

    const/4 v2, 0x0

    invoke-static {v2, v2, v1}, LD1/b;->b(III)J

    move-result-wide v6

    iget-object v8, p0, Lr1/L;->c:LD1/m;

    iget-object v9, p0, Lr1/L;->b:LD1/c;

    iget-object v10, p0, Lr1/L;->a:Lv1/m;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lr1/g;

    invoke-direct {v1, p1}, Lr1/g;-><init>(Ljava/lang/String;)V

    const/16 v12, 0x20

    const/4 v3, 0x1

    const/4 v4, 0x1

    const v5, 0x7fffffff

    const/4 v11, 0x0

    move-object v0, p0

    move-object v2, p2

    invoke-static/range {v0 .. v12}, Lr1/L;->b(Lr1/L;Lr1/g;Lr1/N;IZIJLD1/m;LD1/c;Lv1/m;ZI)Lr1/J;

    move-result-object v0

    return-object v0
.end method

.method public static b(Lr1/L;Lr1/g;Lr1/N;IZIJLD1/m;LD1/c;Lv1/m;ZI)Lr1/J;
    .locals 19

    move-object/from16 v0, p0

    move/from16 v13, p3

    move-wide/from16 v14, p6

    move/from16 v1, p12

    sget-object v16, Ly4/s;->I:Ly4/s;

    and-int/lit16 v2, v1, 0x200

    if-eqz v2, :cond_0

    iget-object v2, v0, Lr1/L;->a:Lv1/m;

    move-object/from16 v17, v2

    goto :goto_0

    :cond_0
    move-object/from16 v17, p10

    :goto_0
    and-int/lit16 v1, v1, 0x400

    const/4 v11, 0x0

    if-eqz v1, :cond_1

    move/from16 v18, v11

    goto :goto_1

    :cond_1
    move/from16 v18, p11

    :goto_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v12, Lr1/I;

    move-object v1, v12

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, v16

    move/from16 v5, p5

    move/from16 v6, p4

    move/from16 v7, p3

    move-object/from16 v8, p9

    move-object/from16 v9, p8

    move-object/from16 v10, v17

    move-object v13, v12

    move-wide/from16 v11, p6

    invoke-direct/range {v1 .. v12}, Lr1/I;-><init>(Lr1/g;Lr1/N;Ljava/util/List;IZILD1/c;LD1/m;Lv1/m;J)V

    const/4 v1, 0x0

    iget-object v6, v0, Lr1/L;->d:LB/d;

    if-nez v18, :cond_5

    if-eqz v6, :cond_5

    new-instance v0, Lr1/j;

    invoke-direct {v0, v13}, Lr1/j;-><init>(Lr1/I;)V

    iget-object v2, v6, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LO/u;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v0}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/J;

    goto :goto_2

    :cond_2
    iget-object v2, v6, LB/d;->K:Ljava/lang/Object;

    check-cast v2, Lr1/j;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v6, LB/d;->L:Ljava/lang/Object;

    check-cast v0, Lr1/J;

    :goto_2
    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    iget-object v2, v0, Lr1/J;->b:Lr1/o;

    iget-object v2, v2, Lr1/o;->a:LK/d;

    invoke-virtual {v2}, LK/d;->b()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    move-object v1, v0

    :cond_5
    :goto_3
    const/16 v7, 0x20

    const-wide v8, 0xffffffffL

    if-eqz v1, :cond_6

    iget-object v0, v1, Lr1/J;->b:Lr1/o;

    iget v1, v0, Lr1/o;->d:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    iget v2, v0, Lr1/o;->e:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v2, v2

    float-to-int v2, v2

    int-to-long v3, v1

    shl-long/2addr v3, v7

    int-to-long v1, v2

    and-long/2addr v1, v8

    or-long/2addr v1, v3

    invoke-static {v14, v15, v1, v2}, LD1/b;->d(JJ)J

    move-result-wide v1

    new-instance v3, Lr1/J;

    invoke-direct {v3, v13, v0, v1, v2}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    goto/16 :goto_7

    :cond_6
    move-object/from16 v0, p2

    move-object/from16 v1, p8

    invoke-static {v0, v1}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v2

    new-instance v10, LK/d;

    move-object v0, v10

    move-object/from16 v1, p1

    move-object/from16 v3, v16

    move-object/from16 v4, p9

    move-object/from16 v5, v17

    invoke-direct/range {v0 .. v5}, LK/d;-><init>(Lr1/g;Lr1/N;Ljava/util/List;LD1/c;Lv1/m;)V

    invoke-static/range {p6 .. p7}, LD1/a;->j(J)I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x2

    move/from16 v5, p3

    move-object v11, v13

    if-nez p4, :cond_7

    invoke-static {v5, v3}, LO3/u;->a(II)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-static {v5, v2}, LO3/u;->a(II)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-static {v5, v1}, LO3/u;->a(II)Z

    move-result v4

    if-eqz v4, :cond_8

    :cond_7
    invoke-static/range {p6 .. p7}, LD1/a;->d(J)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-static/range {p6 .. p7}, LD1/a;->h(J)I

    move-result v4

    goto :goto_4

    :cond_8
    const v4, 0x7fffffff

    :goto_4
    if-nez p4, :cond_a

    invoke-static {v5, v3}, LO3/u;->a(II)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-static {v5, v2}, LO3/u;->a(II)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-static {v5, v1}, LO3/u;->a(II)Z

    move-result v1

    if-eqz v1, :cond_a

    :cond_9
    const/4 v1, 0x1

    move v12, v1

    goto :goto_5

    :cond_a
    move/from16 v12, p5

    :goto_5
    if-ne v0, v4, :cond_b

    goto :goto_6

    :cond_b
    invoke-virtual {v10}, LK/d;->c()F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    invoke-static {v1, v0, v4}, LO3/y3;->e(III)I

    move-result v4

    :goto_6
    new-instance v13, Lr1/o;

    invoke-static/range {p6 .. p7}, LD1/a;->g(J)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v4, v1, v0}, LO3/x;->b(IIII)J

    move-result-wide v2

    move-object v0, v13

    move-object v1, v10

    move v4, v12

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lr1/o;-><init>(LK/d;JII)V

    new-instance v3, Lr1/J;

    iget v0, v13, Lr1/o;->d:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float v0, v0

    float-to-int v0, v0

    iget v1, v13, Lr1/o;->e:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    int-to-long v4, v0

    shl-long/2addr v4, v7

    int-to-long v0, v1

    and-long/2addr v0, v8

    or-long/2addr v0, v4

    invoke-static {v14, v15, v0, v1}, LD1/b;->d(JJ)J

    move-result-wide v0

    invoke-direct {v3, v11, v13, v0, v1}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    if-eqz v6, :cond_d

    iget-object v0, v6, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LO/u;

    if-eqz v0, :cond_c

    new-instance v1, Lr1/j;

    invoke-direct {v1, v11}, Lr1/j;-><init>(Lr1/I;)V

    invoke-virtual {v0, v1, v3}, LO/u;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_c
    new-instance v0, Lr1/j;

    invoke-direct {v0, v11}, Lr1/j;-><init>(Lr1/I;)V

    iput-object v0, v6, LB/d;->K:Ljava/lang/Object;

    iput-object v3, v6, LB/d;->L:Ljava/lang/Object;

    :cond_d
    :goto_7
    return-object v3
.end method
