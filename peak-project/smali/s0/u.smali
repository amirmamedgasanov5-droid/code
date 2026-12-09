.class public final Ls0/u;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lg1/z;


# virtual methods
.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 3

    sget-object v0, Ls0/r;->a:Lv0/U0;

    invoke-static {p0, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/f;

    iget v0, v0, LD1/f;->I:F

    const/4 v1, 0x0

    int-to-float v2, v1

    invoke-static {v0, v2}, LO3/y3;->a(FF)F

    move-result v0

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget-boolean p3, p0, LH0/p;->V:Z

    if-eqz p3, :cond_0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_0

    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result p3

    if-lez p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    move p3, v1

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result p4

    if-nez p4, :cond_1

    invoke-interface {p1, v0}, LD1/c;->A(F)I

    move-result v1

    :cond_1
    if-eqz p3, :cond_2

    iget p4, p2, Le1/X;->I:I

    invoke-static {p4, v1}, Ljava/lang/Math;->max(II)I

    move-result p4

    goto :goto_1

    :cond_2
    iget p4, p2, Le1/X;->I:I

    :goto_1
    if-eqz p3, :cond_3

    iget p3, p2, Le1/X;->J:I

    invoke-static {p3, v1}, Ljava/lang/Math;->max(II)I

    move-result p3

    goto :goto_2

    :cond_3
    iget p3, p2, Le1/X;->J:I

    :goto_2
    new-instance v0, Ls0/t;

    invoke-direct {v0, p4, p2, p3}, Ls0/t;-><init>(ILe1/X;I)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p4, p3, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
