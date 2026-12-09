.class public final synthetic LP2/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LY2/g;LY2/i;LK4/a;Ljava/util/ArrayList;LL2/j;LX2/U;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LP2/K;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/K;->K:Ljava/lang/Object;

    iput-object p2, p0, LP2/K;->L:Ljava/lang/Object;

    iput-object p3, p0, LP2/K;->J:Ljava/lang/Object;

    iput-object p4, p0, LP2/K;->M:Ljava/lang/Object;

    iput-object p5, p0, LP2/K;->N:Ljava/lang/Object;

    iput-object p6, p0, LP2/K;->O:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p7, p0, LP2/K;->I:I

    iput-object p1, p0, LP2/K;->K:Ljava/lang/Object;

    iput-object p2, p0, LP2/K;->J:Ljava/lang/Object;

    iput-object p3, p0, LP2/K;->L:Ljava/lang/Object;

    iput-object p4, p0, LP2/K;->M:Ljava/lang/Object;

    iput-object p5, p0, LP2/K;->N:Ljava/lang/Object;

    iput-object p6, p0, LP2/K;->O:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    iget v1, v0, LP2/K;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Le1/W;

    iget-object v2, v0, LP2/K;->K:Ljava/lang/Object;

    move-object v9, v2

    check-cast v9, [Le1/X;

    array-length v10, v9

    const/4 v2, 0x0

    move v11, v2

    :goto_0
    if-ge v11, v10, :cond_0

    aget-object v3, v9, v11

    add-int/lit8 v12, v2, 0x1

    const-string v4, "null cannot be cast to non-null type androidx.compose.ui.layout.Placeable"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v0, LP2/K;->J:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Le1/K;

    iget-object v2, v0, LP2/K;->L:Ljava/lang/Object;

    check-cast v2, Le1/N;

    invoke-interface {v2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v5

    iget-object v2, v0, LP2/K;->M:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/s;

    iget v6, v2, Lkotlin/jvm/internal/s;->I:I

    iget-object v2, v0, LP2/K;->N:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/s;

    iget v7, v2, Lkotlin/jvm/internal/s;->I:I

    iget-object v2, v0, LP2/K;->O:Ljava/lang/Object;

    check-cast v2, LY/n;

    iget-object v8, v2, LY/n;->a:LH0/d;

    move-object v2, v1

    invoke-static/range {v2 .. v8}, LY/l;->b(Le1/W;Le1/X;Le1/K;LD1/m;IILH0/d;)V

    add-int/lit8 v11, v11, 0x1

    move v2, v12

    goto :goto_0

    :cond_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, La0/g;

    const-string v2, "$this$LazyColumn"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LP2/K;->K:Ljava/lang/Object;

    check-cast v2, LY2/g;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "title-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v10, v2, LY2/g;->a:J

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, LA1/a;

    iget-object v5, v0, LP2/K;->J:Ljava/lang/Object;

    check-cast v5, LK4/a;

    const/16 v6, 0x9

    invoke-direct {v4, v2, v6, v5}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v5, LD0/g;

    const v6, 0x7f72abce

    const/4 v12, 0x1

    invoke-direct {v5, v6, v4, v12}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/4 v13, 0x2

    invoke-static {v1, v3, v5, v13}, La0/g;->a(La0/g;Ljava/lang/String;LD0/g;I)V

    new-instance v3, LB4/b;

    const/16 v4, 0xb

    invoke-direct {v3, v4}, LB4/b;-><init>(I)V

    iget-object v4, v2, LY2/g;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v14

    new-instance v15, LF0/a;

    const/4 v5, 0x2

    invoke-direct {v15, v3, v5, v4}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v9, LX2/Z0;

    const/4 v3, 0x0

    invoke-direct {v9, v3, v4}, LX2/Z0;-><init>(ILjava/util/List;)V

    new-instance v8, LX2/a1;

    iget-object v3, v0, LP2/K;->M:Ljava/lang/Object;

    move-object v6, v3

    check-cast v6, Ljava/util/ArrayList;

    iget-object v3, v0, LP2/K;->L:Ljava/lang/Object;

    move-object v7, v3

    check-cast v7, LY2/i;

    iget-object v3, v0, LP2/K;->N:Ljava/lang/Object;

    move-object/from16 v16, v3

    check-cast v16, LL2/j;

    iget-object v3, v0, LP2/K;->O:Ljava/lang/Object;

    move-object/from16 v17, v3

    check-cast v17, LX2/U;

    move-object v3, v8

    move-object v5, v2

    move-object/from16 p1, v7

    move-object v13, v8

    move-object/from16 v8, v16

    move-object/from16 v18, v9

    move-object/from16 v9, v17

    invoke-direct/range {v3 .. v9}, LX2/a1;-><init>(Ljava/util/List;LY2/g;Ljava/util/ArrayList;LY2/i;LL2/j;LX2/U;)V

    new-instance v3, LD0/g;

    const v4, 0x799532c4

    invoke-direct {v3, v4, v13, v12}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    move-object/from16 v4, v18

    invoke-virtual {v1, v14, v15, v4, v3}, La0/g;->b(ILK4/c;LK4/c;LD0/g;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "add-set-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, LA1/a;

    const/16 v5, 0xa

    move-object/from16 v6, p1

    invoke-direct {v4, v6, v5, v2}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v2, LD0/g;

    const v5, -0x53f12789

    invoke-direct {v2, v5, v4, v12}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    const/4 v4, 0x2

    invoke-static {v1, v3, v2, v4}, La0/g;->a(La0/g;Ljava/lang/String;LD0/g;I)V

    invoke-virtual {v6}, LY2/i;->d()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, LX2/r;->a:LD0/g;

    const-string v3, "gap"

    invoke-static {v1, v3, v2, v4}, La0/g;->a(La0/g;Ljava/lang/String;LD0/g;I)V

    invoke-virtual {v6}, LY2/i;->d()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, LV2/n;

    const/16 v4, 0x15

    invoke-direct {v3, v4}, LV2/n;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-instance v5, LF0/a;

    const/4 v7, 0x1

    invoke-direct {v5, v3, v7, v2}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v3, LV2/w;

    const/4 v7, 0x1

    invoke-direct {v3, v7, v2}, LV2/w;-><init>(ILjava/util/ArrayList;)V

    new-instance v7, LX2/Y0;

    const/4 v8, 0x0

    invoke-direct {v7, v2, v6, v8}, LX2/Y0;-><init>(Ljava/util/List;Ljava/lang/Object;I)V

    new-instance v2, LD0/g;

    const v6, 0x2fd4df92

    invoke-direct {v2, v6, v7, v12}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v1, v4, v5, v3, v2}, La0/g;->b(ILK4/c;LK4/c;LD0/g;)V

    :cond_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, v0, LP2/K;->L:Ljava/lang/Object;

    check-cast v3, Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, v0, LP2/K;->K:Ljava/lang/Object;

    check-cast v6, LK4/e;

    invoke-interface {v6, v4, v1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, LP2/K;->M:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LY2/f;

    iget-object v4, v4, LY2/f;->c:Ljava/util/List;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v7, 0x0

    move v8, v7

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v11, v8, 0x1

    if-ltz v8, :cond_8

    check-cast v9, LY2/g;

    if-eq v8, v5, :cond_2

    move-object v10, v9

    goto :goto_3

    :cond_2
    iget-object v8, v9, LY2/g;->c:Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v13, v7

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v15, v13, 0x1

    if-ltz v13, :cond_4

    move-object/from16 v16, v14

    check-cast v16, LY2/h;

    if-eq v13, v2, :cond_3

    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    move v13, v15

    goto :goto_2

    :cond_4
    invoke-static {}, LP3/v5;->j()V

    throw v10

    :cond_5
    invoke-static {v9, v12}, LY2/g;->a(LY2/g;Ljava/util/ArrayList;)LY2/g;

    move-result-object v8

    iget-object v9, v8, LY2/g;->c:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_6

    move-object v10, v8

    :cond_6
    :goto_3
    if-eqz v10, :cond_7

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    move v8, v11

    goto :goto_1

    :cond_8
    invoke-static {}, LP3/v5;->j()V

    throw v10

    :cond_9
    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/f;

    iget-object v2, v2, LY2/f;->c:Ljava/util/List;

    invoke-static {v5, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/g;

    if-eqz v2, :cond_a

    iget-object v2, v2, LY2/g;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_a

    move v7, v4

    :cond_a
    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/f;

    invoke-static {v2, v6}, LY2/f;->a(LY2/f;Ljava/util/ArrayList;)LY2/f;

    move-result-object v2

    invoke-interface {v1, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v0, LP2/K;->J:Ljava/lang/Object;

    check-cast v1, LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_4

    :cond_b
    if-eqz v7, :cond_c

    iget-object v1, v0, LP2/K;->O:Ljava/lang/Object;

    check-cast v1, LR/c;

    new-instance v2, LP2/g0;

    invoke-direct {v2, v1, v3, v10}, LP2/g0;-><init>(LR/c;Lv0/Y;LB4/d;)V

    const/4 v1, 0x3

    iget-object v3, v0, LP2/K;->N:Ljava/lang/Object;

    check-cast v3, LU4/w;

    invoke-static {v3, v10, v10, v2, v1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_c
    :goto_4
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
