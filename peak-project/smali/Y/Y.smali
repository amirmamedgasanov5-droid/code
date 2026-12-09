.class public final LY/Y;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:F

.field public X:F

.field public Y:Z


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 2

    invoke-interface {p2, p3, p4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget p3, p2, Le1/X;->I:I

    iget p4, p2, Le1/X;->J:I

    new-instance v0, LL2/n;

    const/16 v1, 0x19

    invoke-direct {v0, p0, v1, p2}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, p3, p4, p2, v0}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
