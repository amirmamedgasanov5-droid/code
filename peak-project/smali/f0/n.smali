.class public final synthetic Lf0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lq0/Z;


# direct methods
.method public synthetic constructor <init>(Lq0/Z;I)V
    .locals 0

    iput p2, p0, Lf0/n;->I:I

    iput-object p1, p0, Lf0/n;->J:Lq0/Z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    sget-object v1, LN0/c;->e:LN0/c;

    iget-object v3, v0, Lf0/n;->J:Lq0/Z;

    iget v4, v0, Lf0/n;->I:I

    packed-switch v4, :pswitch_data_0

    move-object/from16 v4, p1

    check-cast v4, Le1/v;

    iget-object v5, v3, Lq0/Z;->d:Lf0/T;

    if-eqz v5, :cond_7

    iget-boolean v6, v5, Lf0/T;->p:Z

    if-nez v6, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_7

    iget-object v6, v3, Lq0/Z;->b:LV1/g;

    invoke-virtual {v3}, Lq0/Z;->n()Lw1/u;

    move-result-object v7

    iget-wide v7, v7, Lw1/u;->b:J

    sget v9, Lr1/M;->c:I

    const/16 v9, 0x20

    shr-long/2addr v7, v9

    long-to-int v7, v7

    invoke-virtual {v6, v7}, LV1/g;->a(I)I

    iget-object v6, v3, Lq0/Z;->b:LV1/g;

    invoke-virtual {v3}, Lq0/Z;->n()Lw1/u;

    move-result-object v8

    iget-wide v10, v8, Lw1/u;->b:J

    const-wide v12, 0xffffffffL

    and-long/2addr v10, v12

    long-to-int v8, v10

    invoke-virtual {v6, v8}, LV1/g;->a(I)I

    iget-object v6, v3, Lq0/Z;->d:Lf0/T;

    const-wide/16 v10, 0x0

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Lf0/T;->c()Le1/v;

    move-result-object v6

    if-eqz v6, :cond_1

    const/4 v14, 0x1

    invoke-virtual {v3, v14}, Lq0/Z;->k(Z)J

    move-result-wide v14

    invoke-interface {v6, v14, v15}, Le1/v;->j0(J)J

    move-result-wide v14

    goto :goto_1

    :cond_1
    move-wide v14, v10

    :goto_1
    iget-object v6, v3, Lq0/Z;->d:Lf0/T;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lf0/T;->c()Le1/v;

    move-result-object v6

    if-eqz v6, :cond_2

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Lq0/Z;->k(Z)J

    move-result-wide v10

    invoke-interface {v6, v10, v11}, Le1/v;->j0(J)J

    move-result-wide v10

    :cond_2
    iget-object v6, v3, Lq0/Z;->d:Lf0/T;

    const/16 v16, 0x0

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lf0/T;->c()Le1/v;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v5}, Lf0/T;->d()Lf0/v0;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v2, v2, Lf0/v0;->a:Lr1/J;

    invoke-virtual {v2, v7}, Lr1/J;->c(I)LN0/c;

    move-result-object v2

    iget v2, v2, LN0/c;->b:F

    goto :goto_2

    :cond_3
    move/from16 v2, v16

    :goto_2
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v12, v7

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    move-object v7, v1

    int-to-long v0, v2

    shl-long/2addr v12, v9

    const-wide v17, 0xffffffffL

    and-long v0, v0, v17

    or-long/2addr v0, v12

    invoke-interface {v6, v0, v1}, Le1/v;->j0(J)J

    move-result-wide v0

    and-long v0, v0, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    goto :goto_3

    :cond_4
    move-object v7, v1

    move/from16 v0, v16

    :goto_3
    iget-object v1, v3, Lq0/Z;->d:Lf0/T;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lf0/T;->c()Le1/v;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v5}, Lf0/T;->d()Lf0/v0;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object v2, v2, Lf0/v0;->a:Lr1/J;

    invoke-virtual {v2, v8}, Lr1/J;->c(I)LN0/c;

    move-result-object v2

    iget v2, v2, LN0/c;->b:F

    goto :goto_4

    :cond_5
    move/from16 v2, v16

    :goto_4
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v12, v6

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    move-object/from16 p1, v7

    int-to-long v6, v2

    shl-long/2addr v12, v9

    const-wide v17, 0xffffffffL

    and-long v6, v6, v17

    or-long/2addr v6, v12

    invoke-interface {v1, v6, v7}, Le1/v;->j0(J)J

    move-result-wide v1

    and-long v1, v1, v17

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v16

    :goto_5
    move/from16 v1, v16

    goto :goto_6

    :cond_6
    move-object/from16 p1, v7

    goto :goto_5

    :goto_6
    shr-long v6, v14, v9

    long-to-int v2, v6

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    shr-long v7, v10, v9

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const-wide v7, 0xffffffffL

    and-long v12, v14, v7

    long-to-int v1, v12

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    and-long/2addr v7, v10

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/16 v7, 0x19

    int-to-float v7, v7

    iget-object v5, v5, Lf0/T;->a:Lf0/c0;

    iget-object v5, v5, Lf0/c0;->g:LD1/c;

    invoke-interface {v5}, LD1/c;->j()F

    move-result v5

    mul-float/2addr v5, v7

    add-float/2addr v5, v1

    new-instance v1, LN0/c;

    invoke-direct {v1, v6, v0, v2, v5}, LN0/c;-><init>(FFFF)V

    goto :goto_7

    :cond_7
    move-object/from16 p1, v1

    move-object/from16 v1, p1

    :goto_7
    iget-object v0, v3, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lf0/T;->c()Le1/v;

    move-result-object v2

    goto :goto_8

    :cond_8
    const/4 v2, 0x0

    :goto_8
    if-eqz v2, :cond_b

    invoke-interface {v2}, Le1/v;->T()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v4}, Le1/v;->T()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_9

    :cond_9
    invoke-virtual {v1}, LN0/c;->d()J

    move-result-wide v5

    invoke-static {v2}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v0

    invoke-interface {v4, v0, v5, v6}, Le1/v;->n0(Le1/v;J)J

    move-result-wide v2

    invoke-virtual {v1}, LN0/c;->c()J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object v1

    goto :goto_a

    :cond_a
    :goto_9
    move-object/from16 v1, p1

    :goto_a
    return-object v1

    :cond_b
    const-string v0, "Required value was null."

    invoke-static {v0}, LX/a;->d(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, LN0/b;

    invoke-virtual {v3}, Lq0/Z;->r()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    new-instance v0, LH1/b;

    const/16 v1, 0xd

    invoke-direct {v0, v1, v3}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
