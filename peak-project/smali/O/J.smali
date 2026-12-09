.class public final LO/J;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LB0/c;

.field public L:LO/K;

.field public M:[J

.field public N:I

.field public O:I

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:LO/K;

.field public final synthetic R:LB0/c;


# direct methods
.method public constructor <init>(LO/K;LB0/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LO/J;->Q:LO/K;

    iput-object p2, p0, LO/J;->R:LB0/c;

    invoke-direct {p0, p3}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LO/J;

    iget-object v1, p0, LO/J;->Q:LO/K;

    iget-object v2, p0, LO/J;->R:LB0/c;

    invoke-direct {v0, v1, v2, p1}, LO/J;-><init>(LO/K;LB0/c;LB4/d;)V

    iput-object p2, v0, LO/J;->P:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LO/J;->O:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, LO/J;->N:I

    iget-object v3, p0, LO/J;->M:[J

    iget-object v4, p0, LO/J;->L:LO/K;

    iget-object v5, p0, LO/J;->K:LB0/c;

    iget-object v6, p0, LO/J;->P:Ljava/lang/Object;

    check-cast v6, LR4/h;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LO/J;->P:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, LR4/h;

    iget-object v4, p0, LO/J;->Q:LO/K;

    iget-object p1, v4, LO/K;->J:LO/I;

    iget-object v3, p1, LO/I;->c:[J

    iget v1, p1, LO/I;->e:I

    iget-object v5, p0, LO/J;->R:LB0/c;

    :goto_0
    const p1, 0x7fffffff

    if-eq v1, p1, :cond_2

    aget-wide v7, v3, v1

    const/16 p1, 0x1f

    shr-long/2addr v7, p1

    const-wide/32 v9, 0x7fffffff

    and-long/2addr v7, v9

    long-to-int p1, v7

    iput v1, v5, LB0/c;->J:I

    iget-object v7, v4, LO/K;->J:LO/I;

    iget-object v7, v7, LO/I;->b:[Ljava/lang/Object;

    aget-object v1, v7, v1

    iput-object v6, p0, LO/J;->P:Ljava/lang/Object;

    iput-object v5, p0, LO/J;->K:LB0/c;

    iput-object v4, p0, LO/J;->L:LO/K;

    iput-object v3, p0, LO/J;->M:[J

    iput p1, p0, LO/J;->N:I

    iput v2, p0, LO/J;->O:I

    invoke-virtual {v6, p0, v1}, LR4/h;->b(LB4/d;Ljava/lang/Object;)V

    return-object v0

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LR4/h;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LO/J;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LO/J;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LO/J;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
