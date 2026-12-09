.class public final LR2/i;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Z

.field public final synthetic O:LL2/j;

.field public final synthetic P:LR/c;

.field public final synthetic Q:F


# direct methods
.method public constructor <init>(ZLL2/j;LR/c;FLB4/d;)V
    .locals 0

    iput-boolean p1, p0, LR2/i;->N:Z

    iput-object p2, p0, LR2/i;->O:LL2/j;

    iput-object p3, p0, LR2/i;->P:LR/c;

    iput p4, p0, LR2/i;->Q:F

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LR2/i;

    iget-object v3, p0, LR2/i;->P:LR/c;

    iget v4, p0, LR2/i;->Q:F

    iget-boolean v1, p0, LR2/i;->N:Z

    iget-object v2, p0, LR2/i;->O:LL2/j;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LR2/i;-><init>(ZLL2/j;LR/c;FLB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR2/i;->M:I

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

    iget-boolean p1, p0, LR2/i;->N:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, LR2/i;->O:LL2/j;

    invoke-virtual {p1}, LL2/j;->a()V

    iget p1, p0, LR2/i;->Q:F

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr p1, v1

    iput v2, p0, LR2/i;->M:I

    iget-object v1, p0, LR2/i;->P:LR/c;

    invoke-static {v1, p1, p0}, LR2/q;->d(LR/c;FLD4/c;)Ljava/lang/Object;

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

    invoke-virtual {p0, p2, p1}, LR2/i;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/i;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/i;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
