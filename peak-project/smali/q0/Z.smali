.class public final Lq0/Z;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public A:Z

.field public final a:Lf0/w0;

.field public b:LV1/g;

.field public c:LK4/c;

.field public d:Lf0/T;

.field public final e:Lv0/g0;

.field public f:LK4/a;

.field public g:Lh1/i0;

.field public h:LU4/w;

.field public i:Lq0/r;

.field public j:LW0/a;

.field public k:LM0/r;

.field public final l:Lv0/g0;

.field public final m:Lv0/g0;

.field public n:J

.field public o:Lr1/M;

.field public p:J

.field public final q:Lv0/g0;

.field public final r:Lv0/g0;

.field public s:I

.field public t:Lw1/u;

.field public u:LT3/h;

.field public v:Lr1/M;

.field public final w:Lv0/g0;

.field public final x:LC/f;

.field public final y:Lq0/U;

.field public final z:LT3/h;


# direct methods
.method public constructor <init>(Lf0/w0;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/Z;->a:Lf0/w0;

    sget-object p1, Lf0/O;->c:LV1/g;

    iput-object p1, p0, Lq0/Z;->b:LV1/g;

    new-instance p1, LY2/d;

    const/16 v0, 0x18

    invoke-direct {p1, v0}, LY2/d;-><init>(I)V

    iput-object p1, p0, Lq0/Z;->c:LK4/c;

    new-instance p1, Lw1/u;

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x7

    invoke-direct {p1, v3, v1, v2, v0}, Lw1/u;-><init>(IJLjava/lang/String;)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lq0/Z;->e:Lv0/g0;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    iput-object v4, p0, Lq0/Z;->l:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lq0/Z;->m:Lv0/g0;

    iput-wide v1, p0, Lq0/Z;->n:J

    iput-wide v1, p0, Lq0/Z;->p:J

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lq0/Z;->q:Lv0/g0;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lq0/Z;->r:Lv0/g0;

    const/4 p1, -0x1

    iput p1, p0, Lq0/Z;->s:I

    new-instance p1, Lw1/u;

    invoke-direct {p1, v3, v1, v2, v0}, Lw1/u;-><init>(IJLjava/lang/String;)V

    iput-object p1, p0, Lq0/Z;->t:Lw1/u;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Lq0/Z;->w:Lv0/g0;

    new-instance p1, LC/f;

    const/16 v0, 0x1a

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, LC/f;-><init>(IZ)V

    iput-object p1, p0, Lq0/Z;->x:LC/f;

    new-instance p1, Lq0/U;

    invoke-direct {p1, p0}, Lq0/U;-><init>(Lq0/Z;)V

    iput-object p1, p0, Lq0/Z;->y:Lq0/U;

    new-instance p1, LT3/h;

    invoke-direct {p1, p0}, LT3/h;-><init>(Lq0/Z;)V

    iput-object p1, p0, Lq0/Z;->z:LT3/h;

    return-void
.end method

.method public static final a(Lq0/Z;Lr1/M;)V
    .locals 11

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lq0/Z;->i:Lq0/r;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lq0/Z;->m()Lr1/g;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v2, v0, Lr1/g;->J:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v7, p0, Lq0/Z;->b:LV1/g;

    const/16 v0, 0x20

    iget-wide v3, p1, Lr1/M;->a:J

    shr-long v5, v3, v0

    long-to-int v0, v5

    invoke-virtual {v7, v0}, LV1/g;->a(I)I

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v3, v3

    invoke-virtual {v7, v3}, LV1/g;->a(I)I

    invoke-static {v0, v3}, Lr1/D;->b(II)J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    invoke-static {v3, v4}, Lr1/M;->c(J)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v9, p0, Lq0/Z;->h:LU4/w;

    if-eqz v9, :cond_3

    new-instance v10, Lq0/V;

    const/4 v8, 0x0

    move-object v0, v10

    move-object v5, p1

    move-object v6, p0

    invoke-direct/range {v0 .. v8}, Lq0/V;-><init>(Lq0/r;Ljava/lang/String;JLr1/M;Lq0/Z;LV1/g;LB4/d;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    invoke-static {v9, p1, p1, v10, p0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_3
    :goto_0
    return-void
.end method

.method public static final b(Lq0/Z;LD4/c;)Ljava/lang/Object;
    .locals 12

    instance-of v0, p1, Lq0/W;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lq0/W;

    iget v1, v0, Lq0/W;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lq0/W;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, Lq0/W;

    invoke-direct {v0, p0, p1}, Lq0/W;-><init>(Lq0/Z;LD4/c;)V

    :goto_0
    iget-object p1, v0, Lq0/W;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lq0/W;->N:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lq0/Z;->m()Lr1/g;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object v7, p1, Lr1/g;->J:Ljava/lang/String;

    if-eqz v7, :cond_5

    iget-object p1, p0, Lq0/Z;->v:Lr1/M;

    if-eqz p1, :cond_5

    iget-object v2, p0, Lq0/Z;->i:Lq0/r;

    if-eqz v2, :cond_5

    iget-object v5, p0, Lq0/Z;->b:LV1/g;

    const/16 v6, 0x20

    iget-wide v8, p1, Lr1/M;->a:J

    shr-long v10, v8, v6

    long-to-int p1, v10

    invoke-virtual {v5, p1}, LV1/g;->a(I)I

    iget-object p0, p0, Lq0/Z;->b:LV1/g;

    const-wide v5, 0xffffffffL

    and-long/2addr v5, v8

    long-to-int v5, v5

    invoke-virtual {p0, v5}, LV1/g;->a(I)I

    invoke-static {p1, v5}, Lr1/D;->b(II)J

    move-result-wide v8

    iput v4, v0, Lq0/W;->N:I

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v8, v9}, Lr1/M;->c(J)Z

    move-result p0

    if-eqz p0, :cond_4

    :goto_1
    move-object p0, v3

    goto :goto_2

    :cond_4
    new-instance p0, Lq0/m;

    const/4 v10, 0x0

    move-object v5, p0

    move-object v6, v2

    invoke-direct/range {v5 .. v10}, Lq0/m;-><init>(Lq0/r;Ljava/lang/String;JLB4/d;)V

    new-instance p1, Lq0/p;

    const/4 v4, 0x0

    invoke-direct {p1, v2, p0, v4}, Lq0/p;-><init>(Lq0/r;LK4/e;LB4/d;)V

    iget-object p0, v2, Lq0/r;->a:LB4/i;

    invoke-static {p0, p1, v0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p0

    :goto_2
    if-ne p0, v1, :cond_5

    goto :goto_4

    :cond_5
    :goto_3
    move-object v1, v3

    :goto_4
    return-object v1
.end method

.method public static final c(Lq0/Z;Lw1/u;JZZLD/c;Z)J
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p5

    sget-object v3, Lq0/h;->I:Lq0/h;

    const/4 v6, 0x0

    iget-object v7, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v7, :cond_2b

    invoke-virtual {v7}, Lf0/T;->d()Lf0/v0;

    move-result-object v7

    if-nez v7, :cond_0

    goto/16 :goto_18

    :cond_0
    iget-object v8, v0, Lq0/Z;->b:LV1/g;

    iget-wide v9, v1, Lw1/u;->b:J

    sget v11, Lr1/M;->c:I

    const/16 v11, 0x20

    shr-long/2addr v9, v11

    long-to-int v9, v9

    invoke-virtual {v8, v9}, LV1/g;->a(I)I

    iget-object v8, v0, Lq0/Z;->b:LV1/g;

    iget-wide v12, v1, Lw1/u;->b:J

    const-wide v14, 0xffffffffL

    and-long v4, v12, v14

    long-to-int v4, v4

    invoke-virtual {v8, v4}, LV1/g;->a(I)I

    invoke-static {v9, v4}, Lr1/D;->b(II)J

    move-result-wide v4

    move-wide/from16 v8, p2

    invoke-virtual {v7, v8, v9, v6}, Lf0/v0;->b(JZ)I

    move-result v8

    if-nez v2, :cond_1

    if-eqz p4, :cond_2

    :cond_1
    move-object/from16 v16, v7

    goto :goto_0

    :cond_2
    move-object/from16 v16, v7

    shr-long v6, v4, v11

    long-to-int v6, v6

    goto :goto_1

    :goto_0
    move v6, v8

    :goto_1
    if-eqz v2, :cond_4

    if-eqz p4, :cond_3

    goto :goto_2

    :cond_3
    and-long v9, v4, v14

    long-to-int v9, v9

    goto :goto_3

    :cond_4
    :goto_2
    move v9, v8

    :goto_3
    iget-object v10, v0, Lq0/Z;->u:LT3/h;

    const/4 v7, -0x1

    if-nez p4, :cond_6

    if-eqz v10, :cond_6

    iget v14, v0, Lq0/Z;->s:I

    if-ne v14, v7, :cond_5

    goto :goto_4

    :cond_5
    move v7, v14

    :cond_6
    :goto_4
    new-instance v14, LT3/h;

    move-object/from16 v15, v16

    iget-object v15, v15, Lf0/v0;->a:Lr1/J;

    if-eqz p4, :cond_7

    move-object/from16 v21, v3

    move-wide/from16 v19, v12

    move-object/from16 v22, v14

    const/4 v11, 0x0

    goto :goto_5

    :cond_7
    new-instance v11, Lq0/w;

    new-instance v1, Lq0/v;

    move-wide/from16 v19, v12

    const/16 v16, 0x20

    shr-long v12, v4, v16

    long-to-int v12, v12

    invoke-static {v15, v12}, LP3/n0;->a(Lr1/J;I)LC1/j;

    move-result-object v13

    move-object/from16 v21, v3

    const-wide/16 v2, 0x1

    invoke-direct {v1, v13, v12, v2, v3}, Lq0/v;-><init>(LC1/j;IJ)V

    new-instance v12, Lq0/v;

    const-wide v17, 0xffffffffL

    and-long v2, v4, v17

    long-to-int v2, v2

    invoke-static {v15, v2}, LP3/n0;->a(Lr1/J;I)LC1/j;

    move-result-object v3

    move-object/from16 v22, v14

    const-wide/16 v13, 0x1

    invoke-direct {v12, v3, v2, v13, v14}, Lq0/v;-><init>(LC1/j;IJ)V

    invoke-static {v4, v5}, Lr1/M;->g(J)Z

    move-result v2

    invoke-direct {v11, v1, v12, v2}, Lq0/w;-><init>(Lq0/v;Lq0/v;Z)V

    :goto_5
    new-instance v1, Lq0/t;

    invoke-direct {v1, v6, v9, v7, v15}, Lq0/t;-><init>(IIILr1/J;)V

    move/from16 v2, p5

    move-object/from16 v3, v22

    invoke-direct {v3, v2, v11, v1}, LT3/h;-><init>(ZLq0/w;Lq0/t;)V

    if-eqz v11, :cond_9

    if-eqz v10, :cond_9

    iget-boolean v1, v10, LT3/h;->J:Z

    if-ne v2, v1, :cond_9

    iget-object v1, v10, LT3/h;->L:Ljava/lang/Object;

    check-cast v1, Lq0/t;

    iget v2, v1, Lq0/t;->b:I

    if-ne v6, v2, :cond_9

    iget v1, v1, Lq0/t;->c:I

    if-eq v9, v1, :cond_8

    goto :goto_6

    :cond_8
    move-wide/from16 v12, v19

    goto/16 :goto_19

    :cond_9
    :goto_6
    iput-object v3, v0, Lq0/Z;->u:LT3/h;

    iput v8, v0, Lq0/Z;->s:I

    move-object/from16 v1, p6

    iget v1, v1, LD/c;->I:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v3, LT3/h;->K:Ljava/lang/Object;

    check-cast v1, Lq0/w;

    if-nez v1, :cond_a

    sget-object v1, Lq0/x;->c:Lq0/x;

    invoke-static {v3, v1}, LP3/l0;->a(LT3/h;Lq0/g;)Lq0/w;

    move-result-object v1

    goto/16 :goto_11

    :cond_a
    iget-object v2, v3, LT3/h;->L:Ljava/lang/Object;

    check-cast v2, Lq0/t;

    iget-boolean v4, v3, LT3/h;->J:Z

    iget-object v5, v1, Lq0/w;->b:Lq0/v;

    iget-object v6, v1, Lq0/w;->a:Lq0/v;

    if-eqz v4, :cond_b

    invoke-static {v3, v2, v6}, LP3/l0;->b(LT3/h;Lq0/t;Lq0/v;)Lq0/v;

    move-result-object v2

    move-object v4, v5

    move-object v5, v6

    move-object v6, v2

    goto :goto_7

    :cond_b
    invoke-static {v3, v2, v5}, LP3/l0;->b(LT3/h;Lq0/t;Lq0/v;)Lq0/v;

    move-result-object v2

    move-object v4, v2

    :goto_7
    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto/16 :goto_11

    :cond_c
    invoke-virtual {v3}, LT3/h;->o()Lq0/h;

    move-result-object v1

    move-object/from16 v2, v21

    if-eq v1, v2, :cond_e

    invoke-virtual {v3}, LT3/h;->o()Lq0/h;

    move-result-object v1

    sget-object v2, Lq0/h;->K:Lq0/h;

    if-ne v1, v2, :cond_d

    iget v1, v6, Lq0/v;->b:I

    iget v2, v4, Lq0/v;->b:I

    if-le v1, v2, :cond_d

    goto :goto_8

    :cond_d
    const/4 v1, 0x0

    goto :goto_9

    :cond_e
    :goto_8
    const/4 v1, 0x1

    :goto_9
    new-instance v2, Lq0/w;

    invoke-direct {v2, v6, v4, v1}, Lq0/w;-><init>(Lq0/v;Lq0/v;Z)V

    iget-object v1, v2, Lq0/w;->b:Lq0/v;

    iget-object v4, v2, Lq0/w;->a:Lq0/v;

    iget-object v5, v3, LT3/h;->L:Ljava/lang/Object;

    check-cast v5, Lq0/t;

    iget-wide v6, v4, Lq0/v;->c:J

    iget-wide v8, v1, Lq0/v;->c:J

    cmp-long v6, v6, v8

    if-nez v6, :cond_f

    iget v6, v4, Lq0/v;->b:I

    iget v7, v1, Lq0/v;->b:I

    if-ne v6, v7, :cond_13

    goto :goto_d

    :cond_f
    iget-boolean v6, v2, Lq0/w;->c:Z

    if-eqz v6, :cond_10

    move-object v7, v4

    goto :goto_a

    :cond_10
    move-object v7, v1

    :goto_a
    iget v7, v7, Lq0/v;->b:I

    if-eqz v7, :cond_11

    goto :goto_c

    :cond_11
    if-eqz v6, :cond_12

    move-object v6, v1

    goto :goto_b

    :cond_12
    move-object v6, v4

    :goto_b
    iget-object v7, v5, Lq0/t;->e:Ljava/lang/Object;

    check-cast v7, Lr1/J;

    iget-object v7, v7, Lr1/J;->a:Lr1/I;

    iget-object v7, v7, Lr1/I;->a:Lr1/g;

    iget-object v7, v7, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    iget v6, v6, Lq0/v;->b:I

    if-eq v7, v6, :cond_14

    :cond_13
    :goto_c
    move-object v1, v2

    goto/16 :goto_11

    :cond_14
    :goto_d
    iget-object v6, v5, Lq0/t;->e:Ljava/lang/Object;

    check-cast v6, Lr1/J;

    iget-object v6, v6, Lr1/J;->a:Lr1/I;

    iget-object v6, v6, Lr1/I;->a:Lr1/g;

    iget-object v6, v6, Lr1/g;->J:Ljava/lang/String;

    iget-object v7, v3, LT3/h;->K:Ljava/lang/Object;

    check-cast v7, Lq0/w;

    if-eqz v7, :cond_13

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_15

    goto :goto_c

    :cond_15
    iget-object v6, v5, Lq0/t;->e:Ljava/lang/Object;

    check-cast v6, Lr1/J;

    iget-object v6, v6, Lr1/J;->a:Lr1/I;

    iget-object v6, v6, Lr1/I;->a:Lr1/g;

    iget-object v6, v6, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v11, 0x2

    iget-boolean v3, v3, LT3/h;->J:Z

    iget v12, v5, Lq0/t;->b:I

    if-nez v12, :cond_17

    const/4 v9, 0x0

    invoke-static {v9, v6}, Lf0/O;->m(ILjava/lang/String;)I

    move-result v6

    if-eqz v3, :cond_16

    invoke-static {v4, v5, v6}, LP3/l0;->d(Lq0/v;Lq0/t;I)Lq0/v;

    move-result-object v1

    const/4 v10, 0x0

    const/4 v13, 0x1

    invoke-static {v2, v1, v10, v13, v11}, Lq0/w;->a(Lq0/w;Lq0/v;Lq0/v;ZI)Lq0/w;

    move-result-object v1

    goto/16 :goto_11

    :cond_16
    const/4 v10, 0x0

    const/4 v13, 0x1

    invoke-static {v1, v5, v6}, LP3/l0;->d(Lq0/v;Lq0/t;I)Lq0/v;

    move-result-object v1

    invoke-static {v2, v10, v1, v9, v13}, Lq0/w;->a(Lq0/w;Lq0/v;Lq0/v;ZI)Lq0/w;

    move-result-object v1

    goto/16 :goto_11

    :cond_17
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x1

    if-ne v12, v8, :cond_19

    invoke-static {v8, v6}, Lf0/O;->p(ILjava/lang/String;)I

    move-result v6

    if-eqz v3, :cond_18

    invoke-static {v4, v5, v6}, LP3/l0;->d(Lq0/v;Lq0/t;I)Lq0/v;

    move-result-object v1

    invoke-static {v2, v1, v10, v9, v11}, Lq0/w;->a(Lq0/w;Lq0/v;Lq0/v;ZI)Lq0/w;

    move-result-object v1

    goto :goto_11

    :cond_18
    invoke-static {v1, v5, v6}, LP3/l0;->d(Lq0/v;Lq0/t;I)Lq0/v;

    move-result-object v1

    invoke-static {v2, v10, v1, v13, v13}, Lq0/w;->a(Lq0/w;Lq0/v;Lq0/v;ZI)Lq0/w;

    move-result-object v1

    goto :goto_11

    :cond_19
    iget-boolean v7, v7, Lq0/w;->c:Z

    if-ne v7, v13, :cond_1a

    const/4 v7, 0x1

    goto :goto_e

    :cond_1a
    const/4 v7, 0x0

    :goto_e
    xor-int v8, v3, v7

    if-eqz v8, :cond_1b

    invoke-static {v12, v6}, Lf0/O;->p(ILjava/lang/String;)I

    move-result v6

    goto :goto_f

    :cond_1b
    invoke-static {v12, v6}, Lf0/O;->m(ILjava/lang/String;)I

    move-result v6

    :goto_f
    if-eqz v3, :cond_1c

    invoke-static {v4, v5, v6}, LP3/l0;->d(Lq0/v;Lq0/t;I)Lq0/v;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v2, v1, v3, v7, v11}, Lq0/w;->a(Lq0/w;Lq0/v;Lq0/v;ZI)Lq0/w;

    move-result-object v1

    goto :goto_11

    :cond_1c
    const/4 v3, 0x0

    invoke-static {v1, v5, v6}, LP3/l0;->d(Lq0/v;Lq0/t;I)Lq0/v;

    move-result-object v1

    const/4 v4, 0x1

    invoke-static {v2, v3, v1, v7, v4}, Lq0/w;->a(Lq0/w;Lq0/v;Lq0/v;ZI)Lq0/w;

    move-result-object v1

    goto :goto_11

    :pswitch_0
    sget-object v1, Lq0/x;->b:Lq0/x;

    invoke-static {v3, v1}, LP3/l0;->a(LT3/h;Lq0/g;)Lq0/w;

    move-result-object v1

    goto :goto_11

    :pswitch_1
    sget-object v1, Lq0/x;->c:Lq0/x;

    invoke-static {v3, v1}, LP3/l0;->a(LT3/h;Lq0/g;)Lq0/w;

    move-result-object v1

    goto :goto_11

    :pswitch_2
    move-object/from16 v2, v21

    new-instance v1, Lq0/w;

    iget-object v4, v3, LT3/h;->L:Ljava/lang/Object;

    check-cast v4, Lq0/t;

    iget v5, v4, Lq0/t;->b:I

    invoke-virtual {v4, v5}, Lq0/t;->a(I)Lq0/v;

    move-result-object v5

    iget v6, v4, Lq0/t;->c:I

    invoke-virtual {v4, v6}, Lq0/t;->a(I)Lq0/v;

    move-result-object v4

    invoke-virtual {v3}, LT3/h;->o()Lq0/h;

    move-result-object v3

    if-ne v3, v2, :cond_1d

    const/4 v2, 0x1

    goto :goto_10

    :cond_1d
    const/4 v2, 0x0

    :goto_10
    invoke-direct {v1, v5, v4, v2}, Lq0/w;-><init>(Lq0/v;Lq0/v;Z)V

    :goto_11
    iget-object v2, v0, Lq0/Z;->b:LV1/g;

    iget-object v3, v1, Lq0/w;->a:Lq0/v;

    iget v3, v3, Lq0/v;->b:I

    invoke-virtual {v2, v3}, LV1/g;->b(I)I

    iget-object v2, v0, Lq0/Z;->b:LV1/g;

    iget-object v1, v1, Lq0/w;->b:Lq0/v;

    iget v1, v1, Lq0/v;->b:I

    invoke-virtual {v2, v1}, LV1/g;->b(I)I

    invoke-static {v3, v1}, Lr1/D;->b(II)J

    move-result-wide v1

    move-wide/from16 v3, v19

    invoke-static {v1, v2, v3, v4}, Lr1/M;->b(JJ)Z

    move-result v5

    if-eqz v5, :cond_1e

    move-wide v12, v3

    goto/16 :goto_19

    :cond_1e
    invoke-static {v1, v2}, Lr1/M;->g(J)Z

    move-result v5

    invoke-static {v3, v4}, Lr1/M;->g(J)Z

    move-result v6

    if-eq v5, v6, :cond_1f

    const-wide v5, 0xffffffffL

    and-long/2addr v5, v1

    long-to-int v5, v5

    const/16 v6, 0x20

    shr-long v6, v1, v6

    long-to-int v6, v6

    invoke-static {v5, v6}, Lr1/D;->b(II)J

    move-result-wide v5

    invoke-static {v5, v6, v3, v4}, Lr1/M;->b(JJ)Z

    move-result v5

    if-eqz v5, :cond_1f

    const/4 v5, 0x1

    goto :goto_12

    :cond_1f
    const/4 v5, 0x0

    :goto_12
    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result v6

    if-eqz v6, :cond_20

    invoke-static {v3, v4}, Lr1/M;->c(J)Z

    move-result v3

    if-eqz v3, :cond_20

    move-object/from16 v4, p1

    const/4 v3, 0x1

    goto :goto_13

    :cond_20
    move-object/from16 v4, p1

    const/4 v3, 0x0

    :goto_13
    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    if-eqz p7, :cond_21

    iget-object v6, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_21

    if-nez v5, :cond_21

    if-nez v3, :cond_21

    iget-object v3, v0, Lq0/Z;->j:LW0/a;

    if-eqz v3, :cond_21

    invoke-interface {v3}, LW0/a;->a()V

    :cond_21
    invoke-static {v4, v1, v2}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object v3

    iget-object v4, v0, Lq0/Z;->c:LK4/c;

    invoke-interface {v4, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lr1/M;

    invoke-direct {v3, v1, v2}, Lr1/M;-><init>(J)V

    iput-object v3, v0, Lq0/Z;->v:Lr1/M;

    if-nez p7, :cond_22

    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    invoke-virtual {v0, v3}, Lq0/Z;->t(Z)V

    :cond_22
    iget-object v3, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v3, :cond_23

    invoke-static/range {p7 .. p7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget-object v3, v3, Lf0/T;->q:Lv0/g0;

    invoke-virtual {v3, v4}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_23
    iget-object v3, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v3, :cond_25

    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result v4

    if-nez v4, :cond_24

    const/4 v4, 0x1

    invoke-static {v0, v4}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result v5

    if-eqz v5, :cond_24

    const/4 v4, 0x1

    goto :goto_14

    :cond_24
    const/4 v4, 0x0

    :goto_14
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget-object v3, v3, Lf0/T;->m:Lv0/g0;

    invoke-virtual {v3, v4}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_25
    iget-object v3, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v3, :cond_28

    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result v4

    if-nez v4, :cond_26

    const/4 v4, 0x0

    invoke-static {v0, v4}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x1

    goto :goto_15

    :cond_26
    const/4 v4, 0x0

    :cond_27
    move v5, v4

    :goto_15
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-object v3, v3, Lf0/T;->n:Lv0/g0;

    invoke-virtual {v3, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_16

    :cond_28
    const/4 v4, 0x0

    :goto_16
    iget-object v3, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v3, :cond_2a

    invoke-static {v1, v2}, Lr1/M;->c(J)Z

    move-result v5

    if-eqz v5, :cond_29

    const/4 v5, 0x1

    invoke-static {v0, v5}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_17

    :cond_29
    move v5, v4

    :goto_17
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v3, v3, Lf0/T;->o:Lv0/g0;

    invoke-virtual {v3, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_2a
    move-wide v12, v1

    goto :goto_19

    :cond_2b
    :goto_18
    sget-wide v12, Lr1/M;->b:J

    :goto_19
    return-wide v12

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static e(Lr1/g;J)Lw1/u;
    .locals 2

    new-instance v0, Lw1/u;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lw1/u;-><init>(Lr1/g;JLr1/M;)V

    return-object v0
.end method


# virtual methods
.method public final d(Z)LU4/o0;
    .locals 4

    iget-object v0, p0, Lq0/Z;->h:LU4/w;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v2, LU4/x;->L:LU4/x;

    new-instance v3, Lq0/Q;

    invoke-direct {v3, p0, p1, v1}, Lq0/Q;-><init>(Lq0/Z;ZLB4/d;)V

    const/4 p1, 0x1

    invoke-static {v0, v1, v2, v3, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v1

    :cond_0
    return-object v1
.end method

.method public final f()V
    .locals 5

    iget-object v0, p0, Lq0/Z;->h:LU4/w;

    if-eqz v0, :cond_0

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, Lq0/T;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lq0/T;-><init>(Lq0/Z;LB4/d;)V

    const/4 v4, 0x1

    invoke-static {v0, v3, v1, v2, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_0
    return-void
.end method

.method public final g(LN0/b;)V
    .locals 6

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-wide v0, v0, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    iget-object v2, p0, Lq0/Z;->b:LV1/g;

    const/4 v3, 0x1

    iget-wide v4, p1, LN0/b;->a:J

    invoke-virtual {v0, v4, v5, v3}, Lf0/v0;->b(JZ)I

    move-result v0

    invoke-virtual {v2, v0}, LV1/g;->b(I)I

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-wide v2, v0, Lw1/u;->b:J

    invoke-static {v2, v3}, Lr1/M;->e(J)I

    move-result v0

    :goto_1
    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    invoke-static {v0, v0}, Lr1/D;->b(II)J

    move-result-wide v3

    const/4 v0, 0x5

    invoke-static {v2, v1, v3, v4, v0}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object v0

    iget-object v1, p0, Lq0/Z;->c:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lr1/M;

    iget-wide v2, v0, Lw1/u;->b:J

    invoke-direct {v1, v2, v3}, Lr1/M;-><init>(J)V

    iput-object v1, p0, Lq0/Z;->v:Lr1/M;

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object p1

    iget-object p1, p1, Lw1/u;->a:Lr1/g;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    sget-object p1, Lf0/G;->K:Lf0/G;

    goto :goto_2

    :cond_3
    sget-object p1, Lf0/G;->I:Lf0/G;

    :goto_2
    invoke-virtual {p0, p1}, Lq0/Z;->q(Lf0/G;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lq0/Z;->t(Z)V

    return-void
.end method

.method public final h(Z)V
    .locals 1

    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf0/T;->b()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lq0/Z;->k:LM0/r;

    if-eqz v0, :cond_0

    invoke-static {v0}, LM0/r;->b(LM0/r;)V

    :cond_0
    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iput-object v0, p0, Lq0/Z;->t:Lw1/u;

    invoke-virtual {p0, p1}, Lq0/Z;->t(Z)V

    sget-object p1, Lf0/G;->J:Lf0/G;

    invoke-virtual {p0, p1}, Lq0/Z;->q(Lf0/G;)V

    return-void
.end method

.method public final i()LN0/b;
    .locals 1

    iget-object v0, p0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/b;

    return-object v0
.end method

.method public final j()Z
    .locals 1

    iget-object v0, p0, Lq0/Z;->m:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final k(Z)J
    .locals 12

    const/4 v0, 0x1

    iget-object v1, p0, Lq0/Z;->d:Lf0/T;

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lf0/T;->d()Lf0/v0;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v1, v1, Lf0/v0;->a:Lr1/J;

    invoke-virtual {p0}, Lq0/Z;->m()Lr1/g;

    move-result-object v4

    if-nez v4, :cond_0

    return-wide v2

    :cond_0
    iget-object v5, v1, Lr1/J;->a:Lr1/I;

    iget-object v5, v5, Lr1/I;->a:Lr1/g;

    iget-object v5, v5, Lr1/g;->J:Ljava/lang/String;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    return-wide v2

    :cond_1
    const-wide v4, 0xffffffffL

    const/16 v6, 0x20

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v7

    if-eqz p1, :cond_2

    iget-wide v7, v7, Lw1/u;->b:J

    sget v9, Lr1/M;->c:I

    shr-long/2addr v7, v6

    :goto_0
    long-to-int v7, v7

    goto :goto_1

    :cond_2
    iget-wide v7, v7, Lw1/u;->b:J

    sget v9, Lr1/M;->c:I

    and-long/2addr v7, v4

    goto :goto_0

    :goto_1
    iget-object v8, p0, Lq0/Z;->b:LV1/g;

    invoke-virtual {v8, v7}, LV1/g;->a(I)I

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v8

    iget-wide v8, v8, Lw1/u;->b:J

    invoke-static {v8, v9}, Lr1/M;->g(J)Z

    move-result v8

    iget-object v9, v1, Lr1/J;->b:Lr1/o;

    invoke-virtual {v9, v7}, Lr1/o;->d(I)I

    move-result v10

    iget v11, v9, Lr1/o;->f:I

    if-lt v10, v11, :cond_3

    goto/16 :goto_6

    :cond_3
    const/4 v2, 0x0

    if-eqz p1, :cond_4

    if-eqz v8, :cond_5

    :cond_4
    if-nez p1, :cond_6

    if-eqz v8, :cond_6

    :cond_5
    move p1, v7

    goto :goto_2

    :cond_6
    add-int/lit8 p1, v7, -0x1

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_2
    invoke-virtual {v1, p1}, Lr1/J;->a(I)LC1/j;

    move-result-object p1

    invoke-virtual {v1, v7}, Lr1/J;->h(I)LC1/j;

    move-result-object v3

    if-ne p1, v3, :cond_7

    goto :goto_3

    :cond_7
    move v0, v2

    :goto_3
    invoke-virtual {v9, v7}, Lr1/o;->m(I)V

    iget-object p1, v9, Lr1/o;->a:LK/d;

    iget-object p1, p1, LK/d;->J:Ljava/lang/Object;

    check-cast p1, Lr1/g;

    iget-object p1, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iget-object v3, v9, Lr1/o;->h:Ljava/util/ArrayList;

    if-ne v7, p1, :cond_8

    invoke-static {v3}, LP3/v5;->c(Ljava/util/List;)I

    move-result p1

    goto :goto_4

    :cond_8
    invoke-static {v7, v3}, Lr1/D;->f(ILjava/util/List;)I

    move-result p1

    :goto_4
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr1/q;

    iget-object v3, p1, Lr1/q;->a:Lr1/a;

    invoke-virtual {p1, v7}, Lr1/q;->d(I)I

    move-result p1

    iget-object v3, v3, Lr1/a;->d:Ls1/j;

    if-eqz v0, :cond_9

    invoke-virtual {v3, p1, v2}, Ls1/j;->h(IZ)F

    move-result p1

    goto :goto_5

    :cond_9
    invoke-virtual {v3, p1, v2}, Ls1/j;->i(IZ)F

    move-result p1

    :goto_5
    iget-wide v0, v1, Lr1/J;->c:J

    shr-long v2, v0, v6

    long-to-int v2, v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-static {p1, v3, v2}, LO3/y3;->d(FFF)F

    move-result p1

    invoke-virtual {v9, v10}, Lr1/o;->b(I)F

    move-result v2

    and-long/2addr v0, v4

    long-to-int v0, v0

    int-to-float v0, v0

    invoke-static {v2, v3, v0}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v1, p1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v7, p1

    shl-long v0, v1, v6

    and-long v2, v7, v4

    or-long/2addr v2, v0

    :cond_a
    :goto_6
    return-wide v2
.end method

.method public final l()Z
    .locals 2

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v0

    iget-wide v0, v0, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final m()Lr1/g;
    .locals 1

    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lf0/T;->a:Lf0/c0;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lf0/c0;->a:Lr1/g;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final n()Lw1/u;
    .locals 1

    iget-object v0, p0, Lq0/Z;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lw1/u;

    return-object v0
.end method

.method public final o()V
    .locals 3

    iget-object v0, p0, Lq0/Z;->x:LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Ll0/h;

    if-eqz v0, :cond_1

    iget-object v1, v0, Ll0/h;->c0:LU4/o0;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    iput-object v2, v0, Ll0/h;->c0:LU4/o0;

    :cond_1
    :goto_0
    return-void
.end method

.method public final p()V
    .locals 5

    iget-object v0, p0, Lq0/Z;->h:LU4/w;

    if-eqz v0, :cond_0

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, Lq0/X;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lq0/X;-><init>(Lq0/Z;LB4/d;)V

    const/4 v4, 0x1

    invoke-static {v0, v3, v1, v2, v4}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_0
    return-void
.end method

.method public final q(Lf0/G;)V
    .locals 2

    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lf0/T;->a()Lf0/G;

    move-result-object v1

    if-ne v1, p1, :cond_0

    const/4 v0, 0x0

    :cond_0
    if-eqz v0, :cond_1

    iget-object v0, v0, Lf0/T;->k:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public final r()V
    .locals 7

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LF0/h;->e()LK4/c;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-static {v0}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v3

    :try_start_0
    invoke-virtual {p0}, Lq0/Z;->j()Z

    move-result v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v4, :cond_1

    iget-object v4, v4, Lf0/T;->q:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_1

    goto :goto_2

    :cond_1
    invoke-static {v0, v3, v2}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iget-object v0, p0, Lq0/Z;->x:LC/f;

    iget-object v0, v0, LC/f;->J:Ljava/lang/Object;

    check-cast v0, Ll0/h;

    if-eqz v0, :cond_5

    iget-boolean v2, v0, LH0/p;->V:Z

    if-eqz v2, :cond_4

    iget-object v2, v0, Ll0/h;->c0:LU4/o0;

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-virtual {v2}, LU4/h0;->d()Z

    move-result v2

    if-ne v2, v3, :cond_2

    goto :goto_1

    :cond_2
    sget-object v2, Lm0/g;->b:Lv0/B;

    invoke-static {v0, v2}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm0/f;

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, LH0/p;->Y0()LU4/w;

    move-result-object v4

    sget-object v5, LU4/x;->L:LU4/x;

    new-instance v6, Ll0/g;

    invoke-direct {v6, v0, v2, v1}, Ll0/g;-><init>(Ll0/h;Lm0/f;LB4/d;)V

    invoke-static {v4, v1, v5, v6, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v1

    iput-object v1, v0, Ll0/h;->c0:LU4/o0;

    :cond_4
    :goto_1
    return-void

    :cond_5
    const-string v0, "ToolbarRequester is not initialized."

    invoke-static {v0}, LX/a;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :catchall_0
    move-exception v1

    goto :goto_3

    :cond_6
    :goto_2
    invoke-static {v0, v3, v2}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    return-void

    :goto_3
    invoke-static {v0, v3, v2}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v1
.end method

.method public final s(LD4/c;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, Lq0/Y;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lq0/Y;

    iget v1, v0, Lq0/Y;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lq0/Y;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, Lq0/Y;

    invoke-direct {v0, p0, p1}, Lq0/Y;-><init>(Lq0/Z;LD4/c;)V

    :goto_0
    iget-object p1, v0, Lq0/Y;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lq0/Y;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, Lq0/Y;->L:Lq0/Z;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lq0/Z;->g:Lh1/i0;

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    iput-object p0, v0, Lq0/Y;->L:Lq0/Z;

    iput v3, v0, Lq0/Y;->O:I

    check-cast p1, Lh1/g;

    iget-object p1, p1, Lh1/g;->a:Lh1/h;

    iget-object p1, p1, Lh1/h;->a:Landroid/content/ClipboardManager;

    invoke-virtual {p1}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v0, Lh1/h0;

    invoke-direct {v0, p1}, Lh1/h0;-><init>(Landroid/content/ClipData;)V

    move-object p1, v0

    goto :goto_1

    :cond_3
    move-object p1, v2

    :goto_1
    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    move-object v0, p0

    :goto_2
    move-object v2, p1

    check-cast v2, Lh1/h0;

    goto :goto_3

    :cond_5
    move-object v0, p0

    :goto_3
    iget-object p1, v0, Lq0/Z;->w:Lv0/g0;

    invoke-virtual {p1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final t(Z)V
    .locals 2

    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-object v0, v0, Lf0/T;->l:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lq0/Z;->r()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lq0/Z;->o()V

    :goto_0
    return-void
.end method
