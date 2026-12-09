.class public final LV/Y;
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

    iput-object p1, p0, LV/Y;->O:LV/Z;

    iput-wide p2, p0, LV/Y;->P:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LV/Y;

    iget-object v1, p0, LV/Y;->O:LV/Z;

    iget-wide v2, p0, LV/Y;->P:J

    invoke-direct {v0, v1, v2, v3, p1}, LV/Y;-><init>(LV/Z;JLB4/d;)V

    iput-object p2, v0, LV/Y;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/Y;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/Y;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iget-object v1, p0, LV/Y;->O:LV/Z;

    iget-object v3, v1, LV/Z;->l0:LK4/f;

    iget-boolean v4, v1, LV/Z;->m0:Z

    iget-wide v5, p0, LV/Y;->P:J

    if-eqz v4, :cond_2

    const/high16 v4, -0x40800000    # -1.0f

    :goto_0
    invoke-static {v5, v6, v4}, LD1/q;->f(JF)J

    move-result-wide v4

    goto :goto_1

    :cond_2
    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_0

    :goto_1
    iget-object v1, v1, LV/Z;->i0:LV/v0;

    sget-object v6, LV/V;->a:LV/U;

    sget-object v6, LV/v0;->I:LV/v0;

    if-ne v1, v6, :cond_3

    invoke-static {v4, v5}, LD1/q;->c(J)F

    move-result v1

    goto :goto_2

    :cond_3
    invoke-static {v4, v5}, LD1/q;->b(J)F

    move-result v1

    :goto_2
    new-instance v4, Ljava/lang/Float;

    invoke-direct {v4, v1}, Ljava/lang/Float;-><init>(F)V

    iput v2, p0, LV/Y;->M:I

    invoke-interface {v3, p1, v4, p0}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/Y;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/Y;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/Y;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
