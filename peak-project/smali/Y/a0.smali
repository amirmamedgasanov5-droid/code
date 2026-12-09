.class public final LY/a0;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;


# instance fields
.field public W:F

.field public X:F

.field public Y:F

.field public Z:F

.field public a0:Z


# virtual methods
.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 5

    iget v0, p0, LY/a0;->W:F

    invoke-interface {p1, v0}, LD1/c;->A(F)I

    move-result v0

    iget v1, p0, LY/a0;->Y:F

    invoke-interface {p1, v1}, LD1/c;->A(F)I

    move-result v1

    add-int/2addr v1, v0

    iget v0, p0, LY/a0;->X:F

    invoke-interface {p1, v0}, LD1/c;->A(F)I

    move-result v0

    iget v2, p0, LY/a0;->Z:F

    invoke-interface {p1, v2}, LD1/c;->A(F)I

    move-result v2

    add-int/2addr v2, v0

    neg-int v0, v1

    neg-int v3, v2

    invoke-static {v0, v3, p3, p4}, LD1/b;->i(IIJ)J

    move-result-wide v3

    invoke-interface {p2, v3, v4}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget v0, p2, Le1/X;->I:I

    add-int/2addr v0, v1

    invoke-static {v0, p3, p4}, LD1/b;->g(IJ)I

    move-result v0

    iget v1, p2, Le1/X;->J:I

    add-int/2addr v1, v2

    invoke-static {v1, p3, p4}, LD1/b;->f(IJ)I

    move-result p3

    new-instance p4, LL2/n;

    const/16 v1, 0x1b

    invoke-direct {p4, p0, v1, p2}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, v0, p3, p2, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
