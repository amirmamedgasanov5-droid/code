.class public final La0/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:La0/s;

.field public final b:La0/g;

.field public final c:La0/c;

.field public final d:LF0/A;


# direct methods
.method public constructor <init>(La0/s;La0/g;La0/c;LF0/A;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La0/i;->a:La0/s;

    iput-object p2, p0, La0/i;->b:La0/g;

    iput-object p3, p0, La0/i;->c:La0/c;

    iput-object p4, p0, La0/i;->d:LF0/A;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/Object;Lv0/r;I)V
    .locals 8

    const v0, -0x1b900aca

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p1}, Lv0/r;->d(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v1, p4, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p4, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    if-eq v1, v2, :cond_6

    const/4 v1, 0x1

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p3, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, La0/i;->a:La0/s;

    iget-object v4, v1, La0/s;->r:Lb0/K;

    new-instance v1, La0/h;

    invoke-direct {v1, p0, p1}, La0/h;-><init>(La0/i;I)V

    const v2, -0x3128503e

    invoke-static {v2, v1, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    shr-int/lit8 v1, v0, 0x3

    and-int/lit8 v1, v1, 0xe

    or-int/lit16 v1, v1, 0xc00

    shl-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int v7, v1, v0

    move-object v2, p2

    move v3, p1

    move-object v6, p3

    invoke-static/range {v2 .. v7}, Lb0/D;->b(Ljava/lang/Object;ILb0/K;LD0/g;Lv0/r;I)V

    goto :goto_5

    :cond_7
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_8

    new-instance v0, LL2/d;

    invoke-direct {v0, p0, p1, p2, p4}, LL2/d;-><init>(La0/i;ILjava/lang/Object;I)V

    iput-object v0, p3, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public final b(I)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, La0/i;->b:La0/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, La0/g;->a:LF0/A;

    invoke-virtual {v0, p1}, LF0/A;->c(I)Lb0/i;

    move-result-object v0

    iget v1, v0, Lb0/i;->a:I

    sub-int/2addr p1, v1

    iget-object v0, v0, Lb0/i;->c:LB/d;

    iget-object v0, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LK4/c;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final c()I
    .locals 1

    iget-object v0, p0, La0/i;->b:La0/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, La0/g;->a:LF0/A;

    iget v0, v0, LF0/A;->I:I

    return v0
.end method

.method public final d(I)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, La0/i;->d:LF0/A;

    iget v1, v0, LF0/A;->I:I

    sub-int v1, p1, v1

    if-ltz v1, :cond_0

    iget-object v0, v0, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    array-length v2, v0

    if-ge v1, v2, :cond_0

    aget-object v0, v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    iget-object v0, p0, La0/i;->b:La0/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, La0/g;->a:LF0/A;

    invoke-virtual {v0, p1}, LF0/A;->c(I)Lb0/i;

    move-result-object v0

    iget v1, v0, Lb0/i;->a:I

    sub-int v1, p1, v1

    iget-object v0, v0, Lb0/i;->c:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LK4/c;

    if-eqz v0, :cond_1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    :cond_1
    new-instance v0, Lb0/g;

    invoke-direct {v0, p1}, Lb0/g;-><init>(I)V

    :cond_2
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    instance-of v0, p1, La0/i;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    check-cast p1, La0/i;

    iget-object p1, p1, La0/i;->b:La0/g;

    iget-object v0, p0, La0/i;->b:La0/g;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, La0/i;->b:La0/g;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
