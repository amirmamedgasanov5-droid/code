.class public final Le1/p;
.super LV1/z;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;
.implements LV1/h;
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public K:Z

.field public L:I

.field public M:LV1/V;

.field public final N:LO/L;

.field public final O:Lv0/d0;

.field public final P:LO/H;

.field public final Q:LF0/v;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x1

    invoke-direct {p0, v0}, LV1/z;-><init>(I)V

    new-instance v0, LO/L;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, LO/L;-><init>(I)V

    sget-object v1, Le1/m0;->a:Le1/l0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Le1/l0;->b:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "caption bar"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->c:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "display cutout"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->d:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "ime"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->e:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "mandatory system gestures"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->f:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "navigation bars"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->g:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "status bars"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->h:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "system gestures"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->i:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "tappable element"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Le1/l0;->j:Le1/n0;

    new-instance v2, Le1/o0;

    const-string v3, "waterfall"

    invoke-direct {v2, v3}, Le1/o0;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Le1/p;->N:LO/L;

    new-instance v0, Lv0/d0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv0/d0;-><init>(I)V

    iput-object v0, p0, Le1/p;->O:Lv0/d0;

    new-instance v0, LO/H;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LO/H;-><init>(I)V

    iput-object v0, p0, Le1/p;->P:LO/H;

    new-instance v0, LF0/v;

    invoke-direct {v0}, LF0/v;-><init>()V

    iput-object v0, p0, Le1/p;->Q:LF0/v;

    return-void
.end method


# virtual methods
.method public final a(LV1/H;)V
    .locals 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Le1/p;->K:Z

    iget-object p1, p1, LV1/H;->a:LV1/G;

    invoke-virtual {p1}, LV1/G;->c()I

    move-result p1

    iget v1, p0, Le1/p;->L:I

    not-int v2, p1

    and-int/2addr v1, v2

    iput v1, p0, Le1/p;->L:I

    const/4 v1, 0x0

    iput-object v1, p0, Le1/p;->M:LV1/V;

    sget-object v1, Landroidx/compose/ui/layout/b;->c:LO/y;

    invoke-virtual {v1, p1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le1/m0;

    if-eqz p1, :cond_1

    iget-object v1, p0, Le1/p;->N:LO/L;

    invoke-virtual {v1, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast p1, Le1/o0;

    iget-object v1, p1, Le1/o0;->c:Lv0/c0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/c0;->i(F)V

    iget-object v1, p1, Le1/o0;->e:Lv0/c0;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Lv0/c0;->i(F)V

    iget-object v1, p1, Le1/o0;->d:Lv0/e0;

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v3, v4}, Lv0/e0;->i(J)V

    iget-object v1, p1, Le1/o0;->c:Lv0/c0;

    invoke-virtual {v1, v2}, Lv0/c0;->i(F)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, p1, Le1/o0;->b:Lv0/g0;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const-wide/16 v1, -0x1

    iput-wide v1, p1, Le1/o0;->j:J

    iput-wide v1, p1, Le1/o0;->k:J

    iget-object p1, p0, Le1/p;->O:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p1, v1}, Lv0/d0;->i(I)V

    sget-object p1, LF0/q;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    sget-object v1, LF0/q;->j:LF0/c;

    iget-object v1, v1, LF0/d;->h:LO/M;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, LO/M;->h()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v2, :cond_0

    move v0, v2

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p1

    if-eqz v0, :cond_1

    invoke-static {}, LF0/q;->a()V

    goto :goto_2

    :goto_1
    monitor-exit p1

    throw v0

    :cond_1
    :goto_2
    return-void
.end method

.method public final b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Le1/p;->K:Z

    return-void
.end method

.method public final c(LV1/V;Ljava/util/List;)LV1/V;
    .locals 6

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LV1/H;

    iget-object v3, v2, LV1/H;->a:LV1/G;

    invoke-virtual {v3}, LV1/G;->c()I

    move-result v3

    sget-object v4, Landroidx/compose/ui/layout/b;->c:LO/y;

    invoke-virtual {v4, v3}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/m0;

    if-eqz v3, :cond_0

    iget-object v4, p0, Le1/p;->N:LO/L;

    invoke-virtual {v4, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v3, Le1/o0;

    iget-object v4, v3, Le1/o0;->b:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v2, LV1/H;->a:LV1/G;

    invoke-virtual {v4}, LV1/G;->b()F

    move-result v4

    iget-object v5, v3, Le1/o0;->c:Lv0/c0;

    invoke-virtual {v5, v4}, Lv0/c0;->i(F)V

    iget-object v2, v2, LV1/H;->a:LV1/G;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Le1/o0;->e:Lv0/c0;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lv0/c0;->i(F)V

    invoke-virtual {v2}, LV1/G;->a()J

    move-result-wide v4

    iget-object v2, v3, Le1/o0;->d:Lv0/e0;

    invoke-virtual {v2, v4, v5}, Lv0/e0;->i(J)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Le1/p;->f(LV1/V;)V

    return-object p1
.end method

.method public final d(LV1/H;Lo0/p;)Lo0/p;
    .locals 8

    iget-object v0, p0, Le1/p;->M:LV1/V;

    const/4 v1, 0x0

    iput-boolean v1, p0, Le1/p;->K:Z

    const/4 v2, 0x0

    iput-object v2, p0, Le1/p;->M:LV1/V;

    iget-object v2, p1, LV1/H;->a:LV1/G;

    invoke-virtual {v2}, LV1/G;->a()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    if-eqz v0, :cond_1

    iget-object v2, p1, LV1/H;->a:LV1/G;

    invoke-virtual {v2}, LV1/G;->c()I

    move-result v2

    iget v3, p0, Le1/p;->L:I

    or-int/2addr v3, v2

    iput v3, p0, Le1/p;->L:I

    sget-object v3, Landroidx/compose/ui/layout/b;->c:LO/y;

    invoke-virtual {v3, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/m0;

    if-eqz v3, :cond_1

    iget-object v4, p0, Le1/p;->N:LO/L;

    invoke-virtual {v4, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v3, Le1/o0;

    iget-object v0, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v0, v2}, LV1/S;->g(I)LN1/b;

    move-result-object v0

    iget v2, v0, LN1/b;->a:I

    int-to-long v4, v2

    const/16 v2, 0x30

    shl-long/2addr v4, v2

    iget v2, v0, LN1/b;->b:I

    int-to-long v6, v2

    const/16 v2, 0x20

    shl-long/2addr v6, v2

    or-long/2addr v4, v6

    iget v2, v0, LN1/b;->c:I

    int-to-long v6, v2

    const/16 v2, 0x10

    shl-long/2addr v6, v2

    or-long/2addr v4, v6

    iget v0, v0, LN1/b;->d:I

    int-to-long v6, v0

    or-long/2addr v4, v6

    iget-wide v6, v3, Le1/o0;->h:J

    invoke-static {v4, v5, v6, v7}, Le1/d0;->h(JJ)Z

    move-result v0

    if-nez v0, :cond_1

    iput-wide v6, v3, Le1/o0;->j:J

    iput-wide v4, v3, Le1/o0;->k:J

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, v3, Le1/o0;->b:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p1, LV1/H;->a:LV1/G;

    invoke-virtual {v0}, LV1/G;->b()F

    move-result v0

    iget-object v2, v3, Le1/o0;->c:Lv0/c0;

    invoke-virtual {v2, v0}, Lv0/c0;->i(F)V

    iget-object p1, p1, LV1/H;->a:LV1/G;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v3, Le1/o0;->e:Lv0/c0;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lv0/c0;->i(F)V

    invoke-virtual {p1}, LV1/G;->a()J

    move-result-wide v4

    iget-object p1, v3, Le1/o0;->d:Lv0/e0;

    invoke-virtual {p1, v4, v5}, Lv0/e0;->i(J)V

    iget-object p1, p0, Le1/p;->O:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Lv0/d0;->i(I)V

    sget-object p1, LF0/q;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    sget-object v0, LF0/q;->j:LF0/c;

    iget-object v0, v0, LF0/d;->h:LO/M;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LO/M;->h()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v2, :cond_0

    move v1, v2

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p1

    if-eqz v1, :cond_1

    invoke-static {}, LF0/q;->a()V

    goto :goto_2

    :goto_1
    monitor-exit p1

    throw p2

    :cond_1
    :goto_2
    return-object p2
.end method

.method public final e(Landroid/view/View;LV1/V;)LV1/V;
    .locals 2

    iget-boolean v0, p0, Le1/p;->K:Z

    if-eqz v0, :cond_0

    iput-object p2, p0, Le1/p;->M:LV1/V;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ne v0, v1, :cond_1

    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_0
    iget p1, p0, Le1/p;->L:I

    if-nez p1, :cond_1

    invoke-virtual {p0, p2}, Le1/p;->f(LV1/V;)V

    :cond_1
    :goto_0
    return-object p2
.end method

.method public final f(LV1/V;)V
    .locals 29

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    sget-object v2, Landroidx/compose/ui/layout/b;->a:LO/y;

    iget-object v3, v2, LO/m;->b:[I

    iget-object v4, v2, LO/m;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/m;->a:[J

    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    const-wide/16 v10, 0xff

    const/4 v12, 0x7

    const/16 v15, 0x30

    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v6, 0x8

    if-ltz v5, :cond_4

    const/4 v7, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_0
    aget-wide v13, v2, v7

    not-long v8, v13

    shl-long/2addr v8, v12

    and-long/2addr v8, v13

    and-long v8, v8, v16

    cmp-long v8, v8, v16

    if-eqz v8, :cond_3

    sub-int v8, v7, v5

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    rsub-int/lit8 v8, v8, 0x8

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_2

    and-long v24, v13, v10

    const-wide/16 v22, 0x80

    cmp-long v24, v24, v22

    if-gez v24, :cond_1

    shl-int/lit8 v24, v7, 0x3

    add-int v24, v24, v9

    aget v10, v3, v24

    aget-object v11, v4, v24

    check-cast v11, Le1/m0;

    iget-object v12, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v12, v10}, LV1/S;->g(I)LN1/b;

    move-result-object v10

    iget v12, v10, LN1/b;->a:I

    move/from16 v26, v7

    int-to-long v6, v12

    shl-long/2addr v6, v15

    iget v12, v10, LN1/b;->b:I

    move-object/from16 v28, v2

    move-object/from16 v27, v3

    int-to-long v2, v12

    const/16 v12, 0x20

    shl-long/2addr v2, v12

    or-long/2addr v2, v6

    iget v6, v10, LN1/b;->c:I

    int-to-long v6, v6

    const/16 v12, 0x10

    shl-long/2addr v6, v12

    or-long/2addr v2, v6

    iget v6, v10, LN1/b;->d:I

    int-to-long v6, v6

    or-long/2addr v2, v6

    iget-object v6, v1, Le1/p;->N:LO/L;

    invoke-virtual {v6, v11}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v6, Le1/o0;

    iget-wide v10, v6, Le1/o0;->h:J

    invoke-static {v2, v3, v10, v11}, Le1/d0;->h(JJ)Z

    move-result v7

    if-nez v7, :cond_0

    iput-wide v2, v6, Le1/o0;->h:J

    const-wide/16 v6, 0x0

    invoke-static {v2, v3, v6, v7}, Le1/d0;->h(JJ)Z

    move-result v2

    const/16 v18, 0x1

    if-nez v2, :cond_0

    const/16 v19, 0x1

    :cond_0
    const/16 v2, 0x8

    goto :goto_2

    :cond_1
    move-object/from16 v28, v2

    move-object/from16 v27, v3

    move/from16 v26, v7

    move v2, v6

    :goto_2
    shr-long/2addr v13, v2

    add-int/lit8 v9, v9, 0x1

    move v6, v2

    move/from16 v7, v26

    move-object/from16 v3, v27

    move-object/from16 v2, v28

    const-wide/16 v10, 0xff

    const/4 v12, 0x7

    goto :goto_1

    :cond_2
    move-object/from16 v28, v2

    move-object/from16 v27, v3

    move v2, v6

    move/from16 v26, v7

    if-ne v8, v2, :cond_5

    move/from16 v2, v26

    goto :goto_3

    :cond_3
    move-object/from16 v28, v2

    move-object/from16 v27, v3

    move v2, v7

    :goto_3
    if-eq v2, v5, :cond_5

    add-int/lit8 v7, v2, 0x1

    move-object/from16 v3, v27

    move-object/from16 v2, v28

    const/16 v6, 0x8

    const-wide/16 v10, 0xff

    const/4 v12, 0x7

    goto/16 :goto_0

    :cond_4
    const/16 v18, 0x0

    const/16 v19, 0x0

    :cond_5
    sget-object v2, Landroidx/compose/ui/layout/b;->c:LO/y;

    iget-object v3, v2, LO/m;->b:[I

    iget-object v4, v2, LO/m;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/m;->a:[J

    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_b

    const/4 v6, 0x0

    :goto_4
    aget-wide v7, v2, v6

    not-long v9, v7

    const/4 v11, 0x7

    shl-long/2addr v9, v11

    and-long/2addr v9, v7

    and-long v9, v9, v16

    cmp-long v9, v9, v16

    if-eqz v9, :cond_a

    sub-int v9, v6, v5

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v9, v9, 0x8

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v9, :cond_9

    const-wide/16 v12, 0xff

    and-long v24, v7, v12

    const-wide/16 v22, 0x80

    cmp-long v14, v24, v22

    if-gez v14, :cond_8

    shl-int/lit8 v14, v6, 0x3

    add-int/2addr v14, v10

    aget v11, v3, v14

    aget-object v14, v4, v14

    check-cast v14, Le1/m0;

    iget-object v12, v1, Le1/p;->N:LO/L;

    invoke-virtual {v12, v14}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v12, Le1/o0;

    const/16 v13, 0x8

    if-eq v11, v13, :cond_6

    iget-object v13, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v13, v11}, LV1/S;->h(I)LN1/b;

    move-result-object v13

    iget v14, v13, LN1/b;->a:I

    move-object/from16 v27, v2

    move-object/from16 v26, v3

    int-to-long v2, v14

    shl-long/2addr v2, v15

    iget v14, v13, LN1/b;->b:I

    int-to-long v14, v14

    const/16 v21, 0x20

    shl-long v14, v14, v21

    or-long/2addr v2, v14

    iget v14, v13, LN1/b;->c:I

    int-to-long v14, v14

    const/16 v20, 0x10

    shl-long v14, v14, v20

    or-long/2addr v2, v14

    iget v13, v13, LN1/b;->d:I

    int-to-long v13, v13

    or-long/2addr v2, v13

    iget-wide v13, v12, Le1/o0;->i:J

    invoke-static {v13, v14, v2, v3}, Le1/d0;->h(JJ)Z

    move-result v13

    if-nez v13, :cond_7

    iput-wide v2, v12, Le1/o0;->i:J

    const-wide/16 v13, 0x0

    invoke-static {v2, v3, v13, v14}, Le1/d0;->h(JJ)Z

    move-result v2

    const/16 v18, 0x1

    if-nez v2, :cond_7

    const/16 v19, 0x1

    goto :goto_6

    :cond_6
    move-object/from16 v27, v2

    move-object/from16 v26, v3

    :cond_7
    :goto_6
    iget-object v2, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v2, v11}, LV1/S;->q(I)Z

    move-result v2

    iget-object v3, v12, Le1/o0;->a:Lv0/g0;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :goto_7
    const/16 v2, 0x8

    goto :goto_8

    :cond_8
    move-object/from16 v27, v2

    move-object/from16 v26, v3

    goto :goto_7

    :goto_8
    shr-long/2addr v7, v2

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v3, v26

    move-object/from16 v2, v27

    const/4 v11, 0x7

    const/16 v15, 0x30

    goto/16 :goto_5

    :cond_9
    move-object/from16 v27, v2

    move-object/from16 v26, v3

    const/16 v2, 0x8

    const-wide/16 v22, 0x80

    if-ne v9, v2, :cond_b

    goto :goto_9

    :cond_a
    move-object/from16 v27, v2

    move-object/from16 v26, v3

    const/16 v2, 0x8

    const-wide/16 v22, 0x80

    :goto_9
    if-eq v6, v5, :cond_b

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v26

    move-object/from16 v2, v27

    const/16 v15, 0x30

    goto/16 :goto_4

    :cond_b
    iget-object v0, v0, LV1/V;->a:LV1/S;

    invoke-virtual {v0}, LV1/S;->f()LV1/d;

    move-result-object v0

    if-nez v0, :cond_c

    const-wide/16 v2, 0x0

    goto :goto_a

    :cond_c
    invoke-virtual {v0}, LV1/d;->a()LN1/b;

    move-result-object v2

    iget v3, v2, LN1/b;->a:I

    int-to-long v3, v3

    const/16 v5, 0x30

    shl-long/2addr v3, v5

    iget v5, v2, LN1/b;->b:I

    int-to-long v5, v5

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    or-long/2addr v3, v5

    iget v5, v2, LN1/b;->c:I

    int-to-long v5, v5

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    or-long/2addr v3, v5

    iget v2, v2, LN1/b;->d:I

    int-to-long v5, v2

    or-long v2, v3, v5

    :goto_a
    iget-object v4, v1, Le1/p;->N:LO/L;

    sget-object v5, Le1/m0;->a:Le1/l0;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Le1/l0;->j:Le1/n0;

    invoke-virtual {v4, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v4, Le1/o0;

    iget-wide v5, v4, Le1/o0;->h:J

    invoke-static {v5, v6, v2, v3}, Le1/d0;->h(JJ)Z

    move-result v5

    if-nez v5, :cond_d

    iput-wide v2, v4, Le1/o0;->h:J

    iput-wide v2, v4, Le1/o0;->i:J

    const-wide/16 v4, 0x0

    invoke-static {v2, v3, v4, v5}, Le1/d0;->h(JJ)Z

    move-result v2

    const/16 v18, 0x1

    if-nez v2, :cond_d

    const/16 v19, 0x1

    :cond_d
    const/16 v2, 0x1c

    if-nez v0, :cond_e

    const-wide/16 v6, 0x0

    goto :goto_f

    :cond_e
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_f

    iget-object v4, v0, LV1/d;->a:Landroid/view/DisplayCutout;

    invoke-static {v4}, LK1/e;->i(Landroid/view/DisplayCutout;)I

    move-result v4

    goto :goto_b

    :cond_f
    const/4 v4, 0x0

    :goto_b
    if-lt v3, v2, :cond_10

    iget-object v5, v0, LV1/d;->a:Landroid/view/DisplayCutout;

    invoke-static {v5}, LK1/e;->k(Landroid/view/DisplayCutout;)I

    move-result v5

    goto :goto_c

    :cond_10
    const/4 v5, 0x0

    :goto_c
    if-lt v3, v2, :cond_11

    iget-object v6, v0, LV1/d;->a:Landroid/view/DisplayCutout;

    invoke-static {v6}, LK1/e;->j(Landroid/view/DisplayCutout;)I

    move-result v6

    goto :goto_d

    :cond_11
    const/4 v6, 0x0

    :goto_d
    if-lt v3, v2, :cond_12

    iget-object v3, v0, LV1/d;->a:Landroid/view/DisplayCutout;

    invoke-static {v3}, LK1/e;->h(Landroid/view/DisplayCutout;)I

    move-result v3

    goto :goto_e

    :cond_12
    const/4 v3, 0x0

    :goto_e
    int-to-long v7, v4

    const/16 v4, 0x30

    shl-long/2addr v7, v4

    int-to-long v4, v5

    const/16 v9, 0x20

    shl-long/2addr v4, v9

    or-long/2addr v4, v7

    int-to-long v6, v6

    const/16 v8, 0x10

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    int-to-long v6, v3

    or-long/2addr v6, v4

    :goto_f
    iget-object v3, v1, Le1/p;->N:LO/L;

    sget-object v4, Le1/l0;->c:Le1/n0;

    invoke-virtual {v3, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v3, Le1/o0;

    iget-wide v4, v3, Le1/o0;->h:J

    invoke-static {v6, v7, v4, v5}, Le1/d0;->h(JJ)Z

    move-result v4

    if-nez v4, :cond_13

    iput-wide v6, v3, Le1/o0;->h:J

    iput-wide v6, v3, Le1/o0;->i:J

    const-wide/16 v3, 0x0

    invoke-static {v6, v7, v3, v4}, Le1/d0;->h(JJ)Z

    move-result v3

    const/16 v18, 0x1

    if-nez v3, :cond_13

    const/16 v19, 0x1

    :cond_13
    if-nez v0, :cond_14

    iget-object v0, v1, Le1/p;->P:LO/H;

    iget v2, v0, LO/H;->b:I

    if-lez v2, :cond_1a

    invoke-virtual {v0}, LO/H;->c()V

    iget-object v0, v1, Le1/p;->Q:LF0/v;

    invoke-virtual {v0}, LF0/v;->clear()V

    const/16 v18, 0x1

    goto/16 :goto_14

    :cond_14
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v2, :cond_15

    iget-object v0, v0, LV1/d;->a:Landroid/view/DisplayCutout;

    invoke-static {v0}, LK1/e;->c(Landroid/view/DisplayCutout;)Ljava/util/List;

    move-result-object v0

    goto :goto_10

    :cond_15
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v1, Le1/p;->P:LO/H;

    iget v4, v3, LO/H;->b:I

    if-ge v2, v4, :cond_16

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iget-object v4, v1, Le1/p;->P:LO/H;

    iget v4, v4, LO/H;->b:I

    invoke-virtual {v3, v2, v4}, LO/H;->k(II)V

    iget-object v2, v1, Le1/p;->Q:LF0/v;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v1, Le1/p;->Q:LF0/v;

    invoke-virtual {v4}, LF0/v;->size()I

    move-result v4

    invoke-virtual {v2, v3, v4}, LF0/v;->g(II)V

    const/16 v18, 0x1

    goto :goto_12

    :cond_16
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, v1, Le1/p;->P:LO/H;

    iget v3, v3, LO/H;->b:I

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_17

    iget-object v4, v1, Le1/p;->P:LO/H;

    iget v5, v4, LO/H;->b:I

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v5

    invoke-virtual {v4, v5}, LO/H;->a(Ljava/lang/Object;)V

    iget-object v4, v1, Le1/p;->Q:LF0/v;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "display cutout rect "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Le1/p;->P:LO/H;

    iget v6, v6, LO/H;->b:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Le1/o;

    invoke-direct {v6, v5}, Le1/o;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, LF0/v;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    const/16 v18, 0x1

    goto :goto_11

    :cond_17
    :goto_12
    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_19

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Rect;

    iget-object v5, v1, Le1/p;->P:LO/H;

    invoke-virtual {v5, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv0/Y;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18

    invoke-interface {v5, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/16 v18, 0x1

    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_19
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    const/16 v19, 0x1

    :cond_1a
    :goto_14
    if-nez v19, :cond_1b

    iget-object v0, v1, Le1/p;->O:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    if-eqz v0, :cond_1d

    :cond_1b
    if-eqz v18, :cond_1d

    iget-object v0, v1, Le1/p;->O:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Lv0/d0;->i(I)V

    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    sget-object v0, LF0/q;->j:LF0/c;

    iget-object v0, v0, LF0/d;->h:LO/M;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, LO/M;->h()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1c

    move v6, v3

    goto :goto_15

    :cond_1c
    const/4 v6, 0x0

    goto :goto_15

    :catchall_0
    move-exception v0

    goto :goto_16

    :goto_15
    monitor-exit v2

    if-eqz v6, :cond_1d

    invoke-static {}, LF0/q;->a()V

    goto :goto_17

    :goto_16
    monitor-exit v2

    throw v0

    :cond_1d
    :goto_17
    return-void
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_1
    sget-object v0, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static {p1, p0}, LV1/r;->g(Landroid/view/View;LV1/h;)V

    invoke-static {p1, p0}, LV1/x;->f(Landroid/view/View;LV1/z;)V

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_1
    sget-object v0, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-static {p1, v2}, LV1/r;->g(Landroid/view/View;LV1/h;)V

    invoke-static {p1, v2}, LV1/x;->f(Landroid/view/View;LV1/z;)V

    return-void
.end method

.method public final run()V
    .locals 1

    iget-boolean v0, p0, Le1/p;->K:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Le1/p;->L:I

    iput-boolean v0, p0, Le1/p;->K:Z

    iget-object v0, p0, Le1/p;->M:LV1/V;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Le1/p;->f(LV1/V;)V

    const/4 v0, 0x0

    iput-object v0, p0, Le1/p;->M:LV1/V;

    :cond_0
    return-void
.end method
