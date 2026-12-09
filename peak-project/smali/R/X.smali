.class public final LR/X;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public M:I

.field public final synthetic N:LR/x0;

.field public final synthetic O:LR/f0;

.field public final synthetic P:Ljava/lang/Object;

.field public final synthetic Q:LR/z;


# direct methods
.method public constructor <init>(LB4/d;LR/z;LR/f0;LR/x0;Ljava/lang/Object;)V
    .locals 0

    iput-object p4, p0, LR/X;->N:LR/x0;

    iput-object p3, p0, LR/X;->O:LR/f0;

    iput-object p5, p0, LR/X;->P:Ljava/lang/Object;

    iput-object p2, p0, LR/X;->Q:LR/z;

    const/4 p2, 0x1

    invoke-direct {p0, p2, p1}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/X;->M:I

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

    new-instance p1, LR/W;

    iget-object v8, p0, LR/X;->P:Ljava/lang/Object;

    iget-object v7, p0, LR/X;->N:LR/x0;

    iget-object v6, p0, LR/X;->O:LR/f0;

    iget-object v5, p0, LR/X;->Q:LR/z;

    const/4 v4, 0x0

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, LR/W;-><init>(LB4/d;LR/z;LR/f0;LR/x0;Ljava/lang/Object;)V

    iput v2, p0, LR/X;->M:I

    invoke-static {p1, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, LR/X;->N:LR/x0;

    invoke-virtual {p1}, LR/x0;->i()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    move-object v1, p1

    check-cast v1, LB4/d;

    new-instance p1, LR/X;

    iget-object v5, p0, LR/X;->P:Ljava/lang/Object;

    iget-object v2, p0, LR/X;->Q:LR/z;

    iget-object v4, p0, LR/X;->N:LR/x0;

    iget-object v3, p0, LR/X;->O:LR/f0;

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, LR/X;-><init>(LB4/d;LR/z;LR/f0;LR/x0;Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, v0}, LR/X;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
