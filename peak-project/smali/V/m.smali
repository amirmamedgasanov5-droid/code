.class public final LV/m;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lkotlin/jvm/internal/r;

.field public N:LR/m;

.field public O:I

.field public final synthetic P:F

.field public final synthetic Q:LV/n;

.field public final synthetic R:LV/S0;


# direct methods
.method public constructor <init>(FLV/n;LV/S0;LB4/d;)V
    .locals 0

    iput p1, p0, LV/m;->P:F

    iput-object p2, p0, LV/m;->Q:LV/n;

    iput-object p3, p0, LV/m;->R:LV/S0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LV/m;

    iget-object v0, p0, LV/m;->R:LV/S0;

    iget v1, p0, LV/m;->P:F

    iget-object v2, p0, LV/m;->Q:LV/n;

    invoke-direct {p2, v1, v2, v0, p1}, LV/m;-><init>(FLV/n;LV/S0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/m;->O:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, LV/m;->N:LR/m;

    iget-object v1, p0, LV/m;->M:Lkotlin/jvm/internal/r;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget p1, p0, LV/m;->P:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v3

    if-lez v1, :cond_4

    new-instance v1, Lkotlin/jvm/internal/r;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput p1, v1, Lkotlin/jvm/internal/r;->I:F

    new-instance v4, Lkotlin/jvm/internal/r;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    const/16 v3, 0x1c

    invoke-static {v3, p1}, LR/d;->b(IF)LR/m;

    move-result-object p1

    :try_start_1
    iget-object v7, p0, LV/m;->Q:LV/n;

    iget-object v9, v7, LV/n;->a:LR/w;

    iget-object v5, p0, LV/m;->R:LV/S0;

    new-instance v10, LI2/k;

    const/4 v8, 0x3

    move-object v3, v10

    move-object v6, v1

    invoke-direct/range {v3 .. v8}, LI2/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v1, p0, LV/m;->M:Lkotlin/jvm/internal/r;

    iput-object p1, p0, LV/m;->N:LR/m;

    iput v2, p0, LV/m;->O:I

    iget-object v2, p1, LR/m;->J:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p1, LR/m;->K:LR/r;

    new-instance v6, LR/v;

    sget-object v4, LR/d;->j:LR/E0;

    invoke-direct {v6, v9, v4, v2, v3}, LR/v;-><init>(LR/w;LR/E0;Ljava/lang/Object;LR/r;)V

    const-wide/high16 v7, -0x8000000000000000L

    move-object v5, p1

    move-object v9, v10

    move-object v10, p0

    invoke-static/range {v5 .. v10}, LR/d;->c(LR/m;LR/h;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v2, Lx4/n;->a:Lx4/n;
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    if-ne v2, v0, :cond_3

    return-object v0

    :catch_0
    move-object v0, p1

    :catch_1
    iget-object p1, v0, LR/m;->I:LR/E0;

    iget-object p1, p1, LR/E0;->b:LK4/c;

    iget-object v0, v0, LR/m;->K:LR/r;

    invoke-interface {p1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iput p1, v1, Lkotlin/jvm/internal/r;->I:F

    :cond_3
    :goto_1
    iget p1, v1, Lkotlin/jvm/internal/r;->I:F

    :cond_4
    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, p1}, Ljava/lang/Float;-><init>(F)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/m;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/m;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/m;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
