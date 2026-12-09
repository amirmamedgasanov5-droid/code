.class public final LY/d0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:LY/b0;


# virtual methods
.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 9

    iget-object v0, p0, LY/d0;->W:LY/b0;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v1

    invoke-interface {v0, v1}, LY/b0;->b(LD1/m;)F

    move-result v0

    iget-object v1, p0, LY/d0;->W:LY/b0;

    invoke-interface {v1}, LY/b0;->d()F

    move-result v1

    iget-object v2, p0, LY/d0;->W:LY/b0;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v3

    invoke-interface {v2, v3}, LY/b0;->a(LD1/m;)F

    move-result v2

    iget-object v3, p0, LY/d0;->W:LY/b0;

    invoke-interface {v3}, LY/b0;->c()F

    move-result v3

    const/4 v4, 0x0

    int-to-float v5, v4

    invoke-static {v0, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v6

    const/4 v7, 0x1

    if-ltz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    move v6, v4

    :goto_0
    invoke-static {v1, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v8

    if-ltz v8, :cond_1

    move v8, v7

    goto :goto_1

    :cond_1
    move v8, v4

    :goto_1
    and-int/2addr v6, v8

    invoke-static {v2, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v8

    if-ltz v8, :cond_2

    move v8, v7

    goto :goto_2

    :cond_2
    move v8, v4

    :goto_2
    and-int/2addr v6, v8

    invoke-static {v3, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v5

    if-ltz v5, :cond_3

    move v4, v7

    :cond_3
    and-int/2addr v4, v6

    if-nez v4, :cond_4

    const-string v4, "Padding must be non-negative"

    invoke-static {v4}, LZ/a;->a(Ljava/lang/String;)V

    :cond_4
    invoke-interface {p1, v0}, LD1/c;->A(F)I

    move-result v0

    invoke-interface {p1, v2}, LD1/c;->A(F)I

    move-result v2

    add-int/2addr v2, v0

    invoke-interface {p1, v1}, LD1/c;->A(F)I

    move-result v1

    invoke-interface {p1, v3}, LD1/c;->A(F)I

    move-result v3

    add-int/2addr v3, v1

    neg-int v4, v2

    neg-int v5, v3

    invoke-static {v4, v5, p3, p4}, LD1/b;->i(IIJ)J

    move-result-wide v4

    invoke-interface {p2, v4, v5}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget v4, p2, Le1/X;->I:I

    add-int/2addr v4, v2

    invoke-static {v4, p3, p4}, LD1/b;->g(IJ)I

    move-result v2

    iget v4, p2, Le1/X;->J:I

    add-int/2addr v4, v3

    invoke-static {v4, p3, p4}, LD1/b;->f(IJ)I

    move-result p3

    new-instance p4, LY/P;

    const/4 v3, 0x1

    invoke-direct {p4, p2, v0, v1, v3}, LY/P;-><init>(Ljava/lang/Object;III)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, v2, p3, p2, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
