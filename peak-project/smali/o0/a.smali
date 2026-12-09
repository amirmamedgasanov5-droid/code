.class public final Lo0/a;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lo0/e;

.field public final synthetic O:Lo0/p;


# direct methods
.method public constructor <init>(Lo0/e;Lo0/p;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lo0/a;->N:Lo0/e;

    iput-object p2, p0, Lo0/a;->O:Lo0/p;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, Lo0/a;

    iget-object v0, p0, Lo0/a;->O:Lo0/p;

    iget-object v1, p0, Lo0/a;->N:Lo0/e;

    invoke-direct {p2, v1, v0, p1}, Lo0/a;-><init>(Lo0/e;Lo0/p;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lo0/a;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LR/F0;

    const/16 v1, 0xe

    invoke-direct {p1, v1}, LR/F0;-><init>(I)V

    iput v3, p0, Lo0/a;->M:I

    iget-object v1, p0, LD4/c;->J:LB4/i;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v1}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v1

    new-instance v3, LF0/b;

    const/4 v4, 0x1

    invoke-direct {v3, v4, p1}, LF0/b;-><init>(ILK4/c;)V

    invoke-interface {v1, v3, p0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lo0/a;->N:Lo0/e;

    invoke-virtual {p1}, Lo0/e;->i()LX4/y;

    move-result-object p1

    if-eqz p1, :cond_4

    new-instance v1, LX4/r;

    iget-object v3, p0, Lo0/a;->O:Lo0/p;

    const/4 v4, 0x2

    invoke-direct {v1, v4, v3}, LX4/r;-><init>(ILjava/lang/Object;)V

    iput v2, p0, Lo0/a;->M:I

    check-cast p1, LX4/E;

    invoke-static {p1, v1, p0}, LX4/E;->k(LX4/E;LX4/f;LB4/d;)V

    return-object v0

    :cond_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lo0/a;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lo0/a;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lo0/a;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
