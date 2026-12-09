.class public final LM2/g0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:LP4/e;

.field public final synthetic P:LL2/j;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;LP4/e;LL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/g0;->N:LR/c;

    iput-object p2, p0, LM2/g0;->O:LP4/e;

    iput-object p3, p0, LM2/g0;->P:LL2/j;

    iput-object p4, p0, LM2/g0;->Q:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LM2/g0;

    iget-object v4, p0, LM2/g0;->Q:Lv0/Y;

    iget-object v1, p0, LM2/g0;->N:LR/c;

    iget-object v2, p0, LM2/g0;->O:LP4/e;

    iget-object v3, p0, LM2/g0;->P:LL2/j;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LM2/g0;-><init>(LR/c;LP4/e;LL2/j;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LM2/g0;->M:I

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

    new-instance p1, Lkotlin/jvm/internal/t;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v1, LG0/c;

    iget-object v4, p0, LM2/g0;->N:LR/c;

    iget-object v5, p0, LM2/g0;->O:LP4/e;

    const/4 v6, 0x1

    invoke-direct {v1, v4, v6, v5}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v1}, Lv0/b;->z(LK4/a;)LX4/l;

    move-result-object v1

    invoke-static {v1}, LX4/F;->e(LX4/e;)LX4/e;

    move-result-object v1

    new-instance v4, LM2/f0;

    iget-object v5, p0, LM2/g0;->Q:Lv0/Y;

    iget-object v6, p0, LM2/g0;->P:LL2/j;

    const/4 v7, 0x0

    invoke-direct {v4, p1, v6, v5, v7}, LM2/f0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v3, p0, LM2/g0;->M:I

    new-instance p1, Lkotlin/jvm/internal/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v3, LW/n;

    const/4 v5, 0x1

    invoke-direct {v3, p1, v5, v4}, LW/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v1, v3, p0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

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

    invoke-virtual {p0, p2, p1}, LM2/g0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/g0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/g0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
