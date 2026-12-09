.class public abstract LO3/J;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lv0/F0;Ljava/lang/Object;ILjava/lang/Integer;)Ljava/util/List;
    .locals 4

    iget-boolean v0, p0, Lv0/F0;->w:Z

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lv0/F0;->p()I

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, LG0/j;

    invoke-direct {v0, p0}, LG0/j;-><init>(Ljava/lang/Object;)V

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    goto :goto_0

    :cond_0
    iget p3, p0, Lv0/F0;->v:I

    if-gez p3, :cond_1

    iget-object p3, p0, Lv0/F0;->b:[I

    invoke-virtual {p0, p3, p2}, Lv0/F0;->D([II)I

    move-result p3

    :cond_1
    :goto_0
    if-nez p1, :cond_3

    iget p1, p0, Lv0/F0;->i:I

    iget-object v1, p0, Lv0/F0;->b:[I

    invoke-virtual {p0, p2}, Lv0/F0;->r(I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lv0/F0;->M([II)I

    move-result v1

    sub-int/2addr p1, v1

    iget-object v1, p0, Lv0/F0;->s:LO/y;

    if-eqz v1, :cond_2

    invoke-virtual {v1, p2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO/H;

    if-eqz v1, :cond_2

    iget v1, v1, LO/H;->b:I

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    add-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_3
    :goto_2
    if-ltz p2, :cond_5

    invoke-virtual {p0, p2}, Lv0/F0;->N(I)Lv0/M;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, LG0/a;->p(Lv0/M;Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lv0/F0;->b(I)Lv0/a;

    move-result-object p1

    if-ltz p3, :cond_4

    iget-object p2, p0, Lv0/F0;->b:[I

    invoke-virtual {p0, p2, p3}, Lv0/F0;->D([II)I

    move-result p2

    move v3, p3

    move p3, p2

    move p2, v3

    goto :goto_2

    :cond_4
    move p2, p3

    goto :goto_2

    :cond_5
    iget-object p0, v0, LG0/a;->I:Ljava/lang/Object;

    check-cast p0, Ljava/util/ArrayList;

    return-object p0

    :cond_6
    sget-object p0, Ly4/s;->I:Ly4/s;

    return-object p0
.end method

.method public static final b(Lv0/B0;Lv0/u;II)Ljava/lang/Integer;
    .locals 5

    :goto_0
    const/4 v0, 0x0

    if-ge p2, p3, :cond_3

    iget-object v1, p0, Lv0/B0;->b:[I

    mul-int/lit8 v2, p2, 0x5

    add-int/lit8 v2, v2, 0x3

    aget v2, v1, v2

    add-int/2addr v2, p2

    invoke-virtual {p0, p2}, Lv0/B0;->j(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p0, p2}, Lv0/B0;->i(I)I

    move-result v3

    const/16 v4, 0xce

    if-ne v3, v4, :cond_1

    invoke-virtual {p0, v1, p2}, Lv0/B0;->p([II)Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Lv0/s;->e:Lv0/a0;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1}, Lv0/B0;->h(II)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lv0/p;

    if-eqz v3, :cond_0

    move-object v0, v1

    check-cast v0, Lv0/p;

    :cond_0
    if-eqz v0, :cond_1

    iget-object v0, v0, Lv0/p;->I:Lv0/q;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {p0, p2}, Lv0/B0;->d(I)Z

    move-result v0

    if-eqz v0, :cond_2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p0, p1, p2, v2}, LO3/J;->b(Lv0/B0;Lv0/u;II)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2
    move p2, v2

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static final c(Lv0/B0;ILjava/lang/Integer;)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, LG0/j;

    invoke-direct {v0, p0}, LG0/j;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lv0/B0;->q(I)I

    move-result v1

    invoke-virtual {p0, p1}, Lv0/B0;->a(I)Lv0/a;

    move-result-object v2

    :goto_0
    if-ltz p1, :cond_1

    iget-object v3, p0, Lv0/B0;->a:Lv0/C0;

    invoke-virtual {v3, p1}, Lv0/C0;->i(I)Lv0/M;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, LG0/a;->p(Lv0/M;Ljava/lang/Object;)V

    if-ltz v1, :cond_0

    invoke-virtual {p0, v1}, Lv0/B0;->a(I)Lv0/a;

    move-result-object p1

    invoke-virtual {p0, v1}, Lv0/B0;->q(I)I

    move-result p2

    move-object v4, v2

    move-object v2, p1

    move p1, v1

    move v1, p2

    move-object p2, v4

    goto :goto_0

    :cond_0
    move p1, v1

    move-object p2, v2

    goto :goto_0

    :cond_1
    iget-object p0, v0, LG0/a;->I:Ljava/lang/Object;

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method
