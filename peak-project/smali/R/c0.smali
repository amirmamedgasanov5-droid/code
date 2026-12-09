.class public final LR/c0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public M:I

.field public final synthetic N:LR/f0;

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:LR/x0;


# direct methods
.method public constructor <init>(LR/f0;Ljava/lang/Object;LR/x0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/c0;->N:LR/f0;

    iput-object p2, p0, LR/c0;->O:Ljava/lang/Object;

    iput-object p3, p0, LR/c0;->P:LR/x0;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/c0;->M:I

    const/4 v2, 0x1

    iget-object v3, p0, LR/c0;->P:LR/x0;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/c0;->N:LR/f0;

    invoke-virtual {p1}, LR/f0;->y()V

    const-wide/high16 v4, -0x8000000000000000L

    iput-wide v4, p1, LR/f0;->T:J

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, LR/f0;->C(F)V

    iget-object v4, p1, LR/f0;->K:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    iget-object v5, p0, LR/c0;->O:Ljava/lang/Object;

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    iget-object v6, p1, LR/f0;->J:Lv0/g0;

    const/high16 v7, -0x3fc00000    # -3.0f

    if-eqz v4, :cond_2

    const/high16 v4, -0x3f800000    # -4.0f

    goto :goto_0

    :cond_2
    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/high16 v4, -0x3f600000    # -5.0f

    goto :goto_0

    :cond_3
    move v4, v7

    :goto_0
    invoke-virtual {v3, v5}, LR/x0;->p(Ljava/lang/Object;)V

    const-wide/16 v8, 0x0

    invoke-virtual {v3, v8, v9}, LR/x0;->n(J)V

    invoke-virtual {v6, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, LR/f0;->C(F)V

    invoke-virtual {p1, v5}, LR/f0;->q(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, LR/x0;->j(F)V

    cmpg-float v1, v4, v7

    if-nez v1, :cond_4

    iput v2, p0, LR/c0;->M:I

    invoke-static {p1, p0}, LR/f0;->w(LR/f0;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    invoke-virtual {v3}, LR/x0;->i()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, LB4/d;

    new-instance v0, LR/c0;

    iget-object v1, p0, LR/c0;->N:LR/f0;

    iget-object v2, p0, LR/c0;->O:Ljava/lang/Object;

    iget-object v3, p0, LR/c0;->P:LR/x0;

    invoke-direct {v0, v1, v2, v3, p1}, LR/c0;-><init>(LR/f0;Ljava/lang/Object;LR/x0;LB4/d;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, p1}, LR/c0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
