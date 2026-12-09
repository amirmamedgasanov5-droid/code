.class public final LM2/S;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LU4/o0;

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LR/c;

.field public final synthetic Q:F

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;FLv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/S;->P:LR/c;

    iput p2, p0, LM2/S;->Q:F

    iput-object p3, p0, LM2/S;->R:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LM2/S;

    iget v1, p0, LM2/S;->Q:F

    iget-object v2, p0, LM2/S;->R:Lv0/Y;

    iget-object v3, p0, LM2/S;->P:LR/c;

    invoke-direct {v0, v3, v1, v2, p1}, LM2/S;-><init>(LR/c;FLv0/Y;LB4/d;)V

    iput-object p2, v0, LM2/S;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    iget-object v0, p0, LM2/S;->O:Ljava/lang/Object;

    check-cast v0, LU4/w;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LM2/S;->N:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v0, p0, LM2/S;->M:LU4/o0;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LM2/Q;

    iget-object v2, p0, LM2/S;->P:LR/c;

    iget v5, p0, LM2/S;->Q:F

    iget-object v6, p0, LM2/S;->R:Lv0/Y;

    invoke-direct {p1, v2, v5, v6, v3}, LM2/Q;-><init>(LR/c;FLv0/Y;LB4/d;)V

    const/4 v2, 0x3

    invoke-static {v0, v3, v3, p1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v0

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v5}, Ljava/lang/Float;-><init>(F)V

    sget-object v8, LM2/a0;->b:LR/i0;

    iput-object v3, p0, LM2/S;->O:Ljava/lang/Object;

    iput-object v0, p0, LM2/S;->M:LU4/o0;

    iput v4, p0, LM2/S;->N:I

    const/4 v10, 0x0

    const/16 v12, 0xc

    iget-object v6, p0, LM2/S;->P:LR/c;

    const/4 v9, 0x0

    move-object v11, p0

    invoke-static/range {v6 .. v12}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    invoke-interface {v0, v3}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/S;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/S;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/S;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
