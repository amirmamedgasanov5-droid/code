.class public abstract LV/T;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/x0;


# instance fields
.field public Y:LV/v0;

.field public Z:LK4/c;

.field public a0:Z

.field public b0:LW/i;

.field public c0:LW4/c;

.field public d0:LW/b;

.field public e0:Z

.field public f0:J

.field public g0:La1/H;


# direct methods
.method public constructor <init>(LK4/c;ZLW/i;LV/v0;)V
    .locals 0

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p4, p0, LV/T;->Y:LV/v0;

    iput-object p1, p0, LV/T;->Z:LK4/c;

    iput-boolean p2, p0, LV/T;->a0:Z

    iput-object p3, p0, LV/T;->b0:LW/i;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, LV/T;->f0:J

    return-void
.end method

.method public static final n1(LV/T;LD4/c;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LV/N;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LV/N;

    iget v1, v0, LV/N;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/N;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/N;

    invoke-direct {v0, p0, p1}, LV/N;-><init>(LV/T;LD4/c;)V

    :goto_0
    iget-object p1, v0, LV/N;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/N;->N:I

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

    iget-object p1, p0, LV/T;->d0:LW/b;

    if-eqz p1, :cond_4

    iget-object v2, p0, LV/T;->b0:LW/i;

    if-eqz v2, :cond_3

    new-instance v4, LW/a;

    invoke-direct {v4, p1}, LW/a;-><init>(LW/b;)V

    iput v3, v0, LV/N;->N:I

    invoke-virtual {v2, v4, v0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p1, 0x0

    iput-object p1, p0, LV/T;->d0:LW/b;

    :cond_4
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, LV/T;->t1(J)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object v1
.end method

.method public static final o1(LV/T;LV/u;LD4/c;)Ljava/lang/Object;
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, LV/O;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LV/O;

    iget v1, v0, LV/O;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/O;->P:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/O;

    invoke-direct {v0, p0, p2}, LV/O;-><init>(LV/T;LD4/c;)V

    :goto_0
    iget-object p2, v0, LV/O;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/O;->P:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, LV/O;->M:LW/b;

    iget-object v0, v0, LV/O;->L:LV/u;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, v0, LV/O;->L:LV/u;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, LV/T;->d0:LW/b;

    if-eqz p2, :cond_4

    iget-object v2, p0, LV/T;->b0:LW/i;

    if-eqz v2, :cond_4

    new-instance v5, LW/a;

    invoke-direct {v5, p2}, LW/a;-><init>(LW/b;)V

    iput-object p1, v0, LV/O;->L:LV/u;

    iput v4, v0, LV/O;->P:I

    invoke-virtual {v2, v5, v0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    new-instance p2, LW/b;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iget-object v2, p0, LV/T;->b0:LW/i;

    if-eqz v2, :cond_6

    iput-object p1, v0, LV/O;->L:LV/u;

    iput-object p2, v0, LV/O;->M:LW/b;

    iput v3, v0, LV/O;->P:I

    invoke-virtual {v2, p2, v0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, p1

    move-object p1, p2

    :goto_2
    move-object p2, p1

    move-object p1, v0

    :cond_6
    iput-object p2, p0, LV/T;->d0:LW/b;

    iget-wide p1, p1, LV/u;->a:J

    invoke-virtual {p0, p1, p2}, LV/T;->s1(J)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object v1
.end method

.method public static final p1(LV/T;LV/v;LD4/c;)Ljava/lang/Object;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, LV/P;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LV/P;

    iget v1, v0, LV/P;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/P;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/P;

    invoke-direct {v0, p0, p2}, LV/P;-><init>(LV/T;LD4/c;)V

    :goto_0
    iget-object p2, v0, LV/P;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/P;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, LV/P;->L:LV/v;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, LV/T;->d0:LW/b;

    if-eqz p2, :cond_4

    iget-object v2, p0, LV/T;->b0:LW/i;

    if-eqz v2, :cond_3

    new-instance v4, LW/c;

    invoke-direct {v4, p2}, LW/c;-><init>(LW/b;)V

    iput-object p1, v0, LV/P;->L:LV/v;

    iput v3, v0, LV/P;->O:I

    invoke-virtual {v2, v4, v0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p2, 0x0

    iput-object p2, p0, LV/T;->d0:LW/b;

    :cond_4
    iget-wide p1, p1, LV/v;->a:J

    invoke-virtual {p0, p1, p2}, LV/T;->t1(J)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object v1
.end method


# virtual methods
.method public P0(La1/j;La1/k;J)V
    .locals 3

    iget-boolean v0, p0, LV/T;->a0:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LV/T;->g0:La1/H;

    if-nez v0, :cond_0

    new-instance v0, LT/q;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, LT/q;-><init>(ILjava/lang/Object;)V

    sget-object v1, La1/B;->a:La1/j;

    new-instance v1, La1/H;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2, v0}, La1/H;-><init>(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)V

    invoke-virtual {p0, v1}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object v1, p0, LV/T;->g0:La1/H;

    :cond_0
    iget-object v0, p0, LV/T;->g0:La1/H;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2, p3, p4}, La1/H;->P0(La1/j;La1/k;J)V

    :cond_1
    return-void
.end method

.method public final d1()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, LV/T;->e0:Z

    invoke-virtual {p0}, LV/T;->q1()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, LV/T;->f0:J

    return-void
.end method

.method public final q1()V
    .locals 3

    iget-object v0, p0, LV/T;->d0:LW/b;

    if-eqz v0, :cond_1

    iget-object v1, p0, LV/T;->b0:LW/i;

    if-eqz v1, :cond_0

    new-instance v2, LW/a;

    invoke-direct {v2, v0}, LW/a;-><init>(LW/b;)V

    invoke-virtual {v1, v2}, LW/i;->b(LW/h;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LV/T;->d0:LW/b;

    :cond_1
    return-void
.end method

.method public abstract r1(LV/Q;LV/S;)Ljava/lang/Object;
.end method

.method public abstract s1(J)V
.end method

.method public abstract t1(J)V
.end method

.method public abstract u1()Z
.end method

.method public final v0()V
    .locals 1

    iget-object v0, p0, LV/T;->g0:La1/H;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, La1/H;->v0()V

    :cond_0
    return-void
.end method

.method public final v1(LK4/c;ZLW/i;LV/v0;Z)V
    .locals 1

    iput-object p1, p0, LV/T;->Z:LK4/c;

    iget-boolean p1, p0, LV/T;->a0:Z

    const/4 v0, 0x1

    if-eq p1, p2, :cond_2

    iput-boolean p2, p0, LV/T;->a0:Z

    if-nez p2, :cond_1

    invoke-virtual {p0}, LV/T;->q1()V

    iget-object p1, p0, LV/T;->g0:La1/H;

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lg1/n;->l1(Lg1/m;)V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, LV/T;->g0:La1/H;

    :cond_1
    move p5, v0

    :cond_2
    iget-object p1, p0, LV/T;->b0:LW/i;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, LV/T;->q1()V

    iput-object p3, p0, LV/T;->b0:LW/i;

    :cond_3
    iget-object p1, p0, LV/T;->Y:LV/v0;

    if-eq p1, p4, :cond_4

    iput-object p4, p0, LV/T;->Y:LV/v0;

    goto :goto_0

    :cond_4
    move v0, p5

    :goto_0
    if-eqz v0, :cond_5

    iget-object p1, p0, LV/T;->g0:La1/H;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, La1/H;->m1()V

    :cond_5
    return-void
.end method
