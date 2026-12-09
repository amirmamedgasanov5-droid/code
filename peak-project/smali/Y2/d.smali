.class public final synthetic LY2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LY2/d;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    const-string v1, "exercise/{name}"

    const-string v2, "home"

    const/4 v3, -0x1

    const-string v5, "$this$navigate"

    const-string v6, "$this$popUpTo"

    const/4 v8, 0x2

    const-string v9, "$this$NavHost"

    const/16 v10, 0x20

    const/4 v11, 0x6

    sget-object v12, Lx4/n;->a:Lx4/n;

    const-string v13, "$this$composable"

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/4 v0, 0x0

    const-wide v16, 0xffffffffL

    move-object/from16 v4, p0

    iget v7, v4, LY2/d;->I:I

    packed-switch v7, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Lq0/N;

    invoke-virtual {v1}, Lq0/N;->c()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    new-instance v14, Lw1/e;

    iget-wide v5, v1, Lq0/N;->f:J

    sget v1, Lr1/M;->c:I

    and-long v5, v5, v16

    long-to-int v1, v5

    sub-int/2addr v1, v2

    invoke-direct {v14, v1, v0}, Lw1/e;-><init>(II)V

    :cond_0
    return-object v14

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Lq0/N;

    invoke-virtual {v1}, Lq0/N;->d()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    new-instance v14, Lw1/e;

    iget-wide v5, v1, Lq0/N;->f:J

    sget v1, Lr1/M;->c:I

    and-long v5, v5, v16

    long-to-int v1, v5

    sub-int/2addr v2, v1

    invoke-direct {v14, v0, v2}, Lw1/e;-><init>(II)V

    :cond_1
    return-object v14

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Lq0/N;

    invoke-virtual {v1}, Lq0/N;->e()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    new-instance v14, Lw1/e;

    iget-wide v5, v1, Lq0/N;->f:J

    sget v1, Lr1/M;->c:I

    and-long v5, v5, v16

    long-to-int v1, v5

    sub-int/2addr v1, v2

    invoke-direct {v14, v1, v0}, Lw1/e;-><init>(II)V

    :cond_2
    return-object v14

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, Lq0/N;

    iget-object v2, v1, Lq0/N;->g:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    iget-wide v5, v1, Lq0/N;->f:J

    sget v7, Lr1/M;->c:I

    and-long v5, v5, v16

    long-to-int v5, v5

    invoke-static {v5, v2}, Lf0/O;->m(ILjava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_3

    new-instance v14, Lw1/e;

    iget-wide v5, v1, Lq0/N;->f:J

    and-long v5, v5, v16

    long-to-int v1, v5

    sub-int/2addr v2, v1

    invoke-direct {v14, v0, v2}, Lw1/e;-><init>(II)V

    :cond_3
    return-object v14

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, Lq0/N;

    iget-object v2, v1, Lq0/N;->g:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    iget-wide v5, v1, Lq0/N;->f:J

    sget v7, Lr1/M;->c:I

    and-long v5, v5, v16

    long-to-int v5, v5

    if-gtz v5, :cond_4

    :goto_0
    move v2, v3

    goto :goto_1

    :cond_4
    invoke-static {}, Lf0/O;->q()Li2/i;

    move-result-object v6

    if-nez v6, :cond_6

    if-gtz v5, :cond_5

    goto :goto_0

    :cond_5
    invoke-static {v2, v5, v3}, Ljava/lang/Character;->offsetByCodePoints(Ljava/lang/CharSequence;II)I

    move-result v2

    goto :goto_1

    :cond_6
    add-int/lit8 v7, v5, -0x1

    invoke-virtual {v6, v2, v7}, Li2/i;->b(Ljava/lang/CharSequence;I)I

    move-result v6

    if-gez v6, :cond_8

    if-gtz v5, :cond_7

    goto :goto_0

    :cond_7
    invoke-static {v2, v5, v3}, Ljava/lang/Character;->offsetByCodePoints(Ljava/lang/CharSequence;II)I

    move-result v2

    goto :goto_1

    :cond_8
    move v2, v6

    :goto_1
    if-ne v2, v3, :cond_9

    goto :goto_2

    :cond_9
    new-instance v14, Lw1/e;

    iget-wide v5, v1, Lq0/N;->f:J

    and-long v5, v5, v16

    long-to-int v1, v5

    sub-int/2addr v1, v2

    invoke-direct {v14, v1, v0}, Lw1/e;-><init>(II)V

    :goto_2
    return-object v14

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, Lw1/u;

    return-object v12

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, Lr1/J;

    sget v0, Lf0/i;->a:I

    return-object v12

    :pswitch_6
    move-object/from16 v1, p1

    check-cast v1, Ljava/util/List;

    new-instance v2, La0/s;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface {v1, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-direct {v2, v0, v1}, La0/s;-><init>(II)V

    return-object v2

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LQ/P;->b:LQ/P;

    return-object v0

    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LQ/Q;->b:LQ/Q;

    return-object v0

    :pswitch_9
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LQ/Q;->b:LQ/Q;

    return-object v0

    :pswitch_a
    move-object/from16 v0, p1

    check-cast v0, Lx2/O;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v15, v0, Lx2/O;->a:Z

    return-object v12

    :pswitch_b
    move-object/from16 v0, p1

    check-cast v0, Lx2/O;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v15, v0, Lx2/O;->a:Z

    return-object v12

    :pswitch_c
    move-object/from16 v0, p1

    check-cast v0, Lx2/O;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v15, v0, Lx2/O;->a:Z

    return-object v12

    :pswitch_d
    move-object/from16 v0, p1

    check-cast v0, Lx2/G;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, LY2/d;

    const/16 v3, 0x12

    invoke-direct {v1, v3}, LY2/d;-><init>(I)V

    invoke-virtual {v0, v2, v1}, Lx2/G;->a(Ljava/lang/String;LK4/c;)V

    return-object v12

    :pswitch_e
    move-object/from16 v0, p1

    check-cast v0, Lx2/G;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, LY2/d;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, LY2/d;-><init>(I)V

    const-string v2, "auth/register"

    invoke-virtual {v0, v2, v1}, Lx2/G;->a(Ljava/lang/String;LK4/c;)V

    return-object v12

    :pswitch_f
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LQ/P;->b:LQ/P;

    return-object v0

    :pswitch_10
    move-object/from16 v0, p1

    check-cast v0, Lx2/G;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, LY2/d;

    const/16 v3, 0x10

    invoke-direct {v1, v3}, LY2/d;-><init>(I)V

    invoke-virtual {v0, v2, v1}, Lx2/G;->a(Ljava/lang/String;LK4/c;)V

    return-object v12

    :pswitch_11
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_12
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_13
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v9}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0xb4

    invoke-static {v1, v0, v14, v11}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v8}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    return-object v0

    :pswitch_14
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    int-to-long v0, v15

    shl-long v2, v0, v10

    and-long v0, v0, v16

    or-long/2addr v0, v2

    new-instance v2, LD1/j;

    invoke-direct {v2, v0, v1}, LD1/j;-><init>(J)V

    new-instance v0, LR/i0;

    const v1, 0x3f666666    # 0.9f

    const/high16 v3, 0x43a00000    # 320.0f

    invoke-direct {v0, v1, v3, v2}, LR/i0;-><init>(FFLjava/lang/Object;)V

    new-instance v1, LR/F0;

    invoke-direct {v1, v11}, LR/F0;-><init>(I)V

    invoke-static {v0, v1}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v0

    return-object v0

    :pswitch_15
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    int-to-long v0, v15

    shl-long v2, v0, v10

    and-long v0, v0, v16

    or-long/2addr v0, v2

    new-instance v2, LD1/j;

    invoke-direct {v2, v0, v1}, LD1/j;-><init>(J)V

    new-instance v0, LR/i0;

    const/high16 v1, 0x43d20000    # 420.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v1, v2}, LR/i0;-><init>(FFLjava/lang/Object;)V

    new-instance v1, LR/F0;

    invoke-direct {v1, v11}, LR/F0;-><init>(I)V

    invoke-static {v1, v0}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v0

    return-object v0

    :pswitch_16
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LQ/P;->b:LQ/P;

    return-object v0

    :pswitch_17
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LQ/Q;->b:LQ/Q;

    return-object v0

    :pswitch_18
    move-object/from16 v0, p1

    check-cast v0, LQ/q;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    int-to-long v0, v15

    shl-long v2, v0, v10

    and-long v0, v0, v16

    or-long/2addr v0, v2

    new-instance v2, LD1/j;

    invoke-direct {v2, v0, v1}, LD1/j;-><init>(J)V

    new-instance v0, LR/i0;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v3, 0x43be0000    # 380.0f

    invoke-direct {v0, v1, v3, v2}, LR/i0;-><init>(FFLjava/lang/Object;)V

    new-instance v1, LR/F0;

    invoke-direct {v1, v11}, LR/F0;-><init>(I)V

    invoke-static {v0, v1}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v0

    return-object v0

    :pswitch_19
    move-object/from16 v2, p1

    check-cast v2, LQ/q;

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    iget-object v2, v2, Lx2/w;->O:Ljava/lang/String;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    int-to-long v1, v15

    shl-long v5, v1, v10

    and-long v1, v1, v16

    or-long/2addr v1, v5

    new-instance v3, LD1/j;

    invoke-direct {v3, v1, v2}, LD1/j;-><init>(J)V

    new-instance v1, LR/i0;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x43be0000    # 380.0f

    invoke-direct {v1, v2, v5, v3}, LR/i0;-><init>(FFLjava/lang/Object;)V

    new-instance v2, LY2/d;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, LY2/d;-><init>(I)V

    invoke-static {v1, v2}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v1

    const/16 v2, 0x12c

    invoke-static {v2, v0, v14, v11}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v8}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    invoke-virtual {v1, v0}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v0

    goto :goto_3

    :cond_a
    sget-object v0, LQ/P;->b:LQ/P;

    :goto_3
    return-object v0

    :pswitch_1a
    move-object/from16 v2, p1

    check-cast v2, LQ/q;

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, LQ/q;->b()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    iget-object v2, v2, Lx2/k;->J:Lx2/w;

    iget-object v2, v2, Lx2/w;->O:Ljava/lang/String;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    int-to-long v1, v15

    shl-long v5, v1, v10

    and-long v1, v1, v16

    or-long/2addr v1, v5

    new-instance v3, LD1/j;

    invoke-direct {v3, v1, v2}, LD1/j;-><init>(J)V

    new-instance v1, LR/i0;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v5, 0x43be0000    # 380.0f

    invoke-direct {v1, v2, v5, v3}, LR/i0;-><init>(FFLjava/lang/Object;)V

    new-instance v2, LY2/d;

    const/16 v3, 0xb

    invoke-direct {v2, v3}, LY2/d;-><init>(I)V

    invoke-static {v2, v1}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v1

    const/16 v2, 0x12c

    invoke-static {v2, v0, v14, v11}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v8}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v0

    invoke-virtual {v1, v0}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v0

    goto :goto_4

    :cond_b
    sget-object v0, LQ/Q;->b:LQ/Q;

    :goto_4
    return-object v0

    :pswitch_1b
    move-object/from16 v1, p1

    check-cast v1, LQ/q;

    invoke-static {v1, v9}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0xdc

    invoke-static {v1, v0, v14, v11}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v8}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v0

    return-object v0

    :pswitch_1c
    move-object/from16 v0, p1

    check-cast v0, LY2/b;

    const-string v1, "e"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, LY2/b;->a:Ljava/lang/String;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
