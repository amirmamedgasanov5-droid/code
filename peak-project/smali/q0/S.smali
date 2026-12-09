.class public final Lq0/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf0/d0;


# instance fields
.field public final synthetic a:Lq0/Z;


# direct methods
.method public constructor <init>(Lq0/Z;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/S;->a:Lq0/Z;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lq0/S;->a:Lq0/Z;

    iget-object v1, v0, Lq0/Z;->q:Lv0/g0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final b()V
    .locals 3

    iget-object v0, p0, Lq0/S;->a:Lq0/Z;

    iget-object v1, v0, Lq0/Z;->q:Lv0/g0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final c(J)V
    .locals 2

    iget-object p1, p0, Lq0/S;->a:Lq0/Z;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lq0/Z;->k(Z)J

    move-result-wide v0

    invoke-static {v0, v1}, Lq0/G;->a(J)J

    move-result-wide v0

    iget-object p2, p1, Lq0/Z;->d:Lf0/T;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lf0/T;->d()Lf0/v0;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, v0, v1}, Lf0/v0;->e(J)J

    move-result-wide v0

    iput-wide v0, p1, Lq0/Z;->n:J

    new-instance p2, LN0/b;

    invoke-direct {p2, v0, v1}, LN0/b;-><init>(J)V

    iget-object v0, p1, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v0, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p1, Lq0/Z;->p:J

    sget-object p2, Lf0/F;->I:Lf0/F;

    iget-object v0, p1, Lq0/Z;->q:Lv0/g0;

    invoke-virtual {v0, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lq0/Z;->t(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final d(J)V
    .locals 5

    iget-object v0, p0, Lq0/S;->a:Lq0/Z;

    iget-wide v1, v0, Lq0/Z;->p:J

    invoke-static {v1, v2, p1, p2}, LN0/b;->h(JJ)J

    move-result-wide p1

    iput-wide p1, v0, Lq0/Z;->p:J

    iget-object p1, v0, Lq0/Z;->d:Lf0/T;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lf0/T;->d()Lf0/v0;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-wide v1, v0, Lq0/Z;->n:J

    iget-wide v3, v0, Lq0/Z;->p:J

    invoke-static {v1, v2, v3, v4}, LN0/b;->h(JJ)J

    move-result-wide v1

    new-instance p2, LN0/b;

    invoke-direct {p2, v1, v2}, LN0/b;-><init>(J)V

    iget-object v1, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v1, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object p2, v0, Lq0/Z;->b:LV1/g;

    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v2, 0x1

    iget-wide v3, v1, LN0/b;->a:J

    invoke-virtual {p1, v3, v4, v2}, Lf0/v0;->b(JZ)I

    move-result p1

    invoke-virtual {p2, p1}, LV1/g;->b(I)I

    invoke-static {p1, p1}, Lr1/D;->b(II)J

    move-result-wide p1

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    iget-wide v1, v1, Lw1/u;->b:J

    invoke-static {p1, p2, v1, v2}, Lr1/M;->b(JJ)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lf0/T;->q:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lq0/Z;->j:LW0/a;

    if-eqz v1, :cond_2

    invoke-interface {v1}, LW0/a;->a()V

    :cond_2
    :goto_0
    iget-object v1, v0, Lq0/Z;->c:LK4/c;

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    invoke-static {v2, p1, p2}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object v2

    invoke-interface {v1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lr1/M;

    invoke-direct {v1, p1, p2}, Lr1/M;-><init>(J)V

    iput-object v1, v0, Lq0/Z;->v:Lr1/M;

    :cond_3
    return-void
.end method

.method public final e()V
    .locals 0

    return-void
.end method

.method public final onCancel()V
    .locals 0

    return-void
.end method
