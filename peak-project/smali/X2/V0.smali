.class public final LX2/V0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:LL2/j;

.field public final synthetic J:LY2/i;

.field public final synthetic K:LY2/g;

.field public final synthetic L:LY2/h;


# direct methods
.method public constructor <init>(LL2/j;LY2/i;LY2/g;LY2/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/V0;->I:LL2/j;

    iput-object p2, p0, LX2/V0;->J:LY2/i;

    iput-object p3, p0, LX2/V0;->K:LY2/g;

    iput-object p4, p0, LX2/V0;->L:LY2/h;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 24

    move-object/from16 v0, p0

    iget-object v1, v0, LX2/V0;->I:LL2/j;

    invoke-virtual {v1}, LL2/j;->a()V

    iget-object v1, v0, LX2/V0;->K:LY2/g;

    iget-object v2, v0, LX2/V0;->L:LY2/h;

    iget-wide v2, v2, LY2/h;->a:J

    iget-object v4, v0, LX2/V0;->J:LY2/i;

    invoke-virtual {v4}, LY2/i;->c()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    iget-wide v14, v1, LY2/g;->a:J

    const/4 v9, -0x1

    if-eqz v8, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LY2/g;

    iget-wide v10, v8, LY2/g;->a:J

    cmp-long v8, v10, v14

    if-nez v8, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    move v7, v9

    :goto_1
    if-gez v7, :cond_2

    goto/16 :goto_7

    :cond_2
    invoke-virtual {v4}, LY2/i;->c()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/g;

    iget-object v5, v1, LY2/g;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v8, v6

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LY2/h;

    iget-wide v10, v10, LY2/h;->a:J

    cmp-long v10, v10, v2

    if-nez v10, :cond_3

    move v12, v8

    goto :goto_3

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_4
    move v12, v9

    :goto_3
    if-gez v12, :cond_5

    goto/16 :goto_7

    :cond_5
    iget-object v5, v1, LY2/g;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_6

    move v6, v9

    :cond_6
    new-instance v8, LY2/a;

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, LY2/h;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    if-eqz v6, :cond_7

    goto :goto_4

    :cond_7
    const/4 v1, 0x0

    :goto_4
    iget-object v5, v4, LY2/i;->d:Lv0/e0;

    invoke-virtual {v5}, Lv0/e0;->h()J

    move-result-wide v18

    iget-object v5, v4, LY2/i;->e:Lv0/e0;

    invoke-virtual {v5}, Lv0/e0;->h()J

    move-result-wide v20

    move-object v9, v8

    move-wide v10, v14

    move-wide/from16 v22, v2

    move-wide v2, v14

    move-wide/from16 v14, v16

    move-object/from16 v16, v1

    move/from16 v17, v7

    invoke-direct/range {v9 .. v21}, LY2/a;-><init>(JILY2/h;JLY2/g;IJJ)V

    iget-object v1, v4, LY2/i;->f:Lv0/g0;

    invoke-virtual {v1, v8}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    if-eqz v6, :cond_8

    invoke-virtual {v4, v2, v3}, LY2/i;->f(J)V

    goto :goto_7

    :cond_8
    invoke-virtual {v4}, LY2/i;->c()Ljava/util/List;

    move-result-object v1

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v1, v6}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LY2/g;

    iget-wide v7, v6, LY2/g;->a:J

    cmp-long v7, v7, v2

    if-nez v7, :cond_b

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v8, v6, LY2/g;->c:Ljava/util/List;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, LY2/h;

    iget-wide v10, v10, LY2/h;->a:J

    cmp-long v10, v10, v22

    if-nez v10, :cond_9

    goto :goto_6

    :cond_9
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    invoke-static {v6, v7}, LY2/g;->a(LY2/g;Ljava/util/ArrayList;)LY2/g;

    move-result-object v6

    :cond_b
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    invoke-virtual {v4, v5}, LY2/i;->h(Ljava/util/List;)V

    invoke-virtual {v4}, LY2/i;->e()V

    :goto_7
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
