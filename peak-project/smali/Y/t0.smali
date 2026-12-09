.class public final LY/t0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:LY/x;

.field public X:Z

.field public Y:LK4/e;


# virtual methods
.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 8

    iget-object v0, p0, LY/t0;->W:LY/x;

    sget-object v1, LY/x;->I:LY/x;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result v0

    :goto_0
    iget-object v3, p0, LY/t0;->W:LY/x;

    sget-object v4, LY/x;->J:LY/x;

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result v2

    :goto_1
    iget-object v3, p0, LY/t0;->W:LY/x;

    const v5, 0x7fffffff

    if-eq v3, v1, :cond_2

    iget-boolean v1, p0, LY/t0;->X:Z

    if-eqz v1, :cond_2

    move v1, v5

    goto :goto_2

    :cond_2
    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v1

    :goto_2
    iget-object v3, p0, LY/t0;->W:LY/x;

    if-eq v3, v4, :cond_3

    iget-boolean v3, p0, LY/t0;->X:Z

    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result v5

    :goto_3
    invoke-static {v0, v1, v2, v5}, LD1/b;->a(IIII)J

    move-result-wide v0

    invoke-interface {p2, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object v5

    iget p2, v5, Le1/X;->I:I

    invoke-static {p3, p4}, LD1/a;->j(J)I

    move-result v0

    invoke-static {p3, p4}, LD1/a;->h(J)I

    move-result v1

    invoke-static {p2, v0, v1}, LO3/y3;->e(III)I

    move-result p2

    iget v0, v5, Le1/X;->J:I

    invoke-static {p3, p4}, LD1/a;->i(J)I

    move-result v1

    invoke-static {p3, p4}, LD1/a;->g(J)I

    move-result p3

    invoke-static {v0, v1, p3}, LO3/y3;->e(III)I

    move-result p3

    new-instance p4, LY/s0;

    move-object v2, p4

    move-object v3, p0

    move v4, p2

    move v6, p3

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, LY/s0;-><init>(LY/t0;ILe1/X;ILe1/N;)V

    sget-object v0, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p2, p3, v0, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
