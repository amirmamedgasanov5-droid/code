.class public final LR/f0;
.super LG0/a;
.source "SourceFile"


# static fields
.field public static final Z:LR/n;

.field public static final a0:LR/n;


# instance fields
.field public final J:Lv0/g0;

.field public final K:Lv0/g0;

.field public L:Ljava/lang/Object;

.field public M:LR/x0;

.field public N:J

.field public final O:LA2/e;

.field public final P:Lv0/c0;

.field public Q:LU4/g;

.field public final R:Lc5/d;

.field public final S:LR/Q;

.field public T:J

.field public final U:LO/H;

.field public V:LR/V;

.field public final W:LR/U;

.field public X:F

.field public final Y:LR/U;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LR/n;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LR/n;-><init>(F)V

    sput-object v0, LR/f0;->Z:LR/n;

    new-instance v0, LR/n;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, LR/n;-><init>(F)V

    sput-object v0, LR/f0;->a0:LR/n;

    return-void
.end method

.method public constructor <init>(Lx2/k;)V
    .locals 2

    const/4 v0, 0x2

    invoke-direct {p0, v0}, LG0/a;-><init>(I)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LR/f0;->J:Lv0/g0;

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LR/f0;->K:Lv0/g0;

    iput-object p1, p0, LR/f0;->L:Ljava/lang/Object;

    new-instance p1, LA2/e;

    const/4 v0, 0x7

    invoke-direct {p1, v0, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, LR/f0;->O:LA2/e;

    new-instance p1, Lv0/c0;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lv0/c0;-><init>(F)V

    iput-object p1, p0, LR/f0;->P:Lv0/c0;

    invoke-static {}, Lc5/e;->a()Lc5/d;

    move-result-object p1

    iput-object p1, p0, LR/f0;->R:Lc5/d;

    new-instance p1, LR/Q;

    invoke-direct {p1}, LR/Q;-><init>()V

    iput-object p1, p0, LR/f0;->S:LR/Q;

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, LR/f0;->T:J

    new-instance p1, LO/H;

    invoke-direct {p1}, LO/H;-><init>()V

    iput-object p1, p0, LR/f0;->U:LO/H;

    new-instance p1, LR/U;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, LR/U;-><init>(LR/f0;I)V

    iput-object p1, p0, LR/f0;->W:LR/U;

    new-instance p1, LR/U;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, LR/U;-><init>(LR/f0;I)V

    iput-object p1, p0, LR/f0;->Y:LR/U;

    return-void
.end method

.method public static final t(LR/f0;)V
    .locals 10

    iget-object v0, p0, LR/f0;->M:LR/x0;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, p0, LR/f0;->V:LR/V;

    const/4 v2, 0x0

    if-nez v1, :cond_4

    iget-wide v3, p0, LR/f0;->N:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_3

    iget-object v1, p0, LR/f0;->P:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v3, v3, v4

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    iget-object v3, p0, LR/f0;->K:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, LR/f0;->J:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    new-instance v3, LR/V;

    invoke-direct {v3}, LR/V;-><init>()V

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v4

    iput v4, v3, LR/V;->d:F

    iget-wide v4, p0, LR/f0;->N:J

    iput-wide v4, v3, LR/V;->g:J

    long-to-double v4, v4

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v6

    float-to-double v6, v6

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v8, v6

    mul-double/2addr v8, v4

    invoke-static {v8, v9}, LM4/a;->g(D)J

    move-result-wide v4

    iput-wide v4, v3, LR/V;->h:J

    iget-object v4, v3, LR/V;->e:LR/n;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v1}, LR/n;->e(IF)V

    move-object v1, v3

    goto :goto_1

    :cond_3
    :goto_0
    move-object v1, v2

    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    iget-wide v3, p0, LR/f0;->N:J

    iput-wide v3, v1, LR/V;->g:J

    iget-object v3, p0, LR/f0;->U:LO/H;

    invoke-virtual {v3, v1}, LO/H;->a(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, LR/x0;->m(LR/V;)V

    :cond_5
    iput-object v2, p0, LR/f0;->V:LR/V;

    :goto_2
    return-void
.end method

.method public static final u(LR/f0;LD4/c;)Ljava/lang/Object;
    .locals 11

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LR/Y;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LR/Y;

    iget v1, v0, LR/Y;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LR/Y;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LR/Y;

    invoke-direct {v0, p0, p1}, LR/Y;-><init>(LR/f0;LD4/c;)V

    :goto_0
    iget-object p1, v0, LR/Y;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LR/Y;->N:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v4, p0, LR/f0;->U:LO/H;

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-wide/high16 v7, -0x8000000000000000L

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-virtual {v4}, LO/H;->g()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, LR/f0;->V:LR/V;

    if-nez p1, :cond_4

    :goto_2
    move-object v1, v3

    goto :goto_5

    :cond_4
    iget-object p1, v0, LD4/c;->J:LB4/i;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {p1}, LR/d;->j(LB4/i;)F

    move-result v2

    const/4 v9, 0x0

    cmpg-float v2, v2, v9

    if-nez v2, :cond_5

    invoke-virtual {p0}, LR/f0;->y()V

    iput-wide v7, p0, LR/f0;->T:J

    goto :goto_2

    :cond_5
    iget-wide v9, p0, LR/f0;->T:J

    cmp-long v2, v9, v7

    if-nez v2, :cond_6

    iput v6, v0, LR/Y;->N:I

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {p1}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object p1

    iget-object v2, p0, LR/f0;->W:LR/U;

    invoke-interface {p1, v2, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    goto :goto_5

    :cond_6
    :goto_3
    invoke-virtual {v4}, LO/H;->h()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, LR/f0;->V:LR/V;

    if-eqz p1, :cond_7

    goto :goto_4

    :cond_7
    iput-wide v7, p0, LR/f0;->T:J

    goto :goto_2

    :cond_8
    :goto_4
    iput v5, v0, LR/Y;->N:I

    invoke-virtual {p0, v0}, LR/f0;->x(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    :goto_5
    return-object v1
.end method

.method public static final v(LR/f0;LD4/c;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LR/d0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LR/d0;

    iget v1, v0, LR/d0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LR/d0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LR/d0;

    invoke-direct {v0, p0, p1}, LR/d0;-><init>(LR/f0;LD4/c;)V

    :goto_0
    iget-object p1, v0, LR/d0;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LR/d0;->O:I

    const/4 v3, 0x0

    iget-object v4, p0, LR/f0;->R:Lc5/d;

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    iget-object v0, v0, LR/d0;->L:Ljava/lang/Object;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object v2, v0, LR/d0;->L:Ljava/lang/Object;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v2

    goto :goto_1

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/f0;->J:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, LR/d0;->L:Ljava/lang/Object;

    iput v6, v0, LR/d0;->O:I

    invoke-virtual {v4, v3, v0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    iput-object p1, v0, LR/d0;->L:Ljava/lang/Object;

    iput v5, v0, LR/d0;->O:I

    new-instance v2, LU4/g;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v0

    invoke-direct {v2, v6, v0}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v2}, LU4/g;->p()V

    iput-object v2, p0, LR/f0;->Q:LU4/g;

    invoke-virtual {v4, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    invoke-virtual {v2}, LU4/g;->o()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_5

    goto :goto_3

    :cond_5
    move-object v7, v0

    move-object v0, p1

    move-object p1, v7

    :goto_2
    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object v1

    :cond_6
    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, LR/f0;->T:J

    new-instance p0, Ljava/util/concurrent/CancellationException;

    const-string p1, "targetState while waiting for composition"

    invoke-direct {p0, p1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final w(LR/f0;LD4/c;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, LR/e0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LR/e0;

    iget v1, v0, LR/e0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LR/e0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LR/e0;

    invoke-direct {v0, p0, p1}, LR/e0;-><init>(LR/f0;LD4/c;)V

    :goto_0
    iget-object p1, v0, LR/e0;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LR/e0;->O:I

    const/4 v3, 0x0

    iget-object v4, p0, LR/f0;->R:Lc5/d;

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    iget-object v0, v0, LR/e0;->L:Ljava/lang/Object;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object v2, v0, LR/e0;->L:Ljava/lang/Object;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v2

    goto :goto_1

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/f0;->J:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, LR/e0;->L:Ljava/lang/Object;

    iput v6, v0, LR/e0;->O:I

    invoke-virtual {v4, v3, v0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto :goto_4

    :cond_4
    :goto_1
    iget-object v2, p0, LR/f0;->L:Ljava/lang/Object;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v4, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    iput-object p1, v0, LR/e0;->L:Ljava/lang/Object;

    iput v5, v0, LR/e0;->O:I

    new-instance v2, LU4/g;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v0

    invoke-direct {v2, v6, v0}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v2}, LU4/g;->p()V

    iput-object v2, p0, LR/f0;->Q:LU4/g;

    invoke-virtual {v4, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    invoke-virtual {v2}, LU4/g;->o()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_6

    goto :goto_4

    :cond_6
    move-object v7, v0

    move-object v0, p1

    move-object p1, v7

    :goto_2
    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    :goto_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_4
    return-object v1

    :cond_7
    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, LR/f0;->T:J

    new-instance p0, Ljava/util/concurrent/CancellationException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "snapTo() was canceled because state was changed to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " instead of "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static z(LR/V;J)V
    .locals 8

    iget-wide v0, p0, LR/V;->a:J

    add-long v3, v0, p1

    iput-wide v3, p0, LR/V;->a:J

    iget-wide p1, p0, LR/V;->h:J

    cmp-long v0, v3, p1

    const/high16 v1, 0x3f800000    # 1.0f

    if-ltz v0, :cond_0

    iput v1, p0, LR/V;->d:F

    goto :goto_0

    :cond_0
    iget-object v2, p0, LR/V;->b:LR/J0;

    const/4 v0, 0x0

    if-eqz v2, :cond_2

    sget-object v6, LR/f0;->a0:LR/n;

    iget-object p1, p0, LR/V;->f:LR/n;

    if-nez p1, :cond_1

    sget-object p1, LR/f0;->Z:LR/n;

    :cond_1
    move-object v7, p1

    iget-object v5, p0, LR/V;->e:LR/n;

    invoke-interface/range {v2 .. v7}, LR/G0;->f(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    check-cast p1, LR/n;

    invoke-virtual {p1, v0}, LR/n;->a(I)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p1, p2, v1}, LO3/y3;->d(FFF)F

    move-result p1

    iput p1, p0, LR/V;->d:F

    goto :goto_0

    :cond_2
    iget-object v2, p0, LR/V;->e:LR/n;

    invoke-virtual {v2, v0}, LR/n;->a(I)F

    move-result v0

    long-to-float v2, v3

    long-to-float p1, p1

    div-float/2addr v2, p1

    const/4 p1, 0x1

    int-to-float p1, p1

    sub-float/2addr p1, v2

    mul-float/2addr p1, v0

    mul-float/2addr v2, v1

    add-float/2addr v2, p1

    iput v2, p0, LR/V;->d:F

    :goto_0
    return-void
.end method


# virtual methods
.method public final A(FLjava/lang/Object;LD4/j;)Ljava/lang/Object;
    .locals 9

    const/4 v0, 0x0

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expecting fraction between 0 and 1. Got "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LR/S;->a(Ljava/lang/String;)V

    :goto_0
    iget-object v5, p0, LR/f0;->M:LR/x0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    if-nez v5, :cond_1

    return-object v0

    :cond_1
    iget-object v1, p0, LR/f0;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    new-instance v8, LR/b0;

    const/4 v7, 0x0

    move-object v1, v8

    move-object v2, p2

    move-object v4, p0

    move v6, p1

    invoke-direct/range {v1 .. v7}, LR/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;LR/f0;LR/x0;FLB4/d;)V

    iget-object p1, p0, LR/f0;->S:LR/Q;

    invoke-static {p1, v8, p3}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_2

    return-object p1

    :cond_2
    return-object v0
.end method

.method public final B()V
    .locals 5

    iget-object v0, p0, LR/f0;->M:LR/x0;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, LR/f0;->P:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    float-to-double v1, v1

    iget-object v3, v0, LR/x0;->l:Lv0/E;

    invoke-virtual {v3}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    long-to-double v3, v3

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, LM4/a;->g(D)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, LR/x0;->l(J)V

    return-void
.end method

.method public final C(F)V
    .locals 1

    iget-object v0, p0, LR/f0;->P:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    return-void
.end method

.method public final o()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/f0;->K:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final q(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LR/f0;->K:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final r(LR/x0;)V
    .locals 2

    iget-object v0, p0, LR/f0;->M:LR/x0;

    if-eqz v0, :cond_1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "An instance of SeekableTransitionState has been used in different Transitions. Previous instance: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LR/f0;->M:LR/x0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", new instance: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LR/S;->b(Ljava/lang/String;)V

    :cond_2
    iput-object p1, p0, LR/f0;->M:LR/x0;

    return-void
.end method

.method public final s()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, LR/f0;->M:LR/x0;

    sget-object v0, LR/C0;->b:Ljava/lang/Object;

    invoke-interface {v0}, Lx4/d;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LF0/z;

    invoke-virtual {v0, p0}, LF0/z;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public final x(LD4/c;)Ljava/lang/Object;
    .locals 3

    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object v0

    invoke-static {v0}, LR/d;->j(LB4/i;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    sget-object v2, Lx4/n;->a:Lx4/n;

    if-gtz v1, :cond_0

    invoke-virtual {p0}, LR/f0;->y()V

    return-object v2

    :cond_0
    iput v0, p0, LR/f0;->X:F

    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v0

    iget-object v1, p0, LR/f0;->Y:LR/U;

    invoke-interface {v0, v1, p1}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, LC4/a;->I:LC4/a;

    if-ne p1, v0, :cond_1

    return-object p1

    :cond_1
    return-object v2
.end method

.method public final y()V
    .locals 1

    iget-object v0, p0, LR/f0;->M:LR/x0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LR/x0;->c()V

    :cond_0
    iget-object v0, p0, LR/f0;->U:LO/H;

    invoke-virtual {v0}, LO/H;->c()V

    iget-object v0, p0, LR/f0;->V:LR/V;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, LR/f0;->V:LR/V;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, LR/f0;->C(F)V

    invoke-virtual {p0}, LR/f0;->B()V

    :cond_1
    return-void
.end method
