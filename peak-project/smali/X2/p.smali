.class public final LX2/p;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LK4/a;


# direct methods
.method public constructor <init>(LK4/a;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/p;->M:LK4/a;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LX2/p;

    iget-object v1, p0, LX2/p;->M:LK4/a;

    invoke-direct {v0, v1, p1}, LX2/p;-><init>(LK4/a;LB4/d;)V

    iput-object p2, v0, LX2/p;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, LX2/p;->L:Ljava/lang/Object;

    check-cast v0, La1/F;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LX2/p;->K:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v0, p0, LX2/p;->L:Ljava/lang/Object;

    iput v5, p0, LX2/p;->K:I

    invoke-static {v0, p0, v3}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    new-instance p1, LX2/o;

    invoke-direct {p1, v6}, LD4/i;-><init>(LB4/d;)V

    iput-object v0, p0, LX2/p;->L:Ljava/lang/Object;

    iput v4, p0, LX2/p;->K:I

    const-wide/16 v4, 0x5dc

    invoke-virtual {v0, v4, v5, p1, p0}, La1/F;->O(JLK4/e;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    check-cast p1, La1/r;

    if-nez p1, :cond_6

    iget-object p1, p0, LX2/p;->M:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    iput-object v6, p0, LX2/p;->L:Ljava/lang/Object;

    iput v3, p0, LX2/p;->K:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-static {v0, p1, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/p;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/p;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/p;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
