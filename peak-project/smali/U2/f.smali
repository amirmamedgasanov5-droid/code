.class public final LU2/f;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lkotlin/jvm/internal/s;

.field public final synthetic O:Lkotlin/jvm/internal/t;

.field public final synthetic P:Landroid/content/Context;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/s;Lkotlin/jvm/internal/t;Landroid/content/Context;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LU2/f;->N:Lkotlin/jvm/internal/s;

    iput-object p2, p0, LU2/f;->O:Lkotlin/jvm/internal/t;

    iput-object p3, p0, LU2/f;->P:Landroid/content/Context;

    iput-object p4, p0, LU2/f;->Q:Lv0/Y;

    invoke-direct {p0, p5}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LU2/f;

    iget-object v3, p0, LU2/f;->P:Landroid/content/Context;

    iget-object v4, p0, LU2/f;->Q:Lv0/Y;

    iget-object v1, p0, LU2/f;->N:Lkotlin/jvm/internal/s;

    iget-object v2, p0, LU2/f;->O:Lkotlin/jvm/internal/t;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LU2/f;-><init>(Lkotlin/jvm/internal/s;Lkotlin/jvm/internal/t;Landroid/content/Context;Lv0/Y;LB4/d;)V

    iput-object p2, v6, LU2/f;->M:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, LU2/f;->M:Ljava/lang/Object;

    check-cast v0, La1/F;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LU2/f;->L:I

    sget-object v3, La1/k;->I:La1/k;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v6, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v1, p0, LU2/f;->K:La1/r;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v0, p0, LU2/f;->M:Ljava/lang/Object;

    iput v6, p0, LU2/f;->L:I

    invoke-static {v0, v5, v3, p0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    iput-object v0, p0, LU2/f;->M:Ljava/lang/Object;

    iput-object p1, p0, LU2/f;->K:La1/r;

    iput v4, p0, LU2/f;->L:I

    invoke-static {v0, v3, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    return-object v1

    :cond_4
    move-object v1, p1

    move-object p1, v2

    :goto_1
    check-cast p1, La1/r;

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-object v3, p0, LU2/f;->N:Lkotlin/jvm/internal/s;

    if-nez p1, :cond_5

    iput v5, v3, Lkotlin/jvm/internal/s;->I:I

    return-object v2

    :cond_5
    iget-wide v7, v1, La1/r;->c:J

    iget-wide v9, p1, La1/r;->c:J

    invoke-static {v9, v10, v7, v8}, LN0/b;->g(JJ)J

    move-result-wide v7

    invoke-static {v7, v8}, LN0/b;->d(J)F

    move-result v4

    invoke-virtual {v0}, La1/F;->M()Lh1/O0;

    move-result-object v0

    invoke-interface {v0}, Lh1/O0;->a()F

    move-result v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_6

    move v0, v6

    goto :goto_2

    :cond_6
    move v0, v5

    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    if-nez v0, :cond_a

    iget-wide v9, p1, La1/r;->b:J

    iget-wide v0, v1, La1/r;->b:J

    sub-long/2addr v9, v0

    const-wide/16 v0, 0x15e

    cmp-long p1, v9, v0

    if-lez p1, :cond_7

    goto :goto_3

    :cond_7
    iget-object p1, p0, LU2/f;->O:Lkotlin/jvm/internal/t;

    iget-wide v0, p1, Lkotlin/jvm/internal/t;->I:J

    sub-long v0, v7, v0

    const-wide/16 v9, 0x258

    cmp-long v0, v0, v9

    if-gez v0, :cond_8

    iget v0, v3, Lkotlin/jvm/internal/s;->I:I

    add-int/2addr v6, v0

    :cond_8
    iput v6, v3, Lkotlin/jvm/internal/s;->I:I

    iput-wide v7, p1, Lkotlin/jvm/internal/t;->I:J

    const/4 p1, 0x3

    if-lt v6, p1, :cond_9

    iput v5, v3, Lkotlin/jvm/internal/s;->I:I

    sget-object p1, LI2/a;->a:Lv0/g0;

    iget-object p1, p0, LU2/f;->P:Landroid/content/Context;

    invoke-static {p1}, LI2/a;->a(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_9

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, p0, LU2/f;->Q:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_9
    return-object v2

    :cond_a
    :goto_3
    iput v5, v3, Lkotlin/jvm/internal/s;->I:I

    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LU2/f;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LU2/f;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LU2/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
