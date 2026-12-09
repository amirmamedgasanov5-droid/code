.class public final LQ/t;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LR/x0;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>(LR/x0;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LQ/t;->O:LR/x0;

    iput-object p2, p0, LQ/t;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LQ/t;

    iget-object v1, p0, LQ/t;->O:LR/x0;

    iget-object v2, p0, LQ/t;->P:Lv0/Y;

    invoke-direct {v0, v1, v2, p1}, LQ/t;-><init>(LR/x0;Lv0/Y;LB4/d;)V

    iput-object p2, v0, LQ/t;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LQ/t;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LQ/t;->N:Ljava/lang/Object;

    check-cast p1, Lv0/n0;

    new-instance v1, LH1/G;

    iget-object v3, p0, LQ/t;->O:LR/x0;

    const/4 v4, 0x2

    invoke-direct {v1, v4, v3}, LH1/G;-><init>(ILjava/lang/Object;)V

    invoke-static {v1}, Lv0/b;->z(LK4/a;)LX4/l;

    move-result-object v1

    new-instance v4, LM2/f0;

    iget-object v5, p0, LQ/t;->P:Lv0/Y;

    const/4 v6, 0x1

    invoke-direct {v4, p1, v3, v5, v6}, LM2/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v2, p0, LQ/t;->M:I

    invoke-virtual {v1, v4, p0}, LX4/l;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lv0/n0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LQ/t;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LQ/t;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LQ/t;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
