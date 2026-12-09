.class public final Ls0/X;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Ls0/Y;

.field public final synthetic O:LV/W;


# direct methods
.method public constructor <init>(Ls0/Y;LV/W;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ls0/X;->N:Ls0/Y;

    iput-object p2, p0, Ls0/X;->O:LV/W;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Ls0/X;

    iget-object v0, p0, Ls0/X;->O:LV/W;

    iget-object v1, p0, Ls0/X;->N:Ls0/Y;

    invoke-direct {p2, v1, v0, p1}, Ls0/X;-><init>(Ls0/Y;LV/W;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ls0/X;->M:I

    iget-object v2, p0, Ls0/X;->N:Ls0/Y;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, v2, Ls0/Y;->k:Lv0/g0;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iput v3, p0, Ls0/X;->M:I

    sget-object v5, LT/l0;->J:LT/l0;

    iget-object v7, p0, Ls0/X;->O:LV/W;

    iget-object v6, v2, Ls0/Y;->p:LT/q0;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, LT/p0;

    const/4 v9, 0x0

    iget-object v8, v2, Ls0/Y;->o:LV/k;

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, LT/p0;-><init>(LT/l0;LT/q0;LK4/e;Ljava/lang/Object;LB4/d;)V

    invoke-static {p1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, v2, Ls0/Y;->k:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ls0/X;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ls0/X;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ls0/X;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
