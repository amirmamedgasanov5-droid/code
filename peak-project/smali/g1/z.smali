.class public interface abstract Lg1/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/m;


# virtual methods
.method public N(Lg1/Q;Le1/K;I)I
    .locals 4

    new-instance v0, Le1/j;

    sget-object v1, Lg1/l0;->J:Lg1/l0;

    sget-object v2, Lg1/m0;->I:Lg1/m0;

    const/4 v3, 0x2

    invoke-direct {v0, p2, v1, v2, v3}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/4 p2, 0x0

    const/4 v1, 0x7

    invoke-static {p2, p3, v1}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Lg1/z;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->a()I

    move-result p1

    return p1
.end method

.method public Z(Lg1/Q;Le1/K;I)I
    .locals 4

    new-instance v0, Le1/j;

    sget-object v1, Lg1/l0;->I:Lg1/l0;

    sget-object v2, Lg1/m0;->I:Lg1/m0;

    const/4 v3, 0x2

    invoke-direct {v0, p2, v1, v2, v3}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/4 p2, 0x0

    const/4 v1, 0x7

    invoke-static {p2, p3, v1}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Lg1/z;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->a()I

    move-result p1

    return p1
.end method

.method public g0(Lg1/Q;Le1/K;I)I
    .locals 4

    new-instance v0, Le1/j;

    sget-object v1, Lg1/l0;->J:Lg1/l0;

    sget-object v2, Lg1/m0;->J:Lg1/m0;

    const/4 v3, 0x2

    invoke-direct {v0, p2, v1, v2, v3}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/4 p2, 0x0

    const/16 v1, 0xd

    invoke-static {p3, p2, v1}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Lg1/z;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->b()I

    move-result p1

    return p1
.end method

.method public abstract m(Le1/N;Le1/K;J)Le1/M;
.end method

.method public p0(Lg1/Q;Le1/K;I)I
    .locals 4

    new-instance v0, Le1/j;

    sget-object v1, Lg1/l0;->I:Lg1/l0;

    sget-object v2, Lg1/m0;->J:Lg1/m0;

    const/4 v3, 0x2

    invoke-direct {v0, p2, v1, v2, v3}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/4 p2, 0x0

    const/16 v1, 0xd

    invoke-static {p3, p2, v1}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Lg1/z;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->b()I

    move-result p1

    return p1
.end method
