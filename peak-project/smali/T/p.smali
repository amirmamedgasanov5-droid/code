.class public final LT/p;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LT/r;


# direct methods
.method public constructor <init>(LT/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT/p;->M:LT/r;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LT/p;

    iget-object v1, p0, LT/p;->M:LT/r;

    invoke-direct {v0, v1, p1}, LT/p;-><init>(LT/r;LB4/d;)V

    iput-object p2, v0, LT/p;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LT/p;->K:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-object v4, p0, LT/p;->M:LT/r;

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, LT/p;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LT/p;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LT/p;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, La1/F;

    iput-object v1, p0, LT/p;->L:Ljava/lang/Object;

    iput v3, p0, LT/p;->K:I

    invoke-static {v1, p0, v2}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    iget-wide v5, p1, La1/r;->a:J

    iput-wide v5, v4, LT/r;->h:J

    iget-wide v5, p1, La1/r;->c:J

    iput-wide v5, v4, LT/r;->b:J

    :cond_4
    iput-object v1, p0, LT/p;->L:Ljava/lang/Object;

    iput v2, p0, LT/p;->K:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-virtual {v1, p1, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    check-cast p1, La1/j;

    iget-object p1, p1, La1/j;->a:Ljava/lang/Object;

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    move v7, v6

    :goto_2
    if-ge v7, v5, :cond_7

    invoke-interface {p1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, La1/r;

    iget-boolean v9, v9, La1/r;->d:Z

    if-eqz v9, :cond_6

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_7
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_3
    if-ge v6, p1, :cond_9

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, La1/r;

    iget-wide v7, v7, La1/r;->a:J

    iget-wide v9, v4, LT/r;->h:J

    invoke-static {v7, v8, v9, v10}, La1/q;->e(JJ)Z

    move-result v7

    if-eqz v7, :cond_8

    goto :goto_4

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_9
    const/4 v5, 0x0

    :goto_4
    check-cast v5, La1/r;

    if-nez v5, :cond_a

    invoke-static {v3}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, La1/r;

    :cond_a
    if-eqz v5, :cond_b

    iget-wide v6, v5, La1/r;->a:J

    iput-wide v6, v4, LT/r;->h:J

    iget-wide v5, v5, La1/r;->c:J

    iput-wide v5, v4, LT/r;->b:J

    :cond_b
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    const-wide/16 v0, -0x1

    iput-wide v0, v4, LT/r;->h:J

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT/p;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT/p;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT/p;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
