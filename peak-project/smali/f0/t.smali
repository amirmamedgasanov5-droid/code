.class public final Lf0/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# instance fields
.field public final synthetic a:Lf0/T;

.field public final synthetic b:LK4/c;

.field public final synthetic c:Lw1/u;

.field public final synthetic d:LV1/g;

.field public final synthetic e:LD1/c;

.field public final synthetic f:I


# direct methods
.method public constructor <init>(Lf0/T;LK4/c;Lw1/u;LV1/g;LD1/c;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf0/t;->a:Lf0/T;

    iput-object p2, p0, Lf0/t;->b:LK4/c;

    iput-object p3, p0, Lf0/t;->c:Lw1/u;

    iput-object p4, p0, Lf0/t;->d:LV1/g;

    iput-object p5, p0, Lf0/t;->e:LD1/c;

    iput p6, p0, Lf0/t;->f:I

    return-void
.end method


# virtual methods
.method public final a(Le1/q;Ljava/util/List;I)I
    .locals 0

    iget-object p2, p0, Lf0/t;->a:Lf0/T;

    iget-object p3, p2, Lf0/T;->a:Lf0/c0;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object p1

    invoke-virtual {p3, p1}, Lf0/c0;->a(LD1/m;)V

    iget-object p1, p2, Lf0/T;->a:Lf0/c0;

    iget-object p1, p1, Lf0/c0;->j:LK/d;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LK/d;->c()F

    move-result p1

    invoke-static {p1}, Lf0/O;->j(F)I

    move-result p1

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "layoutIntrinsics must be called first"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 35

    move-object/from16 v1, p0

    move-wide/from16 v14, p3

    iget-object v0, v1, Lf0/t;->a:Lf0/T;

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v2

    const/16 v16, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, LF0/h;->e()LK4/c;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object/from16 v3, v16

    :goto_0
    invoke-static {v2}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v4

    :try_start_0
    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    if-eqz v12, :cond_1

    iget-object v2, v12, Lf0/v0;->a:Lr1/J;

    move-object v13, v2

    goto :goto_1

    :cond_1
    move-object/from16 v13, v16

    :goto_1
    iget-object v2, v0, Lf0/T;->a:Lf0/c0;

    invoke-interface/range {p1 .. p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v10

    iget v3, v2, Lf0/c0;->f:I

    const/16 v17, 0x20

    const-wide v18, 0xffffffffL

    iget-boolean v5, v2, Lf0/c0;->e:Z

    iget v6, v2, Lf0/c0;->c:I

    if-eqz v13, :cond_7

    iget-object v8, v13, Lr1/J;->b:Lr1/o;

    iget-object v7, v8, Lr1/o;->a:LK/d;

    invoke-virtual {v7}, LK/d;->b()Z

    move-result v7

    if-eqz v7, :cond_2

    goto/16 :goto_4

    :cond_2
    iget-object v7, v13, Lr1/J;->a:Lr1/I;

    iget-object v9, v7, Lr1/I;->a:Lr1/g;

    iget-object v11, v2, Lf0/c0;->a:Lr1/g;

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v7, Lr1/I;->b:Lr1/N;

    iget-object v11, v2, Lf0/c0;->b:Lr1/N;

    invoke-virtual {v9, v11}, Lr1/N;->c(Lr1/N;)Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v7, Lr1/I;->c:Ljava/util/List;

    iget-object v11, v2, Lf0/c0;->i:Ljava/util/List;

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    iget v9, v7, Lr1/I;->d:I

    if-ne v9, v6, :cond_7

    iget-boolean v9, v7, Lr1/I;->e:Z

    if-ne v9, v5, :cond_7

    iget v9, v7, Lr1/I;->f:I

    invoke-static {v9, v3}, LO3/u;->a(II)Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v7, Lr1/I;->g:LD1/c;

    iget-object v11, v2, Lf0/c0;->g:LD1/c;

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v7, Lr1/I;->h:LD1/m;

    if-ne v9, v10, :cond_7

    iget-object v9, v7, Lr1/I;->i:Lv1/m;

    iget-object v11, v2, Lf0/c0;->h:Lv1/m;

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-static/range {p3 .. p4}, LD1/a;->j(J)I

    move-result v9

    move/from16 v21, v5

    iget-wide v4, v7, Lr1/I;->j:J

    invoke-static {v4, v5}, LD1/a;->j(J)I

    move-result v11

    if-eq v9, v11, :cond_4

    goto/16 :goto_3

    :cond_4
    if-nez v21, :cond_5

    const/4 v9, 0x2

    invoke-static {v3, v9}, LO3/u;->a(II)Z

    move-result v22

    if-nez v22, :cond_5

    goto :goto_2

    :cond_5
    invoke-static/range {p3 .. p4}, LD1/a;->h(J)I

    move-result v9

    invoke-static {v4, v5}, LD1/a;->h(J)I

    move-result v11

    if-ne v9, v11, :cond_6

    invoke-static/range {p3 .. p4}, LD1/a;->g(J)I

    move-result v9

    invoke-static {v4, v5}, LD1/a;->g(J)I

    move-result v4

    if-ne v9, v4, :cond_6

    :goto_2
    new-instance v11, Lr1/I;

    iget v9, v7, Lr1/I;->f:I

    iget-object v10, v7, Lr1/I;->g:LD1/c;

    iget-object v3, v7, Lr1/I;->a:Lr1/g;

    iget-object v4, v2, Lf0/c0;->b:Lr1/N;

    iget-object v5, v7, Lr1/I;->c:Ljava/util/List;

    iget v6, v7, Lr1/I;->d:I

    iget-boolean v2, v7, Lr1/I;->e:Z

    move-object/from16 v23, v12

    iget-object v12, v7, Lr1/I;->h:LD1/m;

    iget-object v7, v7, Lr1/I;->i:Lv1/m;

    move/from16 v21, v2

    move-object v2, v11

    move-object/from16 v22, v7

    move/from16 v7, v21

    move-object v1, v8

    move v8, v9

    move-object/from16 v24, v0

    const/4 v0, 0x0

    move-object v9, v10

    move-object v10, v12

    move-object v0, v11

    const/4 v12, 0x1

    move-object/from16 v11, v22

    move-object/from16 v26, v13

    move-object/from16 v25, v23

    move-wide/from16 v12, p3

    invoke-direct/range {v2 .. v13}, Lr1/I;-><init>(Lr1/g;Lr1/N;Ljava/util/List;IZILD1/c;LD1/m;Lv1/m;J)V

    iget v2, v1, Lr1/o;->d:F

    invoke-static {v2}, Lf0/O;->j(F)I

    move-result v2

    iget v3, v1, Lr1/o;->e:F

    invoke-static {v3}, Lf0/O;->j(F)I

    move-result v3

    int-to-long v4, v2

    shl-long v4, v4, v17

    int-to-long v2, v3

    and-long v2, v2, v18

    or-long/2addr v2, v4

    invoke-static {v14, v15, v2, v3}, LD1/b;->d(JJ)J

    move-result-wide v2

    new-instance v4, Lr1/J;

    invoke-direct {v4, v0, v1, v2, v3}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    goto/16 :goto_9

    :cond_6
    :goto_3
    move-object/from16 v24, v0

    goto :goto_5

    :cond_7
    :goto_4
    move-object/from16 v24, v0

    move/from16 v21, v5

    :goto_5
    move-object/from16 v25, v12

    move-object/from16 v26, v13

    invoke-virtual {v2, v10}, Lf0/c0;->a(LD1/m;)V

    invoke-static/range {p3 .. p4}, LD1/a;->j(J)I

    move-result v0

    if-nez v21, :cond_8

    const/4 v1, 0x2

    invoke-static {v3, v1}, LO3/u;->a(II)Z

    move-result v4

    if-eqz v4, :cond_9

    :cond_8
    invoke-static/range {p3 .. p4}, LD1/a;->d(J)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static/range {p3 .. p4}, LD1/a;->h(J)I

    move-result v1

    goto :goto_6

    :cond_9
    const v1, 0x7fffffff

    :goto_6
    if-nez v21, :cond_a

    const/4 v4, 0x2

    invoke-static {v3, v4}, LO3/u;->a(II)Z

    move-result v3

    if-eqz v3, :cond_a

    const/16 v31, 0x1

    goto :goto_7

    :cond_a
    move/from16 v31, v6

    :goto_7
    const-string v3, "layoutIntrinsics must be called first"

    if-ne v0, v1, :cond_b

    goto :goto_8

    :cond_b
    iget-object v4, v2, Lf0/c0;->j:LK/d;

    if-eqz v4, :cond_10

    invoke-virtual {v4}, LK/d;->c()F

    move-result v4

    invoke-static {v4}, Lf0/O;->j(F)I

    move-result v4

    invoke-static {v4, v0, v1}, LO3/y3;->e(III)I

    move-result v1

    :goto_8
    new-instance v0, Lr1/o;

    iget-object v4, v2, Lf0/c0;->j:LK/d;

    if-eqz v4, :cond_f

    invoke-static/range {p3 .. p4}, LD1/a;->g(J)I

    move-result v3

    const/4 v5, 0x0

    invoke-static {v5, v1, v5, v3}, LO3/x;->b(IIII)J

    move-result-wide v29

    iget v1, v2, Lf0/c0;->f:I

    move-object/from16 v27, v0

    move-object/from16 v28, v4

    move/from16 v32, v1

    invoke-direct/range {v27 .. v32}, Lr1/o;-><init>(LK/d;JII)V

    iget v1, v0, Lr1/o;->d:F

    invoke-static {v1}, Lf0/O;->j(F)I

    move-result v1

    iget v3, v0, Lr1/o;->e:F

    invoke-static {v3}, Lf0/O;->j(F)I

    move-result v3

    int-to-long v4, v1

    shl-long v4, v4, v17

    int-to-long v6, v3

    and-long v6, v6, v18

    or-long v3, v4, v6

    invoke-static {v14, v15, v3, v4}, LD1/b;->d(JJ)J

    move-result-wide v12

    new-instance v1, Lr1/J;

    new-instance v11, Lr1/I;

    iget v8, v2, Lf0/c0;->f:I

    iget-object v9, v2, Lf0/c0;->g:LD1/c;

    iget-object v3, v2, Lf0/c0;->a:Lr1/g;

    iget-object v4, v2, Lf0/c0;->b:Lr1/N;

    iget-object v5, v2, Lf0/c0;->i:Ljava/util/List;

    iget v6, v2, Lf0/c0;->c:I

    iget-boolean v7, v2, Lf0/c0;->e:Z

    iget-object v2, v2, Lf0/c0;->h:Lv1/m;

    move-object/from16 v20, v2

    move-object v2, v11

    move-object v14, v11

    move-object/from16 v11, v20

    move-wide/from16 v33, v12

    move-wide/from16 v12, p3

    invoke-direct/range {v2 .. v13}, Lr1/I;-><init>(Lr1/g;Lr1/N;Ljava/util/List;IZILD1/c;LD1/m;Lv1/m;J)V

    move-wide/from16 v2, v33

    invoke-direct {v1, v14, v0, v2, v3}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    move-object v4, v1

    :goto_9
    iget-wide v0, v4, Lr1/J;->c:J

    shr-long v2, v0, v17

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    and-long v0, v0, v18

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move-object/from16 v2, v26

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    new-instance v2, Lf0/v0;

    move-object/from16 v3, v25

    if-eqz v3, :cond_c

    iget-object v3, v3, Lf0/v0;->c:Le1/v;

    goto :goto_a

    :cond_c
    move-object/from16 v3, v16

    :goto_a
    invoke-direct {v2, v4, v3}, Lf0/v0;-><init>(Lr1/J;Le1/v;)V

    move-object/from16 v3, v24

    iget-object v5, v3, Lf0/T;->i:Lv0/g0;

    invoke-virtual {v5, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v2, 0x0

    iput-boolean v2, v3, Lf0/T;->p:Z

    move-object/from16 v5, p0

    iget-object v2, v5, Lf0/t;->b:LK4/c;

    invoke-interface {v2, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v5, Lf0/t;->c:Lw1/u;

    iget-object v6, v5, Lf0/t;->d:LV1/g;

    invoke-static {v3, v2, v6}, Lf0/O;->r(Lf0/T;Lw1/u;LV1/g;)V

    goto :goto_b

    :cond_d
    move-object/from16 v5, p0

    move-object/from16 v3, v24

    :goto_b
    iget v2, v5, Lf0/t;->f:I

    const/4 v6, 0x1

    if-ne v2, v6, :cond_e

    iget-object v2, v4, Lr1/J;->b:Lr1/o;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Lr1/o;->b(I)F

    move-result v2

    invoke-static {v2}, Lf0/O;->j(F)I

    move-result v9

    goto :goto_c

    :cond_e
    const/4 v6, 0x0

    move v9, v6

    :goto_c
    iget-object v2, v5, Lf0/t;->e:LD1/c;

    invoke-interface {v2, v9}, LD1/c;->L0(I)F

    move-result v2

    new-instance v6, LD1/f;

    invoke-direct {v6, v2}, LD1/f;-><init>(F)V

    iget-object v2, v3, Lf0/T;->g:Lv0/g0;

    invoke-virtual {v2, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v2, Le1/c;->a:Le1/l;

    iget v3, v4, Lr1/J;->d:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v6, Lx4/f;

    invoke-direct {v6, v2, v3}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v2, Le1/c;->b:Le1/l;

    iget v3, v4, Lr1/J;->e:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lx4/f;

    invoke-direct {v4, v2, v3}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v6, v4}, [Lx4/f;

    move-result-object v2

    invoke-static {v2}, Ly4/y;->e([Lx4/f;)Ljava/util/Map;

    move-result-object v2

    new-instance v3, LR/F0;

    const/16 v4, 0xd

    invoke-direct {v3, v4}, LR/F0;-><init>(I)V

    move-object/from16 v4, p1

    invoke-interface {v4, v1, v0, v2, v3}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v0

    return-object v0

    :cond_f
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object v5, v1

    move-object v1, v0

    invoke-static {v2, v4, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v1
.end method
