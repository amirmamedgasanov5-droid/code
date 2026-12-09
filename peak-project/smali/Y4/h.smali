.class public abstract LY4/h;
.super LY4/f;
.source "SourceFile"


# instance fields
.field public final L:LX4/e;


# direct methods
.method public constructor <init>(LX4/e;LB4/i;ILW4/a;)V
    .locals 0

    invoke-direct {p0, p2, p3, p4}, LY4/f;-><init>(LB4/i;ILW4/a;)V

    iput-object p1, p0, LY4/h;->L:LX4/e;

    return-void
.end method


# virtual methods
.method public final c(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 7

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget v1, p0, LY4/f;->J:I

    const/4 v2, -0x3

    const/4 v3, 0x0

    sget-object v4, LC4/a;->I:LC4/a;

    if-ne v1, v2, :cond_4

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v5, LU4/p;->K:LU4/p;

    iget-object v6, p0, LY4/f;->I:LB4/i;

    invoke-interface {v6, v5, v2}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v1, v6}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    invoke-static {v1, v6, v2}, LU4/y;->h(LB4/i;LB4/i;Z)LB4/i;

    move-result-object v2

    :goto_0
    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p0, p1, p2}, LY4/h;->h(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_6

    :goto_1
    move-object v0, p1

    goto :goto_5

    :cond_1
    sget-object v5, LB4/e;->I:LB4/e;

    invoke-interface {v2, v5}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v6

    invoke-interface {v1, v5}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    invoke-static {v6, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v1

    instance-of v5, p1, LY4/v;

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    instance-of v5, p1, LY4/q;

    :goto_2
    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    new-instance v5, LM2/f0;

    invoke-direct {v5, p1, v1}, LM2/f0;-><init>(LX4/f;LB4/i;)V

    move-object p1, v5

    :goto_3
    new-instance v1, LY4/g;

    invoke-direct {v1, p0, v3}, LY4/g;-><init>(LY4/h;LB4/d;)V

    invoke-static {v2}, LZ4/a;->l(LB4/i;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, p1, v3, v1, p2}, LY4/b;->a(LB4/i;Ljava/lang/Object;Ljava/lang/Object;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_6

    goto :goto_1

    :cond_4
    new-instance v1, LY4/d;

    invoke-direct {v1, p1, p0, v3}, LY4/d;-><init>(LX4/f;LY4/f;LB4/d;)V

    invoke-static {v1, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_5

    goto :goto_4

    :cond_5
    move-object p1, v0

    :goto_4
    if-ne p1, v4, :cond_6

    goto :goto_1

    :cond_6
    :goto_5
    return-object v0
.end method

.method public final d(LW4/o;LY4/e;)Ljava/lang/Object;
    .locals 1

    new-instance v0, LY4/v;

    invoke-direct {v0, p1}, LY4/v;-><init>(LW4/o;)V

    invoke-virtual {p0, v0, p2}, LY4/h;->h(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p1
.end method

.method public abstract h(LX4/f;LB4/d;)Ljava/lang/Object;
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, LY4/h;->L:LX4/e;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-super {p0}, LY4/f;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
