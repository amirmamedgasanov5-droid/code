.class public final Lf0/Z;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lf0/d0;


# direct methods
.method public constructor <init>(Lf0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/Z;->N:Lf0/d0;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lf0/Z;

    iget-object v1, p0, Lf0/Z;->N:Lf0/d0;

    invoke-direct {v0, v1, p1}, Lf0/Z;-><init>(Lf0/d0;LB4/d;)V

    iput-object p2, v0, Lf0/Z;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/Z;->L:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    iget-object v4, p0, Lf0/Z;->N:Lf0/d0;

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v1, p0, Lf0/Z;->K:La1/r;

    iget-object v2, p0, Lf0/Z;->M:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lf0/Z;->M:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lf0/Z;->M:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, La1/F;

    iput-object v1, p0, Lf0/Z;->M:Ljava/lang/Object;

    iput v2, p0, Lf0/Z;->L:I

    invoke-static {v1, p0, v3}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    iget-wide v5, p1, La1/r;->c:J

    invoke-interface {v4}, Lf0/d0;->e()V

    move-object v2, v1

    move-object v1, p1

    :goto_1
    iput-object v2, p0, Lf0/Z;->M:Ljava/lang/Object;

    iput-object v1, p0, Lf0/Z;->K:La1/r;

    iput v3, p0, Lf0/Z;->L:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-virtual {v2, p1, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_2
    check-cast p1, La1/j;

    iget-object p1, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v5, :cond_6

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La1/r;

    iget-wide v8, v7, La1/r;->a:J

    iget-wide v10, v1, La1/r;->a:J

    invoke-static {v8, v9, v10, v11}, La1/q;->e(JJ)Z

    move-result v8

    if-eqz v8, :cond_5

    iget-boolean v7, v7, La1/r;->d:Z

    if-eqz v7, :cond_5

    goto :goto_1

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_6
    invoke-interface {v4}, Lf0/d0;->b()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/Z;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/Z;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/Z;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
