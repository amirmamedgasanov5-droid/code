.class public final synthetic Lp0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lp0/h;


# direct methods
.method public synthetic constructor <init>(Lp0/h;I)V
    .locals 0

    iput p2, p0, Lp0/f;->I:I

    iput-object p1, p0, Lp0/f;->J:Lp0/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    iget v1, v0, Lp0/f;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, v0, Lp0/f;->J:Lp0/h;

    iget-object v3, v2, Lp0/h;->l0:Lp0/g;

    if-nez v3, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v4, v2, Lp0/h;->h0:LK4/c;

    if-eqz v4, :cond_1

    invoke-interface {v4, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-object v3, v2, Lp0/h;->l0:Lp0/g;

    if-eqz v3, :cond_2

    iput-boolean v1, v3, Lp0/g;->c:Z

    :cond_2
    invoke-static {v2}, Lg1/f;->o(Lg1/B0;)V

    invoke-static {v2}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v2}, Lg1/f;->m(Lg1/p;)V

    const/4 v1, 0x1

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_0
    move-object/from16 v3, p1

    check-cast v3, Lr1/g;

    iget-object v1, v0, Lp0/f;->J:Lp0/h;

    iget-object v2, v1, Lp0/h;->l0:Lp0/g;

    sget-object v10, Ly4/s;->I:Ly4/s;

    if-eqz v2, :cond_5

    iget-object v4, v2, Lp0/g;->b:Lr1/g;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    iput-object v3, v2, Lp0/g;->b:Lr1/g;

    iget-object v2, v2, Lp0/g;->d:Lp0/d;

    if-eqz v2, :cond_6

    iget-object v4, v1, Lp0/h;->X:Lr1/N;

    iget-object v5, v1, Lp0/h;->Y:Lv1/m;

    iget v6, v1, Lp0/h;->a0:I

    iget-boolean v7, v1, Lp0/h;->b0:Z

    iget v8, v1, Lp0/h;->c0:I

    iget v9, v1, Lp0/h;->d0:I

    iput-object v3, v2, Lp0/d;->a:Lr1/g;

    iget-object v3, v2, Lp0/d;->k:Lr1/N;

    invoke-virtual {v4, v3}, Lr1/N;->c(Lr1/N;)Z

    move-result v3

    iput-object v4, v2, Lp0/d;->k:Lr1/N;

    const/4 v4, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x2

    if-nez v3, :cond_4

    iget-wide v13, v2, Lp0/d;->q:J

    shl-long/2addr v13, v12

    iput-wide v13, v2, Lp0/d;->q:J

    iput-object v11, v2, Lp0/d;->l:LK/d;

    iput-object v11, v2, Lp0/d;->n:Lr1/J;

    iput v4, v2, Lp0/d;->p:I

    iput v4, v2, Lp0/d;->o:I

    :cond_4
    iput-object v5, v2, Lp0/d;->b:Lv1/m;

    iput v6, v2, Lp0/d;->c:I

    iput-boolean v7, v2, Lp0/d;->d:Z

    iput v8, v2, Lp0/d;->e:I

    iput v9, v2, Lp0/d;->f:I

    iput-object v10, v2, Lp0/d;->g:Ljava/util/List;

    iget-wide v5, v2, Lp0/d;->q:J

    shl-long/2addr v5, v12

    const-wide/16 v7, 0x2

    or-long/2addr v5, v7

    iput-wide v5, v2, Lp0/d;->q:J

    iput-object v11, v2, Lp0/d;->l:LK/d;

    iput-object v11, v2, Lp0/d;->n:Lr1/J;

    iput v4, v2, Lp0/d;->p:I

    iput v4, v2, Lp0/d;->o:I

    goto :goto_1

    :cond_5
    new-instance v11, Lp0/g;

    iget-object v2, v1, Lp0/h;->W:Lr1/g;

    invoke-direct {v11, v2, v3}, Lp0/g;-><init>(Lr1/g;Lr1/g;)V

    new-instance v12, Lp0/d;

    iget-object v4, v1, Lp0/h;->X:Lr1/N;

    iget-object v5, v1, Lp0/h;->Y:Lv1/m;

    iget v6, v1, Lp0/h;->a0:I

    iget-boolean v7, v1, Lp0/h;->b0:Z

    iget v8, v1, Lp0/h;->c0:I

    iget v9, v1, Lp0/h;->d0:I

    move-object v2, v12

    invoke-direct/range {v2 .. v10}, Lp0/d;-><init>(Lr1/g;Lr1/N;Lv1/m;IZIILjava/util/List;)V

    invoke-virtual {v1}, Lp0/h;->k1()Lp0/d;

    move-result-object v2

    iget-object v2, v2, Lp0/d;->j:LD1/c;

    invoke-virtual {v12, v2}, Lp0/d;->d(LD1/c;)V

    iput-object v12, v11, Lp0/g;->d:Lp0/d;

    iput-object v11, v1, Lp0/h;->l0:Lp0/g;

    :cond_6
    :goto_1
    invoke-static {v1}, Lg1/f;->o(Lg1/B0;)V

    invoke-static {v1}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v1}, Lg1/f;->m(Lg1/p;)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Ljava/util/List;

    iget-object v2, v0, Lp0/f;->J:Lp0/h;

    invoke-virtual {v2}, Lp0/h;->k1()Lp0/d;

    move-result-object v3

    iget-object v3, v3, Lp0/d;->n:Lr1/J;

    if-eqz v3, :cond_8

    new-instance v14, Lr1/I;

    iget-object v4, v3, Lr1/J;->a:Lr1/I;

    iget-object v5, v4, Lr1/I;->a:Lr1/g;

    iget-object v15, v2, Lp0/h;->X:Lr1/N;

    iget-object v2, v2, Lp0/h;->g0:LO0/v;

    if-eqz v2, :cond_7

    invoke-interface {v2}, LO0/v;->p()J

    move-result-wide v6

    :goto_2
    move-wide/from16 v16, v6

    goto :goto_3

    :cond_7
    sget-wide v6, LO0/u;->g:J

    goto :goto_2

    :goto_3
    const/16 v26, 0x0

    const-wide/16 v27, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const v29, 0xfffffe

    invoke-static/range {v15 .. v29}, Lr1/N;->e(Lr1/N;JJLv1/y;Lv1/u;Lv1/n;JLC1/l;IJI)Lr1/N;

    move-result-object v6

    iget-object v11, v4, Lr1/I;->g:LD1/c;

    iget-object v12, v4, Lr1/I;->h:LD1/m;

    iget-object v7, v4, Lr1/I;->c:Ljava/util/List;

    iget v8, v4, Lr1/I;->d:I

    iget-boolean v9, v4, Lr1/I;->e:Z

    iget v10, v4, Lr1/I;->f:I

    iget-object v13, v4, Lr1/I;->i:Lv1/m;

    move-object/from16 p1, v1

    iget-wide v0, v4, Lr1/I;->j:J

    move-object v4, v14

    move-object v2, v14

    move-wide v14, v0

    invoke-direct/range {v4 .. v15}, Lr1/I;-><init>(Lr1/g;Lr1/N;Ljava/util/List;IZILD1/c;LD1/m;Lv1/m;J)V

    new-instance v0, Lr1/J;

    iget-object v1, v3, Lr1/J;->b:Lr1/o;

    iget-wide v3, v3, Lr1/J;->c:J

    invoke-direct {v0, v2, v1, v3, v4}, Lr1/J;-><init>(Lr1/I;Lr1/o;J)V

    move-object/from16 v1, p1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_5

    :cond_9
    const/4 v0, 0x0

    :goto_5
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
