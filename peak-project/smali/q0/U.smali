.class public final Lq0/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf0/d0;


# instance fields
.field public final synthetic a:I

.field public b:Z

.field public final synthetic c:Lq0/Z;


# direct methods
.method public constructor <init>(Lq0/Z;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lq0/U;->a:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lq0/U;->c:Lq0/Z;

    const/4 p1, 0x1

    .line 3
    iput-boolean p1, p0, Lq0/U;->b:Z

    return-void
.end method

.method public constructor <init>(Lq0/Z;Z)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lq0/U;->a:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p1, p0, Lq0/U;->c:Lq0/Z;

    iput-boolean p2, p0, Lq0/U;->b:Z

    return-void
.end method

.method private final f()V
    .locals 0

    return-void
.end method

.method private final g()V
    .locals 0

    return-void
.end method

.method private final i(J)V
    .locals 0

    return-void
.end method

.method private final j()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget v0, p0, Lq0/U;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lq0/U;->h()V

    return-void

    :pswitch_0
    iget-object v0, p0, Lq0/U;->c:Lq0/Z;

    iget-object v1, v0, Lq0/Z;->q:Lv0/g0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lq0/Z;->t(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b()V
    .locals 3

    iget v0, p0, Lq0/U;->a:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    iget-object v0, p0, Lq0/U;->c:Lq0/Z;

    iget-object v1, v0, Lq0/Z;->q:Lv0/g0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lq0/Z;->t(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(J)V
    .locals 9

    iget v0, p0, Lq0/U;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq0/U;->c:Lq0/Z;

    invoke-virtual {v0}, Lq0/Z;->j()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lq0/Z;->q:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf0/F;

    if-eqz v2, :cond_0

    goto/16 :goto_1

    :cond_0
    sget-object v2, Lf0/F;->K:Lf0/F;

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v1, -0x1

    iput v1, v0, Lq0/Z;->s:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lq0/U;->b:Z

    invoke-virtual {v0}, Lq0/Z;->o()V

    iget-object v2, v0, Lq0/Z;->d:Lf0/T;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lf0/T;->d()Lf0/v0;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2, p1, p2}, Lf0/v0;->c(J)Z

    move-result v2

    if-ne v2, v1, :cond_2

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    iget-object v1, v1, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3}, Lq0/Z;->h(Z)V

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    sget-wide v2, Lr1/M;->b:J

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-static {v1, v5, v2, v3, v4}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object v2

    sget-object v7, Lq0/x;->e:LD/c;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    move-object v1, v0

    move-wide v3, p1

    invoke-static/range {v1 .. v8}, Lq0/Z;->c(Lq0/Z;Lw1/u;JZZLD/c;Z)J

    move-result-wide v1

    new-instance v3, Lr1/M;

    invoke-direct {v3, v1, v2}, Lr1/M;-><init>(J)V

    iput-object v3, v0, Lq0/Z;->o:Lr1/M;

    goto :goto_0

    :cond_2
    iget-object v2, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lf0/T;->d()Lf0/v0;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2, p1, p2, v1}, Lf0/v0;->b(JZ)I

    move-result v1

    iget-object v2, v0, Lq0/Z;->b:LV1/g;

    invoke-virtual {v2, v1}, LV1/g;->b(I)I

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    invoke-static {v1, v1}, Lr1/D;->b(II)J

    move-result-wide v4

    invoke-static {v2, v4, v5}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object v1

    invoke-virtual {v0, v3}, Lq0/Z;->h(Z)V

    iget-object v2, v0, Lq0/Z;->j:LW0/a;

    if-eqz v2, :cond_3

    invoke-interface {v2}, LW0/a;->a()V

    :cond_3
    iget-object v2, v0, Lq0/Z;->c:LK4/c;

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lr1/M;

    iget-wide v4, v1, Lw1/u;->b:J

    invoke-direct {v2, v4, v5}, Lr1/M;-><init>(J)V

    iput-object v2, v0, Lq0/Z;->v:Lr1/M;

    :cond_4
    iput-boolean v3, p0, Lq0/U;->b:Z

    :goto_0
    sget-object v1, Lf0/G;->I:Lf0/G;

    invoke-virtual {v0, v1}, Lq0/Z;->q(Lf0/G;)V

    iput-wide p1, v0, Lq0/Z;->n:J

    new-instance v1, LN0/b;

    invoke-direct {v1, p1, p2}, LN0/b;-><init>(J)V

    iget-object p1, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {p1, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-wide/16 p1, 0x0

    iput-wide p1, v0, Lq0/Z;->p:J

    :cond_5
    :goto_1
    :pswitch_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final d(J)V
    .locals 9

    iget v0, p0, Lq0/U;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq0/U;->c:Lq0/Z;

    invoke-virtual {v0}, Lq0/Z;->j()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    iget-object v1, v1, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-wide v1, v0, Lq0/Z;->p:J

    invoke-static {v1, v2, p1, p2}, LN0/b;->h(JJ)J

    move-result-wide p1

    iput-wide p1, v0, Lq0/Z;->p:J

    iget-object p1, v0, Lq0/Z;->d:Lf0/T;

    const/4 p2, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lf0/T;->d()Lf0/v0;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-wide v1, v0, Lq0/Z;->n:J

    iget-wide v3, v0, Lq0/Z;->p:J

    invoke-static {v1, v2, v3, v4}, LN0/b;->h(JJ)J

    move-result-wide v1

    new-instance v3, LN0/b;

    invoke-direct {v3, v1, v2}, LN0/b;-><init>(J)V

    iget-object v1, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v1, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lq0/Z;->o:Lr1/M;

    sget-object v7, Lq0/x;->e:LD/c;

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v1, v1, LN0/b;->a:J

    invoke-virtual {p1, v1, v2}, Lf0/v0;->c(J)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lq0/Z;->b:LV1/g;

    iget-wide v2, v0, Lq0/Z;->n:J

    const/4 v4, 0x1

    invoke-virtual {p1, v2, v3, v4}, Lf0/v0;->b(JZ)I

    move-result v2

    invoke-virtual {v1, v2}, LV1/g;->b(I)I

    iget-object v1, v0, Lq0/Z;->b:LV1/g;

    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v5, v3, LN0/b;->a:J

    invoke-virtual {p1, v5, v6, v4}, Lf0/v0;->b(JZ)I

    move-result p1

    invoke-virtual {v1, p1}, LV1/g;->b(I)I

    if-ne v2, p1, :cond_1

    sget-object p1, Lq0/x;->d:LD/c;

    move-object v7, p1

    :cond_1
    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v3, p1, LN0/b;->a:J

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x1

    move-object v1, v0

    invoke-static/range {v1 .. v8}, Lq0/Z;->c(Lq0/Z;Lw1/u;JZZLD/c;Z)J

    move-result-wide v1

    goto :goto_1

    :cond_2
    iget-object v1, v0, Lq0/Z;->o:Lr1/M;

    if-eqz v1, :cond_3

    const/16 v2, 0x20

    iget-wide v3, v1, Lr1/M;->a:J

    shr-long v1, v3, v2

    long-to-int v1, v1

    goto :goto_0

    :cond_3
    iget-wide v1, v0, Lq0/Z;->n:J

    invoke-virtual {p1, v1, v2, p2}, Lf0/v0;->b(JZ)I

    move-result v1

    :goto_0
    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v2, v2, LN0/b;->a:J

    invoke-virtual {p1, v2, v3, p2}, Lf0/v0;->b(JZ)I

    move-result p1

    iget-object v2, v0, Lq0/Z;->o:Lr1/M;

    if-nez v2, :cond_4

    if-ne v1, p1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-wide v3, p1, LN0/b;->a:J

    const/4 v8, 0x1

    move-object v1, v0

    invoke-static/range {v1 .. v8}, Lq0/Z;->c(Lq0/Z;Lw1/u;JZZLD/c;Z)J

    move-result-wide v1

    :goto_1
    iget-object p1, v0, Lq0/Z;->o:Lr1/M;

    invoke-static {v1, v2, p1}, Lr1/M;->a(JLjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    iput-boolean p2, p0, Lq0/U;->b:Z

    :cond_5
    invoke-virtual {v0, p2}, Lq0/Z;->t(Z)V

    :cond_6
    :goto_2
    return-void

    :pswitch_0
    iget-object v0, p0, Lq0/U;->c:Lq0/Z;

    iget-wide v1, v0, Lq0/Z;->p:J

    invoke-static {v1, v2, p1, p2}, LN0/b;->h(JJ)J

    move-result-wide p1

    iput-wide p1, v0, Lq0/Z;->p:J

    iget-wide v1, v0, Lq0/Z;->n:J

    invoke-static {v1, v2, p1, p2}, LN0/b;->h(JJ)J

    move-result-wide p1

    new-instance v1, LN0/b;

    invoke-direct {v1, p1, p2}, LN0/b;-><init>(J)V

    iget-object p1, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {p1, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    invoke-virtual {v0}, Lq0/Z;->i()LN0/b;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget-object v7, Lq0/x;->g:LD/c;

    const/4 v5, 0x0

    iget-boolean v6, p0, Lq0/U;->b:Z

    iget-wide v3, p1, LN0/b;->a:J

    const/4 v8, 0x1

    move-object v1, v0

    invoke-static/range {v1 .. v8}, Lq0/Z;->c(Lq0/Z;Lw1/u;JZZLD/c;Z)J

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lq0/Z;->t(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final e()V
    .locals 4

    iget v0, p0, Lq0/U;->a:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    iget-boolean v0, p0, Lq0/U;->b:Z

    if-eqz v0, :cond_0

    sget-object v1, Lf0/F;->J:Lf0/F;

    goto :goto_0

    :cond_0
    sget-object v1, Lf0/F;->K:Lf0/F;

    :goto_0
    iget-object v2, p0, Lq0/U;->c:Lq0/Z;

    iget-object v3, v2, Lq0/Z;->q:Lv0/g0;

    invoke-virtual {v3, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Lq0/Z;->k(Z)J

    move-result-wide v0

    invoke-static {v0, v1}, Lq0/G;->a(J)J

    move-result-wide v0

    iget-object v3, v2, Lq0/Z;->d:Lf0/T;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lf0/T;->d()Lf0/v0;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, v0, v1}, Lf0/v0;->e(J)J

    move-result-wide v0

    iput-wide v0, v2, Lq0/Z;->n:J

    new-instance v3, LN0/b;

    invoke-direct {v3, v0, v1}, LN0/b;-><init>(J)V

    iget-object v0, v2, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v0, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    iput-wide v0, v2, Lq0/Z;->p:J

    const/4 v0, -0x1

    iput v0, v2, Lq0/Z;->s:I

    iget-object v0, v2, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_2

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, v0, Lf0/T;->q:Lv0/g0;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_2
    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Lq0/Z;->t(Z)V

    :cond_3
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public h()V
    .locals 7

    iget-object v0, p0, Lq0/U;->c:Lq0/Z;

    const/4 v1, 0x0

    iget-object v2, v0, Lq0/Z;->q:Lv0/g0;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v2, v0, Lq0/Z;->r:Lv0/g0;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lq0/Z;->t(Z)V

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v3

    iget-wide v3, v3, Lw1/u;->b:J

    invoke-static {v3, v4}, Lr1/M;->c(J)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v4, Lf0/G;->K:Lf0/G;

    goto :goto_0

    :cond_0
    sget-object v4, Lf0/G;->J:Lf0/G;

    :goto_0
    invoke-virtual {v0, v4}, Lq0/Z;->q(Lf0/G;)V

    iget-object v4, v0, Lq0/Z;->d:Lf0/T;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    if-nez v3, :cond_1

    invoke-static {v0, v2}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    move v6, v2

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v4, v4, Lf0/T;->m:Lv0/g0;

    invoke-virtual {v4, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_2
    iget-object v4, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v4, :cond_4

    if-nez v3, :cond_3

    invoke-static {v0, v5}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v2

    goto :goto_2

    :cond_3
    move v6, v5

    :goto_2
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v4, v4, Lf0/T;->n:Lv0/g0;

    invoke-virtual {v4, v6}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_4
    iget-object v4, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v4, :cond_6

    if-eqz v3, :cond_5

    invoke-static {v0, v2}, LP3/q0;->b(Lq0/Z;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_3

    :cond_5
    move v2, v5

    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, v4, Lf0/T;->o:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_6
    iget-boolean v2, p0, Lq0/U;->b:Z

    if-eqz v2, :cond_7

    iget-object v2, v0, Lq0/Z;->o:Lr1/M;

    invoke-static {v0, v2}, Lq0/Z;->a(Lq0/Z;Lr1/M;)V

    :cond_7
    iput-object v1, v0, Lq0/Z;->o:Lr1/M;

    return-void
.end method

.method public final onCancel()V
    .locals 1

    iget v0, p0, Lq0/U;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Lq0/U;->h()V

    :pswitch_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
