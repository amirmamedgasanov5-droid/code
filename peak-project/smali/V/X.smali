.class public final LV/X;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/Z;

.field public final synthetic P:J


# direct methods
.method public constructor <init>(LV/Z;JLB4/d;)V
    .locals 0

    iput-object p1, p0, LV/X;->O:LV/Z;

    iput-wide p2, p0, LV/X;->P:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LV/X;

    iget-object v1, p0, LV/X;->O:LV/Z;

    iget-wide v2, p0, LV/X;->P:J

    invoke-direct {v0, v1, v2, v3, p1}, LV/X;-><init>(LV/Z;JLB4/d;)V

    iput-object p2, v0, LV/X;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/X;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/X;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iget-object v1, p0, LV/X;->O:LV/Z;

    iget-object v1, v1, LV/Z;->k0:LK4/f;

    new-instance v3, LN0/b;

    iget-wide v4, p0, LV/X;->P:J

    invoke-direct {v3, v4, v5}, LN0/b;-><init>(J)V

    iput v2, p0, LV/X;->M:I

    invoke-interface {v1, p1, v3, p0}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/X;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/X;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/X;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
