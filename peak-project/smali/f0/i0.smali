.class public final synthetic Lf0/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lf0/i0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p1

    sget-object v1, Lx4/n;->a:Lx4/n;

    const-string v2, "null cannot be cast to non-null type kotlin.Int"

    const-string v3, "null cannot be cast to non-null type kotlin.Float"

    const-wide v4, 0x7fc000007fc00000L    # 2.247117487993712E307

    const/4 v6, 0x4

    const/16 v7, 0x20

    const/4 v8, 0x3

    const/4 v11, 0x2

    const-string v12, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    const-string v13, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any>"

    const/4 v15, 0x1

    const/4 v14, 0x0

    move-object/from16 v9, p0

    iget v10, v9, Lf0/i0;->I:I

    packed-switch v10, :pswitch_data_0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, Lr1/t;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v2, LC1/k;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    check-cast v3, LC1/m;

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    sget-object v5, LD1/o;->b:[LD1/p;

    sget-object v5, Lr1/C;->q:Lr1/B;

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-eqz v4, :cond_2

    iget-object v5, v5, Lr1/B;->J:LK4/c;

    invoke-interface {v5, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LD1/o;

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    sget-object v8, LC1/q;->c:LC1/q;

    sget-object v8, Lr1/C;->l:Lo0/p;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    :cond_3
    const/16 v21, 0x0

    goto :goto_3

    :cond_4
    if-eqz v5, :cond_3

    iget-object v8, v8, Lo0/p;->K:Ljava/lang/Object;

    check-cast v8, LK4/c;

    invoke-interface {v8, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LC1/q;

    move-object/from16 v21, v5

    :goto_3
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Lr1/D;->a:Lo0/p;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_5
    const/16 v22, 0x0

    goto :goto_4

    :cond_6
    if-eqz v5, :cond_5

    iget-object v6, v6, Lo0/p;->K:Ljava/lang/Object;

    check-cast v6, LK4/c;

    invoke-interface {v6, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/v;

    move-object/from16 v22, v5

    :goto_4
    const/4 v5, 0x5

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, LC1/i;->c:LC1/i;

    sget-object v6, Lr1/C;->u:Lo0/p;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    :cond_7
    const/16 v23, 0x0

    goto :goto_5

    :cond_8
    if-eqz v5, :cond_7

    iget-object v6, v6, Lo0/p;->K:Ljava/lang/Object;

    check-cast v6, LK4/c;

    invoke-interface {v6, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LC1/i;

    move-object/from16 v23, v5

    :goto_5
    const/4 v5, 0x6

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Lr1/D;->b:Lo0/p;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    :cond_9
    const/4 v5, 0x0

    goto :goto_6

    :cond_a
    if-eqz v5, :cond_9

    iget-object v6, v6, Lo0/p;->K:Ljava/lang/Object;

    check-cast v6, LK4/c;

    invoke-interface {v6, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LC1/e;

    :goto_6
    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v6, 0x7

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_b

    check-cast v6, LC1/d;

    goto :goto_7

    :cond_b
    const/4 v6, 0x0

    :goto_7
    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/16 v8, 0x8

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v8, Lr1/D;->c:Lo0/p;

    invoke-static {v0, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    :cond_c
    const/16 v26, 0x0

    goto :goto_8

    :cond_d
    if-eqz v0, :cond_c

    iget-object v7, v8, Lo0/p;->K:Ljava/lang/Object;

    check-cast v7, LK4/c;

    invoke-interface {v7, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, LC1/s;

    move-object/from16 v26, v14

    :goto_8
    iget v0, v5, LC1/e;->a:I

    iget v5, v6, LC1/d;->a:I

    iget v2, v2, LC1/k;->a:I

    iget v3, v3, LC1/m;->a:I

    iget-wide v6, v4, LD1/o;->a:J

    move-object/from16 v16, v1

    move/from16 v17, v2

    move/from16 v18, v3

    move-wide/from16 v19, v6

    move/from16 v24, v0

    move/from16 v25, v5

    invoke-direct/range {v16 .. v26}, Lr1/t;-><init>(IIJLC1/q;Lr1/v;LC1/i;IILC1/s;)V

    return-object v1

    :pswitch_0
    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_e

    check-cast v1, Ljava/lang/String;

    goto :goto_9

    :cond_e
    const/4 v1, 0x0

    :goto_9
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Lr1/C;->i:Lo0/p;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    :cond_f
    const/4 v14, 0x0

    goto :goto_a

    :cond_10
    if-eqz v0, :cond_f

    iget-object v2, v2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, LK4/c;

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/K;

    :goto_a
    new-instance v0, Lr1/l;

    invoke-direct {v0, v1, v14}, Lr1/l;-><init>(Ljava/lang/String;Lr1/K;)V

    return-object v0

    :pswitch_1
    new-instance v1, Lr1/O;

    if-eqz v0, :cond_11

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    goto :goto_b

    :cond_11
    const/4 v14, 0x0

    :goto_b
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {v1, v14}, Lr1/O;-><init>(Ljava/lang/String;)V

    return-object v1

    :pswitch_2
    new-instance v1, Lr1/P;

    if-eqz v0, :cond_12

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    goto :goto_c

    :cond_12
    const/4 v14, 0x0

    :goto_c
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-direct {v1, v14}, Lr1/P;-><init>(Ljava/lang/String;)V

    return-object v1

    :pswitch_3
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_13

    check-cast v1, Lr1/i;

    goto :goto_d

    :cond_13
    const/4 v1, 0x0

    :goto_d
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_14

    check-cast v2, Ljava/lang/Integer;

    goto :goto_e

    :cond_14
    const/4 v2, 0x0

    :goto_e
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_15

    check-cast v3, Ljava/lang/Integer;

    goto :goto_f

    :cond_15
    const/4 v3, 0x0

    :goto_f
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_16

    check-cast v4, Ljava/lang/String;

    goto :goto_10

    :cond_16
    const/4 v4, 0x0

    :goto_10
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_1

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_4
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_17

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    goto :goto_11

    :cond_17
    const/4 v14, 0x0

    :goto_11
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    new-instance v1, Lr1/G;

    invoke-direct {v1, v14}, Lr1/G;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto/16 :goto_18

    :pswitch_5
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lr1/C;->f:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    :cond_18
    const/4 v14, 0x0

    goto :goto_12

    :cond_19
    if-eqz v0, :cond_18

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/l;

    :goto_12
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    invoke-direct {v0, v14, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto/16 :goto_18

    :pswitch_6
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lr1/C;->e:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    :cond_1a
    const/4 v14, 0x0

    goto :goto_13

    :cond_1b
    if-eqz v0, :cond_1a

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/m;

    :goto_13
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    invoke-direct {v0, v14, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto/16 :goto_18

    :pswitch_7
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lr1/C;->d:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1d

    :cond_1c
    const/4 v14, 0x0

    goto :goto_14

    :cond_1d
    if-eqz v0, :cond_1c

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/O;

    :goto_14
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    invoke-direct {v0, v14, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto/16 :goto_18

    :pswitch_8
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lr1/C;->c:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    :cond_1e
    const/4 v14, 0x0

    goto :goto_15

    :cond_1f
    if-eqz v0, :cond_1e

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/P;

    :goto_15
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    invoke-direct {v0, v14, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto :goto_18

    :pswitch_9
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lr1/C;->h:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_21

    :cond_20
    const/4 v14, 0x0

    goto :goto_16

    :cond_21
    if-eqz v0, :cond_20

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/E;

    :goto_16
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    invoke-direct {v0, v14, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    goto :goto_18

    :pswitch_a
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lr1/C;->g:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    :cond_22
    const/4 v14, 0x0

    goto :goto_17

    :cond_23
    if-eqz v0, :cond_22

    iget-object v1, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/t;

    :goto_17
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/e;

    invoke-direct {v0, v14, v2, v3, v4}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    :goto_18
    return-object v0

    :pswitch_b
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, LC1/i;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_24

    check-cast v2, LC1/f;

    goto :goto_19

    :cond_24
    const/4 v2, 0x0

    :goto_19
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_25

    check-cast v3, LC1/h;

    goto :goto_1a

    :cond_25
    const/4 v3, 0x0

    :goto_1a
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_26

    move-object v14, v0

    check-cast v14, LC1/g;

    goto :goto_1b

    :cond_26
    const/4 v14, 0x0

    :goto_1b
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v0, v2, LC1/f;->a:F

    iget v2, v3, LC1/h;->a:I

    invoke-direct {v1, v2, v0}, LC1/i;-><init>(IF)V

    return-object v1

    :pswitch_c
    new-instance v1, Ly1/a;

    const-string v2, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    sget-object v2, Ly1/c;->a:LB/d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v3

    const-string v4, "und"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "The language tag "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not well-formed. Locale is resolved to Undetermined. Note that underscore \'_\' is not a valid subtag delimiter and must be replaced with \'-\'."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Locale"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    invoke-direct {v1, v2}, Ly1/a;-><init>(Ljava/util/Locale;)V

    return-object v1

    :pswitch_d
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    :goto_1c
    if-ge v14, v2, :cond_2a

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lr1/C;->b:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    :cond_28
    const/4 v3, 0x0

    goto :goto_1d

    :cond_29
    if-eqz v3, :cond_28

    iget-object v4, v4, Lo0/p;->K:Ljava/lang/Object;

    check-cast v4, LK4/c;

    invoke-interface {v4, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    :goto_1d
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v14, v15

    goto :goto_1c

    :cond_2a
    return-object v1

    :pswitch_e
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    :goto_1e
    if-ge v14, v2, :cond_2d

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lr1/C;->t:Lo0/p;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2c

    :cond_2b
    const/4 v3, 0x0

    goto :goto_1f

    :cond_2c
    if-eqz v3, :cond_2b

    iget-object v4, v4, Lo0/p;->K:Ljava/lang/Object;

    check-cast v4, LK4/c;

    invoke-interface {v4, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly1/a;

    :goto_1f
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v14, v15

    goto :goto_1e

    :cond_2d
    new-instance v0, Ly1/b;

    invoke-direct {v0, v1}, Ly1/b;-><init>(Ljava/util/List;)V

    return-object v0

    :pswitch_f
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    new-instance v0, LN0/b;

    invoke-direct {v0, v4, v5}, LN0/b;-><init>(J)V

    goto :goto_22

    :cond_2e
    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2f

    check-cast v1, Ljava/lang/Float;

    goto :goto_20

    :cond_2f
    const/4 v1, 0x0

    :goto_20
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_30

    move-object v14, v0

    check-cast v14, Ljava/lang/Float;

    goto :goto_21

    :cond_30
    const/4 v14, 0x0

    :goto_21
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v3, v0

    shl-long v0, v1, v7

    const-wide v5, 0xffffffffL

    and-long v2, v3, v5

    or-long/2addr v0, v2

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    move-object v0, v2

    :goto_22
    return-object v0

    :pswitch_10
    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_31

    check-cast v1, Ljava/lang/String;

    goto :goto_23

    :cond_31
    const/4 v1, 0x0

    :goto_23
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Lr1/C;->i:Lo0/p;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    :cond_32
    const/4 v14, 0x0

    goto :goto_24

    :cond_33
    if-eqz v0, :cond_32

    iget-object v2, v2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, LK4/c;

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/K;

    :goto_24
    new-instance v0, Lr1/m;

    invoke-direct {v0, v1, v14}, Lr1/m;-><init>(Ljava/lang/String;Lr1/K;)V

    return-object v0

    :pswitch_11
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    sget-wide v0, LD1/o;->c:J

    new-instance v2, LD1/o;

    invoke-direct {v2, v0, v1}, LD1/o;-><init>(J)V

    goto :goto_27

    :cond_34
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_35

    check-cast v1, Ljava/lang/Float;

    goto :goto_25

    :cond_35
    const/4 v1, 0x0

    :goto_25
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_36

    move-object v14, v0

    check-cast v14, LD1/p;

    goto :goto_26

    :cond_36
    const/4 v14, 0x0

    :goto_26
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v2, v14, LD1/p;->a:J

    invoke-static {v2, v3, v1}, LO3/D;->c(JF)J

    move-result-wide v0

    new-instance v2, LD1/o;

    invoke-direct {v2, v0, v1}, LD1/o;-><init>(J)V

    :goto_27
    return-object v2

    :pswitch_12
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v7, LO0/O;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    sget v2, LO0/u;->h:I

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-eqz v1, :cond_37

    sget-object v3, Lr1/A;->I:Lr1/A;

    invoke-virtual {v3, v1}, Lr1/A;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/u;

    goto :goto_28

    :cond_37
    const/4 v1, 0x0

    :goto_28
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lr1/C;->r:Lr1/B;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-eqz v3, :cond_38

    iget-object v2, v4, Lr1/B;->J:LK4/c;

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LN0/b;

    goto :goto_29

    :cond_38
    const/4 v2, 0x0

    :goto_29
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_39

    move-object v14, v0

    check-cast v14, Ljava/lang/Float;

    goto :goto_2a

    :cond_39
    const/4 v14, 0x0

    :goto_2a
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v6

    iget-wide v4, v2, LN0/b;->a:J

    iget-wide v2, v1, LO0/u;->a:J

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, LO0/O;-><init>(JJF)V

    return-object v7

    :pswitch_13
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3a

    check-cast v1, Ljava/lang/Integer;

    goto :goto_2b

    :cond_3a
    const/4 v1, 0x0

    :goto_2b
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3b

    move-object v14, v0

    check-cast v14, Ljava/lang/Integer;

    goto :goto_2c

    :cond_3b
    const/4 v14, 0x0

    :goto_2c
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v1, v0}, Lr1/D;->b(II)J

    move-result-wide v0

    new-instance v2, Lr1/M;

    invoke-direct {v2, v0, v1}, Lr1/M;-><init>(J)V

    return-object v2

    :pswitch_14
    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    new-instance v1, LC1/a;

    invoke-direct {v1, v0}, LC1/a;-><init>(F)V

    return-object v1

    :pswitch_15
    new-instance v1, Lv1/y;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v1, v0}, Lv1/y;-><init>(I)V

    return-object v1

    :pswitch_16
    invoke-static {v0, v13}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, LC1/q;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, LD1/o;->b:[LD1/p;

    sget-object v3, Lr1/C;->q:Lr1/B;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    iget-object v3, v3, Lr1/B;->J:LK4/c;

    if-eqz v2, :cond_3c

    invoke-interface {v3, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/o;

    goto :goto_2d

    :cond_3c
    const/4 v2, 0x0

    :goto_2d
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-eqz v0, :cond_3d

    invoke-interface {v3, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, LD1/o;

    goto :goto_2e

    :cond_3d
    const/4 v14, 0x0

    :goto_2e
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v3, v14, LD1/o;->a:J

    iget-wide v5, v2, LD1/o;->a:J

    invoke-direct {v1, v5, v6, v3, v4}, LC1/q;-><init>(JJ)V

    return-object v1

    :pswitch_17
    const-string v1, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Float>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, LC1/p;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {v1, v2, v0}, LC1/p;-><init>(FF)V

    return-object v1

    :pswitch_18
    new-instance v1, LC1/l;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v1, v0}, LC1/l;-><init>(I)V

    return-object v1

    :pswitch_19
    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lr1/C;->a:Lo0/p;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    :cond_3e
    const/4 v1, 0x0

    goto :goto_2f

    :cond_3f
    if-eqz v1, :cond_3e

    iget-object v2, v2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, LK4/c;

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    :goto_2f
    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_40

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    goto :goto_30

    :cond_40
    const/4 v14, 0x0

    :goto_30
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/g;

    invoke-direct {v0, v1, v14}, Lr1/g;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-object v0

    :pswitch_1a
    invoke-static {v0, v12}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lr1/C;->h:Lo0/p;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    iget-object v2, v2, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, LK4/c;

    if-eqz v4, :cond_42

    :cond_41
    const/4 v1, 0x0

    goto :goto_31

    :cond_42
    if-eqz v1, :cond_41

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr1/E;

    :goto_31
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_44

    :cond_43
    const/4 v4, 0x0

    goto :goto_32

    :cond_44
    if-eqz v4, :cond_43

    invoke-interface {v2, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/E;

    :goto_32
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_46

    :cond_45
    const/4 v5, 0x0

    goto :goto_33

    :cond_46
    if-eqz v5, :cond_45

    invoke-interface {v2, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr1/E;

    :goto_33
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_48

    :cond_47
    const/4 v14, 0x0

    goto :goto_34

    :cond_48
    if-eqz v0, :cond_47

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lr1/E;

    :goto_34
    new-instance v0, Lr1/K;

    invoke-direct {v0, v1, v4, v5, v14}, Lr1/K;-><init>(Lr1/E;Lr1/E;Lr1/E;Lr1/E;)V

    return-object v0

    :pswitch_1b
    check-cast v0, Lr1/q;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lr1/q;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, Lr1/q;->c:I

    const/16 v2, 0x29

    invoke-static {v1, v0, v2}, LA/f;->n(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1c
    check-cast v0, Lr1/b;

    instance-of v0, v0, Lr1/t;

    xor-int/2addr v0, v15

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_1d
    check-cast v0, LR/o;

    iget v1, v0, LR/o;->a:F

    iget v0, v0, LR/o;->b:F

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v3, v0

    shl-long v0, v1, v7

    const-wide v5, 0xffffffffL

    and-long v2, v3, v5

    or-long/2addr v0, v2

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    return-object v2

    :pswitch_1e
    check-cast v0, LN0/b;

    iget-wide v1, v0, LN0/b;->a:J

    const-wide v10, 0x7fffffff7fffffffL

    and-long/2addr v10, v1

    cmp-long v3, v10, v4

    if-eqz v3, :cond_49

    new-instance v3, LR/o;

    shr-long/2addr v1, v7

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget-wide v4, v0, LN0/b;->a:J

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    long-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-direct {v3, v1, v0}, LR/o;-><init>(FF)V

    goto :goto_35

    :cond_49
    sget-object v3, Lq0/J;->a:LR/o;

    :goto_35
    return-object v3

    :pswitch_1f
    check-cast v0, Lw1/j;

    return-object v1

    :pswitch_20
    check-cast v0, Ljava/util/List;

    return-object v1

    :pswitch_21
    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2, v14}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_36
    if-ge v14, v3, :cond_4c

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/content/pm/ResolveInfo;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4a

    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v6, v5, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v6, :cond_4b

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    if-eqz v5, :cond_4a

    invoke-virtual {v0, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_4b

    :cond_4a
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4b
    add-int/2addr v14, v15

    goto :goto_36

    :cond_4c
    return-object v2

    :pswitch_22
    check-cast v0, Ljava/util/List;

    new-instance v1, Lf0/s0;

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4d

    sget-object v2, LV/v0;->I:LV/v0;

    goto :goto_37

    :cond_4d
    sget-object v2, LV/v0;->J:LV/v0;

    :goto_37
    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-direct {v1, v2, v0}, Lf0/s0;-><init>(LV/v0;F)V

    return-object v1

    :pswitch_23
    check-cast v0, Lq0/N;

    invoke-virtual {v0}, Lq0/N;->b()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_4e

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    new-instance v2, Lw1/e;

    iget-wide v3, v0, Lq0/N;->f:J

    sget v0, Lr1/M;->c:I

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v0, v3

    sub-int/2addr v1, v0

    invoke-direct {v2, v14, v1}, Lw1/e;-><init>(II)V

    move-object v14, v2

    goto :goto_38

    :cond_4e
    const/4 v14, 0x0

    :goto_38
    return-object v14

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method
