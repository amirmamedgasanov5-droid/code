.class public final Ls4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr4/a;


# instance fields
.field public final a:LR0/c;

.field public final b:LK4/c;

.field public final c:Lv0/g0;

.field public d:Lr4/g;


# direct methods
.method public constructor <init>(LR0/c;LK4/c;)V
    .locals 1

    const-string v0, "graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDraw"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls4/b;->a:LR0/c;

    iput-object p2, p0, Ls4/b;->b:LK4/c;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, Ls4/b;->c:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(LQ0/d;LD1/c;Le1/v;LK4/c;)V
    .locals 7

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "density"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ls4/b;->c:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v1

    invoke-virtual {v1}, LB/d;->s()J

    move-result-wide v2

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v4

    invoke-interface {v4}, LO0/s;->g()V

    :try_start_0
    iget-object v4, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v4, LC/f;

    if-eqz p4, :cond_2

    invoke-virtual {p0}, Ls4/b;->c()Lr4/g;

    move-result-object v5

    invoke-virtual {v5, v4, p2, p4}, Lr4/g;->c(LC/f;LD1/c;LK4/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_2
    :goto_0
    const/4 p2, 0x1

    const-wide/16 v5, 0x0

    :try_start_1
    invoke-interface {v0, p3, v5, v6, p2}, Le1/v;->B(Le1/v;JZ)J

    move-result-wide p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    :try_start_2
    invoke-interface {p3, v5, v6}, Le1/v;->O(J)J

    move-result-wide p2

    invoke-interface {v0, v5, v6}, Le1/v;->O(J)J

    move-result-wide v5

    invoke-static {p2, p3, v5, v6}, LN0/b;->g(JJ)J

    move-result-wide p2

    :goto_1
    const/16 p4, 0x20

    shr-long v5, p2, p4

    long-to-int p4, v5

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    neg-float p4, p4

    const-wide v5, 0xffffffffL

    and-long/2addr p2, v5

    long-to-int p2, p2

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    neg-float p2, p2

    invoke-virtual {v4, p4, p2}, LC/f;->x(FF)V

    iget-object p2, p0, Ls4/b;->a:LR0/c;

    invoke-static {p1, p2}, LO3/D3;->a(LQ0/d;LR0/c;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {v1, v2, v3}, LA/f;->v(LB/d;J)V

    return-void

    :goto_2
    invoke-static {v1, v2, v3}, LA/f;->v(LB/d;J)V

    throw p1
.end method

.method public final b()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final c()Lr4/g;
    .locals 4

    iget-object v0, p0, Ls4/b;->d:Lr4/g;

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    if-eqz v0, :cond_0

    iput-wide v2, v0, Lr4/g;->I:J

    iput v1, v0, Lr4/g;->J:F

    iput v1, v0, Lr4/g;->K:F

    iput v1, v0, Lr4/g;->L:F

    iput v1, v0, Lr4/g;->M:F

    const/4 v1, 0x0

    sget v2, LO0/C;->b:I

    iput v1, v0, Lr4/g;->N:F

    sget-wide v1, LO0/T;->b:J

    const/4 v1, 0x0

    iput-object v1, v0, Lr4/g;->O:[F

    goto :goto_0

    :cond_0
    new-instance v0, Lr4/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-wide v2, v0, Lr4/g;->I:J

    iput v1, v0, Lr4/g;->J:F

    iput v1, v0, Lr4/g;->K:F

    iput v1, v0, Lr4/g;->L:F

    iput v1, v0, Lr4/g;->M:F

    sget v1, LO0/C;->b:I

    sget-wide v1, LO0/T;->b:J

    iput-object v0, p0, Ls4/b;->d:Lr4/g;

    :goto_0
    return-object v0
.end method
