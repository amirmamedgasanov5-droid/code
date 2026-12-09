.class public final synthetic Lp0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lp0/k;


# direct methods
.method public synthetic constructor <init>(Lp0/k;I)V
    .locals 0

    iput p2, p0, Lp0/i;->I:I

    iput-object p1, p0, Lp0/i;->J:Lp0/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    iget v1, v0, Lp0/i;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, v0, Lp0/i;->J:Lp0/k;

    iget-object v3, v2, Lp0/k;->h0:Lp0/j;

    if-nez v3, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iput-boolean v1, v3, Lp0/j;->c:Z

    invoke-static {v2}, Lg1/f;->o(Lg1/B0;)V

    invoke-static {v2}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v2}, Lg1/f;->m(Lg1/p;)V

    const/4 v1, 0x1

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Lr1/g;

    iget-object v3, v1, Lr1/g;->J:Ljava/lang/String;

    iget-object v1, v0, Lp0/i;->J:Lp0/k;

    iget-object v2, v1, Lp0/k;->h0:Lp0/j;

    if-eqz v2, :cond_2

    iget-object v4, v2, Lp0/j;->b:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    iput-object v3, v2, Lp0/j;->b:Ljava/lang/String;

    iget-object v2, v2, Lp0/j;->d:Lp0/e;

    if-eqz v2, :cond_3

    iget-object v4, v1, Lp0/k;->X:Lr1/N;

    iget-object v5, v1, Lp0/k;->Y:Lv1/m;

    iget v6, v1, Lp0/k;->Z:I

    iget-boolean v7, v1, Lp0/k;->a0:Z

    iget v8, v1, Lp0/k;->b0:I

    iget v9, v1, Lp0/k;->c0:I

    iput-object v3, v2, Lp0/e;->a:Ljava/lang/String;

    iput-object v4, v2, Lp0/e;->b:Lr1/N;

    iput-object v5, v2, Lp0/e;->c:Lv1/m;

    iput v6, v2, Lp0/e;->d:I

    iput-boolean v7, v2, Lp0/e;->e:Z

    iput v8, v2, Lp0/e;->f:I

    iput v9, v2, Lp0/e;->g:I

    iget-wide v3, v2, Lp0/e;->s:J

    const/4 v5, 0x2

    shl-long/2addr v3, v5

    const-wide/16 v5, 0x2

    or-long/2addr v3, v5

    iput-wide v3, v2, Lp0/e;->s:J

    invoke-virtual {v2}, Lp0/e;->c()V

    goto :goto_1

    :cond_2
    new-instance v10, Lp0/j;

    iget-object v2, v1, Lp0/k;->W:Ljava/lang/String;

    invoke-direct {v10, v2, v3}, Lp0/j;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lp0/e;

    iget-object v4, v1, Lp0/k;->X:Lr1/N;

    iget-object v5, v1, Lp0/k;->Y:Lv1/m;

    iget v6, v1, Lp0/k;->Z:I

    iget-boolean v7, v1, Lp0/k;->a0:Z

    iget v8, v1, Lp0/k;->b0:I

    iget v9, v1, Lp0/k;->c0:I

    move-object v2, v11

    invoke-direct/range {v2 .. v9}, Lp0/e;-><init>(Ljava/lang/String;Lr1/N;Lv1/m;IZII)V

    invoke-virtual {v1}, Lp0/k;->k1()Lp0/e;

    move-result-object v2

    iget-object v2, v2, Lp0/e;->i:Le1/q;

    invoke-virtual {v11, v2}, Lp0/e;->d(Le1/q;)V

    iput-object v11, v10, Lp0/j;->d:Lp0/e;

    iput-object v10, v1, Lp0/k;->h0:Lp0/j;

    :cond_3
    :goto_1
    invoke-static {v1}, Lg1/f;->o(Lg1/B0;)V

    invoke-static {v1}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v1}, Lg1/f;->m(Lg1/p;)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Ljava/util/List;

    iget-object v2, v0, Lp0/i;->J:Lp0/k;

    invoke-virtual {v2}, Lp0/k;->k1()Lp0/e;

    move-result-object v3

    iget-object v4, v2, Lp0/k;->X:Lr1/N;

    iget-object v2, v2, Lp0/k;->d0:LO0/v;

    if-eqz v2, :cond_4

    invoke-interface {v2}, LO0/v;->p()J

    move-result-wide v5

    goto :goto_2

    :cond_4
    sget-wide v5, LO0/u;->g:J

    :goto_2
    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const v18, 0xfffffe

    invoke-static/range {v4 .. v18}, Lr1/N;->e(Lr1/N;JJLv1/y;Lv1/u;Lv1/n;JLC1/l;IJI)Lr1/N;

    move-result-object v2

    iget-object v4, v3, Lp0/e;->o:LD1/m;

    if-nez v4, :cond_5

    :goto_3
    const/4 v8, 0x0

    goto/16 :goto_4

    :cond_5
    iget-object v6, v3, Lp0/e;->i:Le1/q;

    if-nez v6, :cond_6

    goto :goto_3

    :cond_6
    new-instance v7, Lr1/g;

    iget-object v8, v3, Lp0/e;->a:Ljava/lang/String;

    invoke-direct {v7, v8}, Lr1/g;-><init>(Ljava/lang/String;)V

    iget-object v8, v3, Lp0/e;->j:Lr1/a;

    if-nez v8, :cond_7

    goto :goto_3

    :cond_7
    iget-object v8, v3, Lp0/e;->n:Lr1/s;

    if-nez v8, :cond_8

    goto :goto_3

    :cond_8
    iget-wide v8, v3, Lp0/e;->p:J

    const-wide v10, -0x1fffffffdL

    and-long v14, v8, v10

    new-instance v8, Lr1/J;

    new-instance v9, Lr1/I;

    sget-object v10, Ly4/s;->I:Ly4/s;

    iget v11, v3, Lp0/e;->f:I

    iget-boolean v12, v3, Lp0/e;->e:Z

    iget v13, v3, Lp0/e;->d:I

    iget-object v5, v3, Lp0/e;->c:Lv1/m;

    move-object/from16 v19, v9

    move-object/from16 v20, v7

    move-object/from16 v21, v2

    move-object/from16 v22, v10

    move/from16 v23, v11

    move/from16 v24, v12

    move/from16 v25, v13

    move-object/from16 v26, v6

    move-object/from16 v27, v4

    move-object/from16 v28, v5

    move-wide/from16 v29, v14

    invoke-direct/range {v19 .. v30}, Lr1/I;-><init>(Lr1/g;Lr1/N;Ljava/util/List;IZILD1/c;LD1/m;Lv1/m;J)V

    new-instance v4, Lr1/o;

    new-instance v13, LK/d;

    move-object/from16 v19, v13

    move-object/from16 v23, v6

    move-object/from16 v24, v5

    invoke-direct/range {v19 .. v24}, LK/d;-><init>(Lr1/g;Lr1/N;Ljava/util/List;LD1/c;Lv1/m;)V

    iget v2, v3, Lp0/e;->f:I

    iget v5, v3, Lp0/e;->d:I

    move-object v12, v4

    move/from16 v16, v2

    move/from16 v17, v5

    invoke-direct/range {v12 .. v17}, Lr1/o;-><init>(LK/d;JII)V

    iget-wide v2, v3, Lp0/e;->l:J

    invoke-direct {v8, v9, v4, v2, v3}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    :goto_4
    if-eqz v8, :cond_9

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v8

    goto :goto_5

    :cond_9
    const/4 v5, 0x0

    :goto_5
    if-eqz v5, :cond_a

    const/4 v1, 0x1

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
