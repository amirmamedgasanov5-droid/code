.class public final Lf0/e0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lo0/l;


# direct methods
.method public constructor <init>(Lo0/l;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/e0;->N:Lo0/l;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, Lf0/e0;

    iget-object v0, p0, Lf0/e0;->N:Lo0/l;

    invoke-direct {p2, v0, p1}, Lf0/e0;-><init>(Lo0/l;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/e0;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v3, p0, Lf0/e0;->M:I

    iget-object p1, p0, Lf0/e0;->N:Lo0/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lo0/k;

    const/4 v3, 0x0

    invoke-direct {v1, p1, v3}, Lo0/k;-><init>(Lo0/l;LB4/d;)V

    invoke-static {v1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/e0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/e0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/e0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
