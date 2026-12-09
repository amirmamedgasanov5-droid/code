.class public abstract Lg1/S;
.super Lg1/Q;
.source "SourceFile"

# interfaces
.implements Le1/K;


# instance fields
.field public final W:Lg1/j0;

.field public X:J

.field public Y:Ljava/util/LinkedHashMap;

.field public final Z:Le1/J;

.field public a0:Le1/M;

.field public final b0:LO/D;


# direct methods
.method public constructor <init>(Lg1/j0;)V
    .locals 2

    invoke-direct {p0}, Lg1/Q;-><init>()V

    iput-object p1, p0, Lg1/S;->W:Lg1/j0;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lg1/S;->X:J

    new-instance p1, Le1/J;

    invoke-direct {p1, p0}, Le1/J;-><init>(Lg1/S;)V

    iput-object p1, p0, Lg1/S;->Z:Le1/J;

    sget-object p1, LO/P;->a:LO/D;

    new-instance p1, LO/D;

    invoke-direct {p1}, LO/D;-><init>()V

    iput-object p1, p0, Lg1/S;->b0:LO/D;

    return-void
.end method

.method public static final i1(Lg1/S;Le1/M;)V
    .locals 6

    if-eqz p1, :cond_0

    invoke-interface {p1}, Le1/M;->a()I

    move-result v0

    invoke-interface {p1}, Le1/M;->b()I

    move-result v1

    int-to-long v2, v0

    const/16 v0, 0x20

    shl-long/2addr v2, v0

    int-to-long v0, v1

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Le1/X;->M0(J)V

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Le1/X;->M0(J)V

    :goto_0
    iget-object v0, p0, Lg1/S;->a0:Le1/M;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    if-eqz p1, :cond_4

    iget-object v0, p0, Lg1/S;->Y:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-interface {p1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    :cond_2
    invoke-interface {p1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lg1/S;->Y:Ljava/util/LinkedHashMap;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, v0, Lg1/W;->a0:Lg1/J;

    invoke-virtual {v0}, Lg1/J;->f()V

    iget-object v0, p0, Lg1/S;->Y:Ljava/util/LinkedHashMap;

    if-nez v0, :cond_3

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lg1/S;->Y:Ljava/util/LinkedHashMap;

    :cond_3
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-interface {p1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_4
    iput-object p1, p0, Lg1/S;->a0:Le1/M;

    return-void
.end method


# virtual methods
.method public final H0(JFLK4/c;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lg1/S;->k1(J)V

    iget-boolean p1, p0, Lg1/Q;->R:Z

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lg1/S;->j1()V

    return-void
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->L()F

    move-result v0

    return v0
.end method

.method public final U()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->U()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final W0()Lg1/Q;
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final Y0()Le1/v;
    .locals 1

    iget-object v0, p0, Lg1/S;->Z:Le1/J;

    return-object v0
.end method

.method public final Z0()Z
    .locals 1

    iget-object v0, p0, Lg1/S;->a0:Le1/M;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final a1()Lg1/I;
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    return-object v0
.end method

.method public final b1()Le1/M;
    .locals 1

    iget-object v0, p0, Lg1/S;->a0:Le1/M;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "LookaheadDelegate has not been measured yet when measureResult is requested."

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0
.end method

.method public final c0()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final c1()Lg1/Q;
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final d1()J
    .locals 2

    iget-wide v0, p0, Lg1/S;->X:J

    return-wide v0
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->g0:LD1/m;

    return-object v0
.end method

.method public final h1()V
    .locals 4

    iget-wide v0, p0, Lg1/S;->X:J

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lg1/S;->H0(JFLK4/c;)V

    return-void
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->j()F

    move-result v0

    return v0
.end method

.method public j1()V
    .locals 1

    invoke-virtual {p0}, Lg1/S;->b1()Le1/M;

    move-result-object v0

    invoke-interface {v0}, Le1/M;->d()V

    return-void
.end method

.method public final k1(J)V
    .locals 2

    iget-wide v0, p0, Lg1/S;->X:J

    invoke-static {v0, v1, p1, p2}, LD1/j;->b(JJ)Z

    move-result v0

    if-nez v0, :cond_1

    iput-wide p1, p0, Lg1/S;->X:J

    iget-object p1, p0, Lg1/S;->W:Lg1/j0;

    iget-object p2, p1, Lg1/j0;->W:Lg1/I;

    iget-object p2, p2, Lg1/I;->n0:Lg1/M;

    iget-object p2, p2, Lg1/M;->q:Lg1/W;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lg1/W;->T0()V

    :cond_0
    invoke-static {p1}, Lg1/Q;->f1(Lg1/j0;)V

    :cond_1
    iget-boolean p1, p0, Lg1/Q;->S:Z

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lg1/S;->b1()Le1/M;

    move-result-object p1

    invoke-virtual {p0, p1}, Lg1/Q;->V0(Le1/M;)V

    :cond_2
    return-void
.end method

.method public final l1(Lg1/S;Z)J
    .locals 5

    const-wide/16 v0, 0x0

    move-object v2, p0

    :goto_0
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    iget-boolean v3, v2, Lg1/Q;->Q:Z

    if-eqz v3, :cond_0

    if-nez p2, :cond_1

    :cond_0
    iget-wide v3, v2, Lg1/S;->X:J

    invoke-static {v0, v1, v3, v4}, LD1/j;->d(JJ)J

    move-result-wide v0

    :cond_1
    iget-object v2, v2, Lg1/S;->W:Lg1/j0;

    iget-object v2, v2, Lg1/j0;->Y:Lg1/j0;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lg1/j0;->r1()Lg1/S;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    return-wide v0
.end method
