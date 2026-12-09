.class public final Lq0/B;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:LT3/h;

.field public final synthetic N:LF0/A;

.field public final synthetic O:Lf0/d0;


# direct methods
.method public constructor <init>(LT3/h;LF0/A;Lf0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lq0/B;->M:LT3/h;

    iput-object p2, p0, Lq0/B;->N:LF0/A;

    iput-object p3, p0, Lq0/B;->O:Lf0/d0;

    invoke-direct {p0, p4}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, Lq0/B;

    iget-object v1, p0, Lq0/B;->N:LF0/A;

    iget-object v2, p0, Lq0/B;->O:Lf0/d0;

    iget-object v3, p0, Lq0/B;->M:LT3/h;

    invoke-direct {v0, v3, v1, v2, p1}, Lq0/B;-><init>(LT3/h;LF0/A;Lf0/d0;LB4/d;)V

    iput-object p2, v0, Lq0/B;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lq0/B;->K:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eqz v1, :cond_3

    if-eq v1, v2, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_4

    :cond_2
    iget-object v1, p0, Lq0/B;->L:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lq0/B;->L:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, La1/F;

    iput-object v1, p0, Lq0/B;->L:Ljava/lang/Object;

    iput v2, p0, Lq0/B;->K:I

    invoke-static {v1, p0}, LP3/m0;->a(La1/F;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    check-cast p1, La1/j;

    invoke-static {p1}, LP3/m0;->d(La1/j;)Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_7

    iget v2, p1, La1/j;->d:I

    and-int/lit8 v2, v2, 0x21

    if-eqz v2, :cond_7

    iget-object v2, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_6

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La1/r;

    invoke-virtual {v8}, La1/r;->b()Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_6
    iput-object v5, p0, Lq0/B;->L:Ljava/lang/Object;

    iput v4, p0, Lq0/B;->K:I

    iget-object v2, p0, Lq0/B;->N:LF0/A;

    iget-object v3, p0, Lq0/B;->M:LT3/h;

    invoke-static {v1, v3, v2, p1, p0}, LP3/m0;->b(La1/F;LT3/h;LF0/A;La1/j;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    return-object v0

    :cond_7
    :goto_3
    invoke-static {p1}, LP3/m0;->d(La1/j;)Z

    move-result v2

    if-nez v2, :cond_8

    iput-object v5, p0, Lq0/B;->L:Ljava/lang/Object;

    iput v3, p0, Lq0/B;->K:I

    iget-object v2, p0, Lq0/B;->O:Lf0/d0;

    invoke-static {v1, v2, p1, p0}, LP3/m0;->c(La1/F;Lf0/d0;La1/j;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    return-object v0

    :cond_8
    :goto_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lq0/B;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lq0/B;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lq0/B;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
