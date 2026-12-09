.class public final LY/Q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/x;
.implements LH0/o;


# instance fields
.field public final a:LY/a;

.field public final b:Lv0/g0;

.field public final c:Lv0/g0;


# direct methods
.method public constructor <init>(LY/a;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/Q;->a:LY/a;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LY/Q;->b:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LY/Q;->c:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final e(Lf1/e;)V
    .locals 3

    sget-object v0, LY/c;->c:Lf1/f;

    invoke-interface {p1, v0}, Lf1/e;->q(Lf1/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LY/p0;

    new-instance v0, LY/y;

    iget-object v1, p0, LY/Q;->a:LY/a;

    invoke-direct {v0, v1, p1}, LY/y;-><init>(LY/a;LY/p0;)V

    iget-object v2, p0, LY/Q;->b:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    new-instance v0, LY/m0;

    invoke-direct {v0, p1, v1}, LY/m0;-><init>(LY/p0;LY/p0;)V

    iget-object p1, p0, LY/Q;->c:Lv0/g0;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    instance-of v0, p1, LY/Q;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    check-cast p1, LY/Q;

    iget-object p1, p1, LY/Q;->a:LY/a;

    iget-object v0, p0, LY/Q;->a:LY/a;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, LY/Q;->a:LY/a;

    invoke-virtual {v0}, LY/a;->hashCode()I

    move-result v0

    return v0
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 6

    iget-object v0, p0, LY/Q;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY/p0;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-interface {v1, p1, v2}, LY/p0;->a(LD1/c;LD1/m;)I

    move-result v1

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY/p0;

    invoke-interface {v2, p1}, LY/p0;->c(LD1/c;)I

    move-result v2

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LY/p0;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v4

    invoke-interface {v3, p1, v4}, LY/p0;->b(LD1/c;LD1/m;)I

    move-result v3

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LY/p0;

    invoke-interface {v0, p1}, LY/p0;->d(LD1/c;)I

    move-result v0

    add-int/2addr v3, v1

    add-int/2addr v0, v2

    neg-int v4, v3

    neg-int v5, v0

    invoke-static {v4, v5, p3, p4}, LD1/b;->i(IIJ)J

    move-result-wide v4

    invoke-interface {p2, v4, v5}, Le1/K;->q(J)Le1/X;

    move-result-object p2

    iget v4, p2, Le1/X;->I:I

    add-int/2addr v4, v3

    invoke-static {v4, p3, p4}, LD1/b;->g(IJ)I

    move-result v3

    iget v4, p2, Le1/X;->J:I

    add-int/2addr v4, v0

    invoke-static {v4, p3, p4}, LD1/b;->f(IJ)I

    move-result p3

    new-instance p4, LY/P;

    const/4 v0, 0x0

    invoke-direct {p4, p2, v1, v2, v0}, LY/P;-><init>(Ljava/lang/Object;III)V

    sget-object p2, Ly4/t;->I:Ly4/t;

    invoke-interface {p1, v3, p3, p2, p4}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object p1

    return-object p1
.end method
