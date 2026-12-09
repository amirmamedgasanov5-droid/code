.class public final LR/b0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public M:I

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:LR/f0;

.field public final synthetic Q:LR/x0;

.field public final synthetic R:F


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;LR/f0;LR/x0;FLB4/d;)V
    .locals 0

    iput-object p1, p0, LR/b0;->N:Ljava/lang/Object;

    iput-object p2, p0, LR/b0;->O:Ljava/lang/Object;

    iput-object p3, p0, LR/b0;->P:LR/f0;

    iput-object p4, p0, LR/b0;->Q:LR/x0;

    iput p5, p0, LR/b0;->R:F

    const/4 p1, 0x1

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/b0;->M:I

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

    new-instance p1, LR/a0;

    iget-object v6, p0, LR/b0;->P:LR/f0;

    iget-object v7, p0, LR/b0;->Q:LR/x0;

    iget-object v4, p0, LR/b0;->N:Ljava/lang/Object;

    iget-object v5, p0, LR/b0;->O:Ljava/lang/Object;

    iget v8, p0, LR/b0;->R:F

    const/4 v9, 0x0

    move-object v3, p1

    invoke-direct/range {v3 .. v9}, LR/a0;-><init>(Ljava/lang/Object;Ljava/lang/Object;LR/f0;LR/x0;FLB4/d;)V

    iput v2, p0, LR/b0;->M:I

    invoke-static {p1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    move-object v6, p1

    check-cast v6, LB4/d;

    new-instance p1, LR/b0;

    iget-object v4, p0, LR/b0;->Q:LR/x0;

    iget v5, p0, LR/b0;->R:F

    iget-object v1, p0, LR/b0;->N:Ljava/lang/Object;

    iget-object v2, p0, LR/b0;->O:Ljava/lang/Object;

    iget-object v3, p0, LR/b0;->P:LR/f0;

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, LR/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;LR/f0;LR/x0;FLB4/d;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, v0}, LR/b0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
