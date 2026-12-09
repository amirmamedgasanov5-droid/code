.class public final synthetic LM0/g;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 7

    iput p7, p0, LM0/g;->I:I

    move-object v0, p0

    move v1, p1

    move v2, p6

    move-object v3, p3

    move-object v4, p2

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/h;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 24

    move-object/from16 v0, p0

    iget v1, v0, LM0/g;->I:I

    packed-switch v1, :pswitch_data_0

    iget-object v1, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v1, Lm0/e;

    invoke-interface {v1}, Lm0/e;->N0()Li0/c;

    move-result-object v1

    return-object v1

    :pswitch_0
    iget-object v1, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    invoke-static {v1}, LO1/a;->g(Landroid/view/View;)V

    :cond_0
    const/16 v3, 0x1d

    const/4 v4, 0x0

    if-lt v2, v3, :cond_2

    invoke-static {v1}, LK1/f;->a(Landroid/view/View;)Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v4, Lk1/a;

    invoke-direct {v4, v2, v1}, Lk1/a;-><init>(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/View;)V

    :cond_2
    :goto_0
    return-object v4

    :pswitch_1
    iget-object v1, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v1, Lb/D;

    invoke-virtual {v1}, Lb/D;->e()V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_2
    iget-object v1, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v1, Lb/D;

    invoke-virtual {v1}, Lb/D;->e()V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_3
    iget-object v1, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v1, LT/N;

    iget-object v1, v1, LT/N;->d0:LM0/v;

    invoke-static {v1}, LM0/v;->p1(LM0/v;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_4
    iget-object v1, v0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v1, LM0/h;

    iget-object v2, v1, LM0/h;->a:LM0/m;

    iget-object v3, v2, LM0/m;->h:LM0/v;

    sget-object v4, LM0/u;->L:LM0/u;

    iget-object v5, v1, LM0/h;->c:LO/M;

    const/4 v10, 0x7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    iget-object v13, v1, LM0/h;->d:LO/M;

    if-nez v3, :cond_6

    iget-object v3, v13, LO/M;->b:[Ljava/lang/Object;

    iget-object v15, v13, LO/M;->a:[J

    array-length v6, v15

    add-int/lit8 v6, v6, -0x2

    if-ltz v6, :cond_13

    const/4 v7, 0x0

    :goto_1
    aget-wide v8, v15, v7

    move-object/from16 v20, v15

    not-long v14, v8

    shl-long/2addr v14, v10

    and-long/2addr v14, v8

    and-long/2addr v14, v11

    cmp-long v14, v14, v11

    if-eqz v14, :cond_5

    sub-int v14, v7, v6

    not-int v14, v14

    ushr-int/lit8 v14, v14, 0x1f

    const/16 v15, 0x8

    rsub-int/lit8 v14, v14, 0x8

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v14, :cond_4

    const-wide/16 v18, 0xff

    and-long v21, v8, v18

    const-wide/16 v16, 0x80

    cmp-long v21, v21, v16

    if-gez v21, :cond_3

    shl-int/lit8 v21, v7, 0x3

    add-int v21, v21, v15

    aget-object v21, v3, v21

    move-object/from16 v11, v21

    check-cast v11, LM0/e;

    invoke-interface {v11, v4}, LM0/e;->W0(LM0/u;)V

    :cond_3
    const/16 v11, 0x8

    shr-long/2addr v8, v11

    add-int/lit8 v15, v15, 0x1

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_2

    :cond_4
    const/16 v11, 0x8

    if-ne v14, v11, :cond_13

    :cond_5
    if-eq v7, v6, :cond_13

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v15, v20

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_1

    :cond_6
    iget-boolean v6, v3, LH0/p;->V:Z

    if-eqz v6, :cond_13

    invoke-virtual {v5, v3}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v3}, LM0/v;->n1()V

    :cond_7
    invoke-virtual {v3}, LM0/v;->m1()LM0/u;

    move-result-object v6

    iget-object v7, v3, LH0/p;->I:LH0/p;

    iget-boolean v7, v7, LH0/p;->V:Z

    if-nez v7, :cond_8

    const-string v7, "visitAncestors called on an unattached node"

    invoke-static {v7}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_8
    iget-object v7, v3, LH0/p;->I:LH0/p;

    invoke-static {v3}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v3

    const/4 v8, 0x0

    :goto_3
    if-eqz v3, :cond_f

    iget-object v9, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v9, v9, Lg1/f0;->f:LH0/p;

    iget v9, v9, LH0/p;->L:I

    and-int/lit16 v9, v9, 0x1400

    if-eqz v9, :cond_d

    :goto_4
    if-eqz v7, :cond_d

    iget v9, v7, LH0/p;->K:I

    and-int/lit16 v11, v9, 0x1400

    if-eqz v11, :cond_c

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_9

    add-int/lit8 v8, v8, 0x1

    :cond_9
    instance-of v9, v7, LM0/e;

    if-eqz v9, :cond_c

    invoke-virtual {v13, v7}, LO/M;->c(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    goto :goto_6

    :cond_a
    const/4 v9, 0x1

    if-gt v8, v9, :cond_b

    move-object v9, v7

    check-cast v9, LM0/e;

    invoke-interface {v9, v6}, LM0/e;->W0(LM0/u;)V

    goto :goto_5

    :cond_b
    move-object v9, v7

    check-cast v9, LM0/e;

    sget-object v11, LM0/u;->J:LM0/u;

    invoke-interface {v9, v11}, LM0/e;->W0(LM0/u;)V

    :goto_5
    invoke-virtual {v13, v7}, LO/M;->l(Ljava/lang/Object;)Z

    :cond_c
    :goto_6
    iget-object v7, v7, LH0/p;->M:LH0/p;

    goto :goto_4

    :cond_d
    invoke-virtual {v3}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    if-eqz v3, :cond_e

    iget-object v7, v3, Lg1/I;->m0:Lg1/f0;

    if-eqz v7, :cond_e

    iget-object v7, v7, Lg1/f0;->e:Lg1/D0;

    goto :goto_3

    :cond_e
    const/4 v7, 0x0

    goto :goto_3

    :cond_f
    iget-object v3, v13, LO/M;->b:[Ljava/lang/Object;

    iget-object v6, v13, LO/M;->a:[J

    array-length v7, v6

    add-int/lit8 v7, v7, -0x2

    if-ltz v7, :cond_13

    const/4 v8, 0x0

    :goto_7
    aget-wide v11, v6, v8

    not-long v14, v11

    shl-long/2addr v14, v10

    and-long/2addr v14, v11

    const-wide v20, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v14, v14, v20

    cmp-long v9, v14, v20

    if-eqz v9, :cond_12

    sub-int v9, v8, v7

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v9, v9, 0x8

    const/4 v14, 0x0

    :goto_8
    if-ge v14, v9, :cond_11

    const-wide/16 v18, 0xff

    and-long v22, v11, v18

    const-wide/16 v16, 0x80

    cmp-long v15, v22, v16

    if-gez v15, :cond_10

    shl-int/lit8 v15, v8, 0x3

    add-int/2addr v15, v14

    aget-object v15, v3, v15

    check-cast v15, LM0/e;

    invoke-interface {v15, v4}, LM0/e;->W0(LM0/u;)V

    :cond_10
    const/16 v15, 0x8

    shr-long/2addr v11, v15

    add-int/lit8 v14, v14, 0x1

    goto :goto_8

    :cond_11
    const/16 v15, 0x8

    const-wide/16 v16, 0x80

    const-wide/16 v18, 0xff

    if-ne v9, v15, :cond_13

    goto :goto_9

    :cond_12
    const/16 v15, 0x8

    const-wide/16 v16, 0x80

    const-wide/16 v18, 0xff

    :goto_9
    if-eq v8, v7, :cond_13

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_13
    iget-object v3, v2, LM0/m;->h:LM0/v;

    if-eqz v3, :cond_14

    iget-object v3, v2, LM0/m;->c:LM0/v;

    invoke-virtual {v3}, LM0/v;->m1()LM0/u;

    move-result-object v3

    if-ne v3, v4, :cond_15

    :cond_14
    invoke-virtual {v2}, LM0/m;->c()V

    :cond_15
    invoke-virtual {v5}, LO/M;->b()V

    invoke-virtual {v13}, LO/M;->b()V

    const/4 v2, 0x0

    iput-boolean v2, v1, LM0/h;->e:Z

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
