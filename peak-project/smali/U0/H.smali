.class public final LU0/H;
.super LT0/b;
.source "SourceFile"


# instance fields
.field public final e:Lv0/g0;

.field public final f:Lv0/g0;

.field public final g:LU0/D;

.field public final h:Lv0/d0;

.field public i:F

.field public j:LO0/n;

.field public k:I


# direct methods
.method public constructor <init>(LU0/c;)V
    .locals 3

    invoke-direct {p0}, LT0/b;-><init>()V

    new-instance v0, LN0/e;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, LN0/e;-><init>(J)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LU0/H;->e:Lv0/g0;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, LU0/H;->f:Lv0/g0;

    new-instance v0, LU0/D;

    invoke-direct {v0, p1}, LU0/D;-><init>(LU0/c;)V

    new-instance p1, LH1/G;

    const/4 v1, 0x3

    invoke-direct {p1, v1, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iput-object p1, v0, LU0/D;->f:Lkotlin/jvm/internal/l;

    iput-object v0, p0, LU0/H;->g:LU0/D;

    new-instance p1, Lv0/d0;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lv0/d0;-><init>(I)V

    iput-object p1, p0, LU0/H;->h:Lv0/d0;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, LU0/H;->i:F

    const/4 p1, -0x1

    iput p1, p0, LU0/H;->k:I

    return-void
.end method


# virtual methods
.method public final a(F)V
    .locals 0

    iput p1, p0, LU0/H;->i:F

    return-void
.end method

.method public final b(LO0/n;)V
    .locals 0

    iput-object p1, p0, LU0/H;->j:LO0/n;

    return-void
.end method

.method public final d()J
    .locals 2

    iget-object v0, p0, LU0/H;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/e;

    iget-wide v0, v0, LN0/e;->a:J

    return-wide v0
.end method

.method public final e(Lg1/K;)V
    .locals 10

    iget-object v0, p0, LU0/H;->j:LO0/n;

    iget-object v1, p0, LU0/H;->g:LU0/D;

    if-nez v0, :cond_0

    iget-object v0, v1, LU0/D;->g:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/n;

    :cond_0
    iget-object v2, p0, LU0/H;->f:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v2

    sget-object v3, LD1/m;->J:LD1/m;

    if-ne v2, v3, :cond_1

    iget-object v2, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {v2}, LQ0/d;->S()J

    move-result-wide v3

    iget-object v2, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v2}, LB/d;->s()J

    move-result-wide v5

    invoke-virtual {v2}, LB/d;->j()LO0/s;

    move-result-object v7

    invoke-interface {v7}, LO0/s;->g()V

    :try_start_0
    iget-object v7, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v7, LC/f;

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8, v9, v3, v4}, LC/f;->u(FFJ)V

    iget v3, p0, LU0/H;->i:F

    invoke-virtual {v1, p1, v3, v0}, LU0/D;->e(LQ0/d;FLO0/n;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v5, v6}, LA/f;->v(LB/d;J)V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {v2, v5, v6}, LA/f;->v(LB/d;J)V

    throw p1

    :cond_1
    iget v2, p0, LU0/H;->i:F

    invoke-virtual {v1, p1, v2, v0}, LU0/D;->e(LQ0/d;FLO0/n;)V

    :goto_0
    iget-object p1, p0, LU0/H;->h:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result p1

    iput p1, p0, LU0/H;->k:I

    return-void
.end method
