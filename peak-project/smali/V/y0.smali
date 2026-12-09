.class public final LV/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LD1/c;


# instance fields
.field public final synthetic I:LD1/c;

.field public J:Z

.field public K:Z

.field public final L:Lc5/d;


# direct methods
.method public constructor <init>(LD1/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV/y0;->I:LD1/c;

    new-instance p1, Lc5/d;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lc5/d;-><init>(Z)V

    iput-object p1, p0, LV/y0;->L:Lc5/d;

    return-void
.end method


# virtual methods
.method public final A(F)I
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1}, LD1/c;->A(F)I

    move-result p1

    return p1
.end method

.method public final D0(F)J
    .locals 2

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1}, LD1/c;->D0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final L()F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final L0(I)F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1}, LD1/c;->L0(I)F

    move-result p1

    return p1
.end method

.method public final S0(J)F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1, p2}, LD1/c;->S0(J)F

    move-result p1

    return p1
.end method

.method public final U0(F)F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1}, LD1/c;->U0(F)F

    move-result p1

    return p1
.end method

.method public final c()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, LV/y0;->K:Z

    iget-object v0, p0, LV/y0;->L:Lc5/d;

    invoke-virtual {v0}, Lc5/d;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final f0(J)J
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1, p2}, LD1/c;->f0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final i0(F)J
    .locals 2

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1}, LD1/c;->i0(F)J

    move-result-wide v0

    return-wide v0
.end method

.method public final j()F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method

.method public final l0(J)J
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1, p2}, LD1/c;->l0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final m()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, LV/y0;->J:Z

    iget-object v0, p0, LV/y0;->L:Lc5/d;

    invoke-virtual {v0}, Lc5/d;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/d;->f(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final o0(F)F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1}, LD1/c;->o0(F)F

    move-result p1

    return p1
.end method

.method public final q(LD4/c;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, LV/w0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LV/w0;

    iget v1, v0, LV/w0;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/w0;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/w0;

    invoke-direct {v0, p0, p1}, LV/w0;-><init>(LV/y0;LD4/c;)V

    :goto_0
    iget-object p1, v0, LV/w0;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/w0;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v3, v0, LV/w0;->N:I

    const/4 p1, 0x0

    iget-object v2, p0, LV/y0;->L:Lc5/d;

    invoke-virtual {v2, p1, v0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    iput-boolean p1, p0, LV/y0;->J:Z

    iput-boolean p1, p0, LV/y0;->K:Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final q0(J)F
    .locals 1

    iget-object v0, p0, LV/y0;->I:LD1/c;

    invoke-interface {v0, p1, p2}, LD1/c;->q0(J)F

    move-result p1

    return p1
.end method

.method public final y(LD4/c;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, LV/x0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LV/x0;

    iget v1, v0, LV/x0;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/x0;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/x0;

    invoke-direct {v0, p0, p1}, LV/x0;-><init>(LV/y0;LD4/c;)V

    :goto_0
    iget-object p1, v0, LV/x0;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/x0;->N:I

    const/4 v3, 0x0

    iget-object v4, p0, LV/y0;->L:Lc5/d;

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v5, :cond_1

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-boolean p1, p0, LV/y0;->J:Z

    if-nez p1, :cond_4

    iget-boolean p1, p0, LV/y0;->K:Z

    if-nez p1, :cond_4

    iput v5, v0, LV/x0;->N:I

    invoke-virtual {v4, v3, v0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    invoke-virtual {v4, v3}, Lc5/d;->f(Ljava/lang/Object;)V

    :cond_4
    iget-boolean p1, p0, LV/y0;->J:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
