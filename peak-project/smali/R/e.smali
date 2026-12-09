.class public final LR/e;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:LR/c;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(Ljava/lang/Object;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/e;->N:Ljava/lang/Object;

    iput-object p2, p0, LR/e;->O:LR/c;

    iput-object p3, p0, LR/e;->P:Lv0/Y;

    iput-object p4, p0, LR/e;->Q:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LR/e;

    iget-object v3, p0, LR/e;->P:Lv0/Y;

    iget-object v4, p0, LR/e;->Q:Lv0/Y;

    iget-object v1, p0, LR/e;->N:Ljava/lang/Object;

    iget-object v2, p0, LR/e;->O:LR/c;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LR/e;-><init>(Ljava/lang/Object;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/e;->M:I

    iget-object v2, p0, LR/e;->O:LR/c;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, v2, LR/c;->e:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, LR/e;->N:Ljava/lang/Object;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, LR/g;->a:LR/i0;

    iget-object p1, p0, LR/e;->P:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, LR/l;

    iput v3, p0, LR/e;->M:I

    const/4 v8, 0x0

    const/16 v10, 0xc

    iget-object v4, p0, LR/e;->O:LR/c;

    iget-object v5, p0, LR/e;->N:Ljava/lang/Object;

    const/4 v7, 0x0

    move-object v9, p0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, LR/g;->a:LR/i0;

    iget-object p1, p0, LR/e;->Q:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/c;

    if-eqz p1, :cond_3

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/e;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/e;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/e;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
