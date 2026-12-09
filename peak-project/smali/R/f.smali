.class public final LR/f;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LW4/b;

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LW4/g;

.field public final synthetic Q:LR/c;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;


# direct methods
.method public constructor <init>(LW4/g;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/f;->P:LW4/g;

    iput-object p2, p0, LR/f;->Q:LR/c;

    iput-object p3, p0, LR/f;->R:Lv0/Y;

    iput-object p4, p0, LR/f;->S:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LR/f;

    iget-object v3, p0, LR/f;->R:Lv0/Y;

    iget-object v4, p0, LR/f;->S:Lv0/Y;

    iget-object v1, p0, LR/f;->P:LW4/g;

    iget-object v2, p0, LR/f;->Q:LR/c;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LR/f;-><init>(LW4/g;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v6, LR/f;->O:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/f;->N:I

    iget-object v2, p0, LR/f;->P:LW4/g;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v1, p0, LR/f;->M:LW4/b;

    iget-object v4, p0, LR/f;->O:Ljava/lang/Object;

    check-cast v4, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/f;->O:Ljava/lang/Object;

    check-cast p1, LU4/w;

    invoke-interface {v2}, LW4/p;->iterator()LW4/b;

    move-result-object v1

    move-object v4, p1

    :goto_0
    iput-object v4, p0, LR/f;->O:Ljava/lang/Object;

    iput-object v1, p0, LR/f;->M:LW4/b;

    iput v3, p0, LR/f;->N:I

    invoke-virtual {v1, p0}, LW4/b;->a(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v1}, LW4/b;->c()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v2}, LW4/p;->b()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, LW4/i;

    const/4 v7, 0x0

    if-nez v6, :cond_3

    goto :goto_2

    :cond_3
    move-object v5, v7

    :goto_2
    if-nez v5, :cond_4

    move-object v9, p1

    goto :goto_3

    :cond_4
    move-object v9, v5

    :goto_3
    new-instance p1, LR/e;

    iget-object v12, p0, LR/f;->S:Lv0/Y;

    iget-object v11, p0, LR/f;->R:Lv0/Y;

    iget-object v10, p0, LR/f;->Q:LR/c;

    const/4 v13, 0x0

    move-object v8, p1

    invoke-direct/range {v8 .. v13}, LR/e;-><init>(Ljava/lang/Object;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    const/4 v5, 0x3

    invoke-static {v4, v7, v7, p1, v5}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_0

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/f;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/f;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
