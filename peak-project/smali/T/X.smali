.class public final LT/X;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/x0;


# instance fields
.field public W:LW/i;

.field public X:LW/f;


# direct methods
.method public static final k1(LT/X;LD4/c;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LT/T;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LT/T;

    iget v1, v0, LT/T;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LT/T;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LT/T;

    invoke-direct {v0, p0, p1}, LT/T;-><init>(LT/X;LD4/c;)V

    :goto_0
    iget-object p1, v0, LT/T;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LT/T;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v0, v0, LT/T;->L:LW/f;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LT/X;->X:LW/f;

    if-nez p1, :cond_4

    new-instance p1, LW/f;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iget-object v2, p0, LT/X;->W:LW/i;

    iput-object p1, v0, LT/T;->L:LW/f;

    iput v3, v0, LT/T;->O:I

    invoke-virtual {v2, p1, v0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, p1

    :goto_1
    iput-object v0, p0, LT/X;->X:LW/f;

    :cond_4
    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object v1
.end method

.method public static final l1(LT/X;LD4/c;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LT/U;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LT/U;

    iget v1, v0, LT/U;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LT/U;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LT/U;

    invoke-direct {v0, p0, p1}, LT/U;-><init>(LT/X;LD4/c;)V

    :goto_0
    iget-object p1, v0, LT/U;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LT/U;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LT/X;->X:LW/f;

    if-eqz p1, :cond_4

    new-instance v2, LW/g;

    invoke-direct {v2, p1}, LW/g;-><init>(LW/f;)V

    iget-object p1, p0, LT/X;->W:LW/i;

    iput v3, v0, LT/U;->N:I

    invoke-virtual {p1, v2, v0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p1, 0x0

    iput-object p1, p0, LT/X;->X:LW/f;

    :cond_4
    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object v1
.end method


# virtual methods
.method public final P0(La1/j;La1/k;J)V
    .locals 0

    sget-object p3, La1/k;->J:La1/k;

    if-ne p2, p3, :cond_1

    iget p1, p1, La1/j;->e:I

    const/4 p2, 0x4

    invoke-static {p1, p2}, La1/q;->d(II)Z

    move-result p2

    const/4 p3, 0x3

    const/4 p4, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object p1

    new-instance p2, LT/V;

    invoke-direct {p2, p0, p4}, LT/V;-><init>(LT/X;LB4/d;)V

    invoke-static {p1, p4, p4, p2, p3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_0

    :cond_0
    const/4 p2, 0x5

    invoke-static {p1, p2}, La1/q;->d(II)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object p1

    new-instance p2, LT/W;

    invoke-direct {p2, p0, p4}, LT/W;-><init>(LT/X;LB4/d;)V

    invoke-static {p1, p4, p4, p2, p3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_1
    :goto_0
    return-void
.end method

.method public final d1()V
    .locals 0

    invoke-virtual {p0}, LT/X;->m1()V

    return-void
.end method

.method public final m1()V
    .locals 2

    iget-object v0, p0, LT/X;->X:LW/f;

    if-eqz v0, :cond_0

    new-instance v1, LW/g;

    invoke-direct {v1, v0}, LW/g;-><init>(LW/f;)V

    iget-object v0, p0, LT/X;->W:LW/i;

    invoke-virtual {v0, v1}, LW/i;->b(LW/h;)V

    const/4 v0, 0x0

    iput-object v0, p0, LT/X;->X:LW/f;

    :cond_0
    return-void
.end method

.method public final v0()V
    .locals 0

    invoke-virtual {p0}, LT/X;->m1()V

    return-void
.end method
