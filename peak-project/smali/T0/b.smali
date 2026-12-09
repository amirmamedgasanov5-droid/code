.class public abstract LT0/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:LO0/h;

.field public b:LO0/n;

.field public c:F

.field public d:LD1/m;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, LT0/b;->c:F

    sget-object v0, LD1/m;->I:LD1/m;

    iput-object v0, p0, LT0/b;->d:LD1/m;

    return-void
.end method


# virtual methods
.method public abstract a(F)V
.end method

.method public abstract b(LO0/n;)V
.end method

.method public final c(Lg1/K;JFLO0/n;)V
    .locals 6

    iget v0, p0, LT0/b;->c:F

    cmpg-float v0, v0, p4

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p4}, LT0/b;->a(F)V

    iput p4, p0, LT0/b;->c:F

    :goto_0
    iget-object v0, p0, LT0/b;->b:LO0/n;

    invoke-static {v0, p5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p5}, LT0/b;->b(LO0/n;)V

    iput-object p5, p0, LT0/b;->b:LO0/n;

    :cond_1
    invoke-virtual {p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object p5

    iget-object v0, p0, LT0/b;->d:LD1/m;

    if-eq v0, p5, :cond_2

    iput-object p5, p0, LT0/b;->d:LD1/m;

    :cond_2
    iget-object p5, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {p5}, LQ0/d;->a()J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    shr-long v1, p2, v2

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v0, v2

    invoke-interface {p5}, LQ0/d;->a()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    and-long/2addr p2, v4

    long-to-int p2, p2

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    sub-float/2addr v2, p3

    iget-object p3, p5, LQ0/b;->J:LB/d;

    iget-object p3, p3, LB/d;->J:Ljava/lang/Object;

    check-cast p3, LC/f;

    const/4 v3, 0x0

    invoke-virtual {p3, v3, v3, v0, v2}, LC/f;->p(FFFF)V

    cmpl-float p3, p4, v3

    const/high16 p4, -0x80000000

    if-lez p3, :cond_3

    :try_start_0
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    cmpl-float p3, p3, v3

    if-lez p3, :cond_3

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    cmpl-float p2, p2, v3

    if-lez p2, :cond_3

    invoke-virtual {p0, p1}, LT0/b;->e(Lg1/K;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    iget-object p2, p5, LQ0/b;->J:LB/d;

    iget-object p2, p2, LB/d;->J:Ljava/lang/Object;

    check-cast p2, LC/f;

    neg-float p3, v0

    neg-float p5, v2

    invoke-virtual {p2, p4, p4, p3, p5}, LC/f;->p(FFFF)V

    throw p1

    :cond_3
    :goto_1
    iget-object p1, p5, LQ0/b;->J:LB/d;

    iget-object p1, p1, LB/d;->J:Ljava/lang/Object;

    check-cast p1, LC/f;

    neg-float p2, v0

    neg-float p3, v2

    invoke-virtual {p1, p4, p4, p2, p3}, LC/f;->p(FFFF)V

    return-void
.end method

.method public abstract d()J
.end method

.method public abstract e(Lg1/K;)V
.end method
