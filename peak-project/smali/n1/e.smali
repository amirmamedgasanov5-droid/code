.class public final Ln1/e;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Z

.field public N:I

.field public synthetic O:F

.field public final synthetic P:Ln1/f;


# direct methods
.method public constructor <init>(Ln1/f;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ln1/e;->P:Ln1/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Ln1/e;

    iget-object v1, p0, Ln1/e;->P:Ln1/f;

    invoke-direct {v0, v1, p1}, Ln1/e;-><init>(Ln1/f;LB4/d;)V

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iput p1, v0, Ln1/e;->O:F

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ln1/e;->N:I

    const/4 v2, 0x1

    const-wide v3, 0xffffffffL

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-boolean v0, p0, Ln1/e;->M:Z

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget p1, p0, Ln1/e;->O:F

    iget-object v1, p0, Ln1/e;->P:Ln1/f;

    iget-object v5, v1, Ln1/f;->a:Lo1/o;

    iget-object v5, v5, Lo1/o;->d:Lo1/j;

    sget-object v6, Lo1/i;->e:Lo1/w;

    iget-object v5, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v5, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    const/4 v5, 0x0

    :cond_2
    check-cast v5, LK4/e;

    if-eqz v5, :cond_6

    iget-object v1, v1, Ln1/f;->a:Lo1/o;

    iget-object v1, v1, Lo1/o;->d:Lo1/j;

    sget-object v6, Lo1/t;->t:Lo1/w;

    invoke-virtual {v1, v6}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/h;

    iget-boolean v1, v1, Lo1/h;->c:Z

    if-eqz v1, :cond_3

    neg-float p1, p1

    :cond_3
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v8, p1

    const/16 p1, 0x20

    shl-long/2addr v6, p1

    and-long/2addr v8, v3

    or-long/2addr v6, v8

    new-instance p1, LN0/b;

    invoke-direct {p1, v6, v7}, LN0/b;-><init>(J)V

    iput-boolean v1, p0, Ln1/e;->M:Z

    iput v2, p0, Ln1/e;->N:I

    invoke-interface {v5, p1, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    move v0, v1

    :goto_0
    check-cast p1, LN0/b;

    iget-wide v1, p1, LN0/b;->a:J

    if-eqz v0, :cond_5

    and-long v0, v1, v3

    long-to-int p1, v0

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    neg-float p1, p1

    goto :goto_1

    :cond_5
    and-long v0, v1, v3

    long-to-int p1, v0

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    :goto_1
    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, p1}, Ljava/lang/Float;-><init>(F)V

    return-object v0

    :cond_6
    const-string p1, "Required value was null."

    invoke-static {p1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p1

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    check-cast p2, LB4/d;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Ln1/e;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ln1/e;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ln1/e;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
