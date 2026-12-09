.class public final synthetic LT/D0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lf0/x0;Le1/X;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LT/D0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/D0;->L:Ljava/lang/Object;

    iput-object p2, p0, LT/D0;->J:Ljava/lang/Object;

    iput p3, p0, LT/D0;->K:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 2
    iput p4, p0, LT/D0;->I:I

    iput-object p1, p0, LT/D0;->L:Ljava/lang/Object;

    iput p2, p0, LT/D0;->K:I

    iput-object p3, p0, LT/D0;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    iget v1, v0, LT/D0;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Lv0/t;

    iget-object v2, v0, LT/D0;->L:Ljava/lang/Object;

    check-cast v2, Lv0/p0;

    iget v3, v2, Lv0/p0;->e:I

    iget v4, v0, LT/D0;->K:I

    if-ne v3, v4, :cond_9

    iget-object v3, v2, Lv0/p0;->f:LO/D;

    iget-object v5, v0, LT/D0;->J:Ljava/lang/Object;

    check-cast v5, LO/D;

    invoke-static {v5, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    instance-of v3, v1, Lv0/x;

    if-eqz v3, :cond_9

    iget-object v3, v5, LO/D;->a:[J

    array-length v6, v3

    add-int/lit8 v6, v6, -0x2

    if-ltz v6, :cond_9

    const/4 v8, 0x0

    :goto_0
    aget-wide v9, v3, v8

    not-long v11, v9

    const/4 v13, 0x7

    shl-long/2addr v11, v13

    and-long/2addr v11, v9

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v11, v13

    cmp-long v11, v11, v13

    if-eqz v11, :cond_8

    sub-int v11, v8, v6

    not-int v11, v11

    ushr-int/lit8 v11, v11, 0x1f

    const/16 v12, 0x8

    rsub-int/lit8 v11, v11, 0x8

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v11, :cond_7

    const-wide/16 v14, 0xff

    and-long/2addr v14, v9

    const-wide/16 v16, 0x80

    cmp-long v14, v14, v16

    if-gez v14, :cond_6

    shl-int/lit8 v14, v8, 0x3

    add-int/2addr v14, v13

    iget-object v15, v5, LO/D;->b:[Ljava/lang/Object;

    aget-object v15, v15, v14

    iget-object v7, v5, LO/D;->c:[I

    aget v7, v7, v14

    if-eq v7, v4, :cond_0

    const/4 v7, 0x1

    goto :goto_2

    :cond_0
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_3

    move-object v12, v1

    check-cast v12, Lv0/x;

    move-object/from16 v17, v1

    iget-object v1, v12, Lv0/x;->O:LO/L;

    invoke-static {v1, v15, v2}, LP3/d5;->c(LO/L;Ljava/lang/Object;Ljava/lang/Object;)Z

    instance-of v1, v15, Lv0/E;

    if-eqz v1, :cond_2

    move-object v1, v15

    check-cast v1, Lv0/E;

    move-object/from16 v18, v3

    iget-object v3, v12, Lv0/x;->O:LO/L;

    invoke-virtual {v3, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v12, Lv0/x;->R:LO/L;

    invoke-static {v3, v1}, LP3/d5;->d(LO/L;Ljava/lang/Object;)V

    :cond_1
    iget-object v1, v2, Lv0/p0;->g:LO/L;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v15}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_2
    :goto_3
    move-object/from16 v18, v3

    goto :goto_4

    :cond_3
    move-object/from16 v17, v1

    goto :goto_3

    :cond_4
    :goto_4
    if-eqz v7, :cond_5

    invoke-virtual {v5, v14}, LO/D;->g(I)V

    :cond_5
    const/16 v1, 0x8

    goto :goto_5

    :cond_6
    move-object/from16 v17, v1

    move-object/from16 v18, v3

    move v1, v12

    :goto_5
    shr-long/2addr v9, v1

    add-int/lit8 v13, v13, 0x1

    move v12, v1

    move-object/from16 v1, v17

    move-object/from16 v3, v18

    goto :goto_1

    :cond_7
    move-object/from16 v17, v1

    move-object/from16 v18, v3

    move v1, v12

    if-ne v11, v1, :cond_9

    goto :goto_6

    :cond_8
    move-object/from16 v17, v1

    move-object/from16 v18, v3

    :goto_6
    if-eq v8, v6, :cond_9

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, v17

    move-object/from16 v3, v18

    goto/16 :goto_0

    :cond_9
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Le1/W;

    iget-object v2, v0, LT/D0;->L:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Lf0/x0;

    iget v3, v8, Lf0/x0;->b:I

    iget-object v2, v8, Lf0/x0;->d:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf0/v0;

    if-eqz v2, :cond_a

    iget-object v2, v2, Lf0/v0;->a:Lr1/J;

    :goto_7
    move-object v5, v2

    goto :goto_8

    :cond_a
    const/4 v2, 0x0

    goto :goto_7

    :goto_8
    iget-object v2, v0, LT/D0;->J:Ljava/lang/Object;

    move-object v9, v2

    check-cast v9, Le1/X;

    iget v7, v9, Le1/X;->I:I

    iget-object v4, v8, Lf0/x0;->c:Lw1/C;

    const/4 v6, 0x0

    move-object v2, v1

    invoke-static/range {v2 .. v7}, Lf0/O;->h(Le1/W;ILw1/C;Lr1/J;ZI)LN0/c;

    move-result-object v2

    sget-object v3, LV/v0;->I:LV/v0;

    iget v4, v9, Le1/X;->J:I

    iget-object v5, v8, Lf0/x0;->a:Lf0/s0;

    iget v6, v0, LT/D0;->K:I

    invoke-virtual {v5, v3, v2, v6, v4}, Lf0/s0;->a(LV/v0;LN0/c;II)V

    iget-object v2, v5, Lf0/s0;->a:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    neg-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v9, v3, v2}, Le1/W;->G(Le1/W;Le1/X;II)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Le1/W;

    iget-object v2, v0, LT/D0;->L:Ljava/lang/Object;

    check-cast v2, LT/F0;

    iget-object v3, v2, LT/F0;->W:LT/H0;

    iget-object v3, v3, LT/H0;->a:Lv0/d0;

    invoke-virtual {v3}, Lv0/d0;->h()I

    move-result v3

    const/4 v4, 0x0

    if-gez v3, :cond_b

    move v3, v4

    :cond_b
    iget v5, v0, LT/D0;->K:I

    if-le v3, v5, :cond_c

    move v3, v5

    :cond_c
    iget-boolean v6, v2, LT/F0;->X:Z

    if-eqz v6, :cond_d

    sub-int/2addr v3, v5

    goto :goto_9

    :cond_d
    neg-int v3, v3

    :goto_9
    iget-boolean v2, v2, LT/F0;->Y:Z

    if-eqz v2, :cond_e

    move v5, v4

    goto :goto_a

    :cond_e
    move v5, v3

    :goto_a
    if-eqz v2, :cond_f

    goto :goto_b

    :cond_f
    move v3, v4

    :goto_b
    iget-object v2, v0, LT/D0;->J:Ljava/lang/Object;

    check-cast v2, Le1/X;

    const/4 v6, 0x1

    iput-boolean v6, v1, Le1/W;->I:Z

    invoke-static {v1, v2, v5, v3}, Le1/W;->H(Le1/W;Le1/X;II)V

    iput-boolean v4, v1, Le1/W;->I:Z

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
