.class public final LM2/l0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:[F

.field public final synthetic P:LP4/e;

.field public final synthetic Q:[Z


# direct methods
.method public constructor <init>(LR/c;[FLP4/e;[ZLB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/l0;->N:LR/c;

    iput-object p2, p0, LM2/l0;->O:[F

    iput-object p3, p0, LM2/l0;->P:LP4/e;

    iput-object p4, p0, LM2/l0;->Q:[Z

    const/4 p1, 0x3

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, LU4/w;

    check-cast p2, LN0/b;

    iget-wide p1, p2, LN0/b;->a:J

    move-object v5, p3

    check-cast v5, LB4/d;

    new-instance p1, LM2/l0;

    iget-object v3, p0, LM2/l0;->P:LP4/e;

    iget-object v4, p0, LM2/l0;->Q:[Z

    iget-object v1, p0, LM2/l0;->N:LR/c;

    iget-object v2, p0, LM2/l0;->O:[F

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, LM2/l0;-><init>(LR/c;[FLP4/e;[ZLB4/d;)V

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/l0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LM2/l0;->M:I

    const/4 v2, 0x1

    iget-object v3, p0, LM2/l0;->N:LR/c;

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

    iput v2, p0, LM2/l0;->M:I

    invoke-virtual {v3, p0}, LR/c;->h(LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    invoke-virtual {v3}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    sget v0, LM2/o0;->a:F

    iget-object v0, p0, LM2/l0;->P:LP4/e;

    iget v1, v0, LP4/c;->I:I

    int-to-float v1, v1

    iget v4, v0, LP4/c;->J:I

    int-to-float v5, v4

    cmpg-float v6, p1, v1

    const v7, 0x400ba2e9

    const v8, 0x3f99999a    # 1.2f

    const v9, 0x3f9978d5    # 1.199f

    if-gez v6, :cond_3

    sub-float p1, v1, p1

    invoke-static {p1, v9}, LO3/y3;->b(FF)F

    move-result v5

    sub-float/2addr v8, v5

    div-float/2addr p1, v8

    mul-float/2addr p1, v7

    sub-float p1, v1, p1

    goto :goto_1

    :cond_3
    cmpl-float v1, p1, v5

    if-lez v1, :cond_4

    sub-float/2addr p1, v5

    invoke-static {p1, v9}, LO3/y3;->b(FF)F

    move-result v1

    sub-float/2addr v8, v1

    div-float/2addr p1, v8

    mul-float/2addr p1, v7

    add-float/2addr p1, v5

    :cond_4
    :goto_1
    iget-object v1, p0, LM2/l0;->O:[F

    const/4 v5, 0x0

    aput p1, v1, v5

    invoke-virtual {v3}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget v0, v0, LP4/c;->I:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-ltz p1, :cond_6

    invoke-virtual {v3}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    int-to-float v0, v4

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5

    goto :goto_2

    :cond_5
    move v2, v5

    :cond_6
    :goto_2
    iget-object p1, p0, LM2/l0;->Q:[Z

    aput-boolean v2, p1, v5

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
