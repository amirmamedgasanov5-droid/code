.class public final synthetic LP2/P;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(FLO0/g;LO0/n;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, LP2/P;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LP2/P;->J:F

    iput-object p2, p0, LP2/P;->K:Ljava/lang/Object;

    iput-object p3, p0, LP2/P;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LU4/w;LR/c;F)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LP2/P;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/P;->K:Ljava/lang/Object;

    iput-object p2, p0, LP2/P;->L:Ljava/lang/Object;

    iput p3, p0, LP2/P;->J:F

    return-void
.end method

.method public synthetic constructor <init>(LV/z1;FLK4/c;)V
    .locals 1

    .line 3
    const/4 v0, 0x1

    iput v0, p0, LP2/P;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/P;->K:Ljava/lang/Object;

    iput p2, p0, LP2/P;->J:F

    iput-object p3, p0, LP2/P;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    iget v0, p0, LP2/P;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LP2/P;->J:F

    iget-object v1, p0, LP2/P;->K:Ljava/lang/Object;

    check-cast v1, LO0/g;

    iget-object v2, p0, LP2/P;->L:Ljava/lang/Object;

    check-cast v2, LO0/n;

    check-cast p1, Lg1/K;

    invoke-virtual {p1}, Lg1/K;->c()V

    iget-object v3, p1, Lg1/K;->I:LQ0/b;

    iget-object v3, v3, LQ0/b;->J:LB/d;

    invoke-virtual {v3}, LB/d;->s()J

    move-result-wide v4

    invoke-virtual {v3}, LB/d;->j()LO0/s;

    move-result-object v6

    invoke-interface {v6}, LO0/s;->g()V

    :try_start_0
    iget-object v6, v3, LB/d;->J:Ljava/lang/Object;

    check-cast v6, LC/f;

    const/4 v7, 0x0

    invoke-virtual {v6, v0, v7}, LC/f;->x(FF)V

    iget-object v0, v6, LC/f;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    const-wide/16 v6, 0x0

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    invoke-interface {v0, v7, v8}, LO0/s;->q(FF)V

    invoke-interface {v0}, LO0/s;->r()V

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    neg-float v7, v7

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    neg-float v6, v6

    invoke-interface {v0, v7, v6}, LO0/s;->q(FF)V

    invoke-static {p1, v1, v2}, LQ0/d;->t0(Lg1/K;LO0/g;LO0/n;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v3, v4, v5}, LA/f;->v(LB/d;J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :catchall_0
    move-exception p1

    invoke-static {v3, v4, v5}, LA/f;->v(LB/d;J)V

    throw p1

    :pswitch_0
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LP2/P;->K:Ljava/lang/Object;

    check-cast p1, LV/z1;

    iget-wide v2, p1, LV/z1;->b:J

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    iput-wide v0, p1, LV/z1;->b:J

    :cond_0
    new-instance v2, LR/n;

    iget v3, p1, LV/z1;->e:F

    invoke-direct {v2, v3}, LR/n;-><init>(F)V

    iget v4, p0, LP2/P;->J:F

    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    sget-object v9, LV/z1;->f:LR/n;

    if-nez v5, :cond_1

    new-instance v4, LR/n;

    invoke-direct {v4, v3}, LR/n;-><init>(F)V

    iget-object v3, p1, LV/z1;->c:LR/n;

    iget-object v5, p1, LV/z1;->a:LR/G0;

    invoke-interface {v5, v4, v9, v3}, LR/G0;->c(LR/r;LR/r;LR/r;)J

    move-result-wide v3

    :goto_0
    move-wide v10, v3

    goto :goto_1

    :cond_1
    iget-wide v5, p1, LV/z1;->b:J

    sub-long v5, v0, v5

    long-to-float v3, v5

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, LM4/a;->g(D)J

    move-result-wide v3

    goto :goto_0

    :goto_1
    iget-object v8, p1, LV/z1;->c:LR/n;

    iget-object v3, p1, LV/z1;->a:LR/G0;

    move-wide v4, v10

    move-object v6, v2

    move-object v7, v9

    invoke-interface/range {v3 .. v8}, LR/G0;->f(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object v3

    check-cast v3, LR/n;

    iget v12, v3, LR/n;->a:F

    iget-object v8, p1, LV/z1;->c:LR/n;

    iget-object v3, p1, LV/z1;->a:LR/G0;

    move-wide v4, v10

    move-object v6, v2

    move-object v7, v9

    invoke-interface/range {v3 .. v8}, LR/G0;->o(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object v2

    check-cast v2, LR/n;

    iput-object v2, p1, LV/z1;->c:LR/n;

    iput-wide v0, p1, LV/z1;->b:J

    iget v0, p1, LV/z1;->e:F

    sub-float/2addr v0, v12

    iput v12, p1, LV/z1;->e:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iget-object v0, p0, LP2/P;->L:Ljava/lang/Object;

    check-cast v0, LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    new-instance v0, LP2/c0;

    iget-object v1, p0, LP2/P;->L:Ljava/lang/Object;

    check-cast v1, LR/c;

    iget v2, p0, LP2/P;->J:F

    const/4 v3, 0x0

    invoke-direct {v0, v1, p1, v2, v3}, LP2/c0;-><init>(LR/c;FFLB4/d;)V

    const/4 p1, 0x3

    iget-object v1, p0, LP2/P;->K:Ljava/lang/Object;

    check-cast v1, LU4/w;

    invoke-static {v1, v3, v3, v0, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
