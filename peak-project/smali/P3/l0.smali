.class public abstract LP3/l0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LT3/h;Lq0/g;)Lq0/w;
    .locals 4

    invoke-virtual {p0}, LT3/h;->o()Lq0/h;

    move-result-object v0

    sget-object v1, Lq0/h;->I:Lq0/h;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    new-instance v1, Lq0/w;

    iget-object p0, p0, LT3/h;->L:Ljava/lang/Object;

    check-cast p0, Lq0/t;

    invoke-static {p0, v0, v3, p1}, LP3/l0;->c(Lq0/t;ZZLq0/g;)Lq0/v;

    move-result-object v3

    invoke-static {p0, v0, v2, p1}, LP3/l0;->c(Lq0/t;ZZLq0/g;)Lq0/v;

    move-result-object p0

    invoke-direct {v1, v3, p0, v0}, Lq0/w;-><init>(Lq0/v;Lq0/v;Z)V

    return-object v1
.end method

.method public static final b(LT3/h;Lq0/t;Lq0/v;)Lq0/v;
    .locals 13

    iget-boolean v0, p0, LT3/h;->J:Z

    iget v1, p1, Lq0/t;->c:I

    iget v2, p1, Lq0/t;->b:I

    if-eqz v0, :cond_0

    move v9, v2

    goto :goto_0

    :cond_0
    move v9, v1

    :goto_0
    sget-object v10, Lx4/e;->I:Lx4/e;

    new-instance v3, LM2/w;

    const/4 v4, 0x3

    invoke-direct {v3, v9, v4, p1}, LM2/w;-><init>(IILjava/lang/Object;)V

    invoke-static {v10, v3}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object v11

    if-eqz v0, :cond_1

    move v6, v1

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    new-instance v12, Lq0/y;

    move-object v3, v12

    move-object v4, p1

    move v5, v9

    move-object v7, p0

    move-object v8, v11

    invoke-direct/range {v3 .. v8}, Lq0/y;-><init>(Lq0/t;IILT3/h;Lx4/d;)V

    invoke-static {v10, v12}, LP3/f5;->a(Lx4/e;LK4/a;)Lx4/d;

    move-result-object p0

    iget-wide v3, p2, Lq0/v;->c:J

    const-wide/16 v5, 0x1

    cmp-long v3, v5, v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object p2, p0

    check-cast p2, Lq0/v;

    goto/16 :goto_7

    :cond_2
    iget v3, p1, Lq0/t;->d:I

    if-ne v9, v3, :cond_3

    goto/16 :goto_7

    :cond_3
    iget-object v4, p1, Lq0/t;->e:Ljava/lang/Object;

    check-cast v4, Lr1/J;

    iget-object v5, v4, Lr1/J;->b:Lr1/o;

    invoke-virtual {v5, v3}, Lr1/o;->d(I)I

    move-result v5

    invoke-interface {v11}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-eq v6, v5, :cond_4

    invoke-interface {p0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object p2, p0

    check-cast p2, Lq0/v;

    goto :goto_7

    :cond_4
    iget p2, p2, Lq0/v;->b:I

    invoke-virtual {v4, p2}, Lr1/J;->j(I)J

    move-result-wide v4

    const/4 v6, -0x1

    if-ne v3, v6, :cond_5

    goto :goto_4

    :cond_5
    if-ne v9, v3, :cond_6

    goto :goto_6

    :cond_6
    sget-object v6, Lq0/h;->I:Lq0/h;

    if-ge v2, v1, :cond_7

    sget-object v1, Lq0/h;->J:Lq0/h;

    goto :goto_2

    :cond_7
    if-le v2, v1, :cond_8

    move-object v1, v6

    goto :goto_2

    :cond_8
    sget-object v1, Lq0/h;->K:Lq0/h;

    :goto_2
    if-ne v1, v6, :cond_9

    const/4 v1, 0x1

    goto :goto_3

    :cond_9
    const/4 v1, 0x0

    :goto_3
    xor-int/2addr v0, v1

    if-eqz v0, :cond_a

    if-ge v9, v3, :cond_d

    goto :goto_4

    :cond_a
    if-le v9, v3, :cond_d

    :goto_4
    sget v0, Lr1/M;->c:I

    const/16 v0, 0x20

    shr-long v0, v4, v0

    long-to-int v0, v0

    if-eq p2, v0, :cond_c

    const-wide v0, 0xffffffffL

    and-long/2addr v0, v4

    long-to-int v0, v0

    if-ne p2, v0, :cond_b

    goto :goto_5

    :cond_b
    invoke-virtual {p1, v9}, Lq0/t;->a(I)Lq0/v;

    move-result-object p2

    goto :goto_7

    :cond_c
    :goto_5
    invoke-interface {p0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object p2, p0

    check-cast p2, Lq0/v;

    goto :goto_7

    :cond_d
    :goto_6
    invoke-virtual {p1, v9}, Lq0/t;->a(I)Lq0/v;

    move-result-object p2

    :goto_7
    return-object p2
.end method

.method public static final c(Lq0/t;ZZLq0/g;)Lq0/v;
    .locals 2

    if-eqz p2, :cond_0

    iget v0, p0, Lq0/t;->b:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lq0/t;->c:I

    :goto_0
    invoke-interface {p3, p0, v0}, Lq0/g;->a(Lq0/t;I)J

    move-result-wide v0

    xor-int/2addr p1, p2

    if-eqz p1, :cond_1

    sget p1, Lr1/M;->c:I

    const/16 p1, 0x20

    shr-long p1, v0, p1

    :goto_1
    long-to-int p1, p1

    goto :goto_2

    :cond_1
    sget p1, Lr1/M;->c:I

    const-wide p1, 0xffffffffL

    and-long/2addr p1, v0

    goto :goto_1

    :goto_2
    invoke-virtual {p0, p1}, Lq0/t;->a(I)Lq0/v;

    move-result-object p0

    return-object p0
.end method

.method public static final d(Lq0/v;Lq0/t;I)Lq0/v;
    .locals 2

    iget-object p1, p1, Lq0/t;->e:Ljava/lang/Object;

    check-cast p1, Lr1/J;

    invoke-virtual {p1, p2}, Lr1/J;->a(I)LC1/j;

    move-result-object p1

    iget-wide v0, p0, Lq0/v;->c:J

    new-instance p0, Lq0/v;

    invoke-direct {p0, p1, p2, v0, v1}, Lq0/v;-><init>(LC1/j;IJ)V

    return-object p0
.end method
