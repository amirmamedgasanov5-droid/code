.class public final Lc0/g;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Ll1/a;
.implements Lg1/y;


# instance fields
.field public W:LV/i;

.field public X:Z


# direct methods
.method public static final k1(Lc0/g;Lg1/j0;LL0/c;)LN0/c;
    .locals 2

    iget-boolean v0, p0, LH0/p;->V:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-boolean v0, p0, Lc0/g;->X:Z

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-static {p0}, Lg1/f;->x(Lg1/m;)Lg1/j0;

    move-result-object p0

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_3

    return-object v1

    :cond_3
    invoke-virtual {p2}, LL0/c;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LN0/c;

    if-nez p2, :cond_4

    return-object v1

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lg1/j0;->g0(Le1/v;Z)LN0/c;

    move-result-object p0

    invoke-virtual {p0}, LN0/c;->d()J

    move-result-wide p0

    invoke-virtual {p2, p0, p1}, LN0/c;->i(J)LN0/c;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final M0(Le1/v;)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lc0/g;->X:Z

    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e0(Lg1/j0;LL0/c;LD4/c;)Ljava/lang/Object;
    .locals 7

    new-instance v4, LL2/o;

    const/16 v0, 0xa

    invoke-direct {v4, p0, p1, p2, v0}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v6, Lc0/f;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lc0/f;-><init>(Lc0/g;Lg1/j0;LL0/c;LL2/o;LB4/d;)V

    invoke-static {v6, p3}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
