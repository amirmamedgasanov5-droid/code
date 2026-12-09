.class public final LR/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR/h;


# instance fields
.field public final a:LR/K0;

.field public final b:LR/E0;

.field public final c:Ljava/lang/Object;

.field public final d:LR/r;

.field public final e:LR/r;

.field public final f:LR/r;

.field public final g:Ljava/lang/Object;

.field public final h:J


# direct methods
.method public constructor <init>(LR/w;LR/E0;Ljava/lang/Object;LR/r;)V
    .locals 9

    new-instance v0, LR/K0;

    iget-object p1, p1, LR/w;->a:LR/B;

    invoke-direct {v0, p1}, LR/K0;-><init>(LR/B;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LR/v;->a:LR/K0;

    iput-object p2, p0, LR/v;->b:LR/E0;

    iput-object p3, p0, LR/v;->c:Ljava/lang/Object;

    iget-object p1, p2, LR/E0;->a:LK4/c;

    invoke-interface {p1, p3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LR/r;

    iput-object p1, p0, LR/v;->d:LR/r;

    invoke-static {p4}, LR/d;->g(LR/r;)LR/r;

    move-result-object p3

    iput-object p3, p0, LR/v;->e:LR/r;

    iget-object p3, v0, LR/K0;->d:LR/r;

    if-nez p3, :cond_0

    invoke-virtual {p1}, LR/r;->c()LR/r;

    move-result-object p3

    iput-object p3, v0, LR/K0;->d:LR/r;

    :cond_0
    iget-object p3, v0, LR/K0;->d:LR/r;

    const/4 v1, 0x0

    const-string v2, "targetVector"

    if-eqz p3, :cond_8

    invoke-virtual {p3}, LR/r;->b()I

    move-result p3

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p3, :cond_2

    iget-object v5, v0, LR/K0;->d:LR/r;

    if-eqz v5, :cond_1

    invoke-virtual {p1, v4}, LR/r;->a(I)F

    move-result v6

    invoke-virtual {p4, v4}, LR/r;->a(I)F

    move-result v7

    iget-object v8, v0, LR/K0;->a:LR/B;

    invoke-interface {v8, v6, v7}, LR/B;->e(FF)F

    move-result v6

    invoke-virtual {v5, v4, v6}, LR/r;->e(IF)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-object p1, v0, LR/K0;->d:LR/r;

    if-eqz p1, :cond_7

    iget-object p2, p2, LR/E0;->b:LK4/c;

    invoke-interface {p2, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, LR/v;->g:Ljava/lang/Object;

    iget-object p1, p0, LR/v;->a:LR/K0;

    iget-object p2, p0, LR/v;->d:LR/r;

    iget-object p3, p1, LR/K0;->c:LR/r;

    if-nez p3, :cond_3

    invoke-virtual {p2}, LR/r;->c()LR/r;

    move-result-object p3

    iput-object p3, p1, LR/K0;->c:LR/r;

    :cond_3
    iget-object p3, p1, LR/K0;->c:LR/r;

    if-eqz p3, :cond_6

    invoke-virtual {p3}, LR/r;->b()I

    move-result p3

    const-wide/16 v0, 0x0

    move v2, v3

    :goto_1
    if-ge v2, p3, :cond_4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4, v2}, LR/r;->a(I)F

    move-result v4

    iget-object v5, p1, LR/K0;->a:LR/B;

    invoke-interface {v5, v4}, LR/B;->q(F)J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    iput-wide v0, p0, LR/v;->h:J

    iget-object p1, p0, LR/v;->a:LR/K0;

    iget-object p2, p0, LR/v;->d:LR/r;

    invoke-virtual {p1, v0, v1, p2, p4}, LR/K0;->a(JLR/r;LR/r;)LR/r;

    move-result-object p1

    invoke-static {p1}, LR/d;->g(LR/r;)LR/r;

    move-result-object p1

    iput-object p1, p0, LR/v;->f:LR/r;

    invoke-virtual {p1}, LR/r;->b()I

    move-result p1

    :goto_2
    if-ge v3, p1, :cond_5

    iget-object p2, p0, LR/v;->f:LR/r;

    invoke-virtual {p2, v3}, LR/r;->a(I)F

    move-result p3

    iget-object p4, p0, LR/v;->a:LR/K0;

    iget p4, p4, LR/K0;->e:F

    neg-float v0, p4

    invoke-static {p3, v0, p4}, LO3/y3;->d(FFF)F

    move-result p3

    invoke-virtual {p2, v3, p3}, LR/r;->e(IF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    return-void

    :cond_6
    const-string p1, "velocityVector"

    invoke-static {p1}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v2}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final b()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c(J)Ljava/lang/Object;
    .locals 11

    invoke-interface {p0, p1, p2}, LR/h;->g(J)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, LR/v;->b:LR/E0;

    iget-object v0, v0, LR/E0;->b:LK4/c;

    iget-object v1, p0, LR/v;->a:LR/K0;

    iget-object v2, v1, LR/K0;->b:LR/r;

    iget-object v3, p0, LR/v;->d:LR/r;

    if-nez v2, :cond_0

    invoke-virtual {v3}, LR/r;->c()LR/r;

    move-result-object v2

    iput-object v2, v1, LR/K0;->b:LR/r;

    :cond_0
    iget-object v2, v1, LR/K0;->b:LR/r;

    const/4 v4, 0x0

    const-string v5, "valueVector"

    if-eqz v2, :cond_4

    invoke-virtual {v2}, LR/r;->b()I

    move-result v2

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_2

    iget-object v7, v1, LR/K0;->b:LR/r;

    if-eqz v7, :cond_1

    invoke-virtual {v3, v6}, LR/r;->a(I)F

    move-result v8

    iget-object v9, p0, LR/v;->e:LR/r;

    invoke-virtual {v9, v6}, LR/r;->a(I)F

    move-result v9

    iget-object v10, v1, LR/K0;->a:LR/B;

    invoke-interface {v10, v8, v9, p1, p2}, LR/B;->l(FFJ)F

    move-result v8

    invoke-virtual {v7, v6, v8}, LR/r;->e(IF)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v5}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v4

    :cond_2
    iget-object p1, v1, LR/K0;->b:LR/r;

    if-eqz p1, :cond_3

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_3
    invoke-static {v5}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v4

    :cond_4
    invoke-static {v5}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v4

    :cond_5
    iget-object p1, p0, LR/v;->g:Ljava/lang/Object;

    return-object p1
.end method

.method public final d()J
    .locals 2

    iget-wide v0, p0, LR/v;->h:J

    return-wide v0
.end method

.method public final e()LR/E0;
    .locals 1

    iget-object v0, p0, LR/v;->b:LR/E0;

    return-object v0
.end method

.method public final f()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/v;->g:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(J)LR/r;
    .locals 3

    invoke-interface {p0, p1, p2}, LR/h;->g(J)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, LR/v;->d:LR/r;

    iget-object v1, p0, LR/v;->e:LR/r;

    iget-object v2, p0, LR/v;->a:LR/K0;

    invoke-virtual {v2, p1, p2, v0, v1}, LR/K0;->a(JLR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object p1, p0, LR/v;->f:LR/r;

    return-object p1
.end method
