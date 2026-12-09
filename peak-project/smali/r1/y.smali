.class public final synthetic Lr1/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lr1/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(LD1/e;)V
    .locals 0

    .line 2
    const/4 p1, 0x5

    iput p1, p0, Lr1/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p1

    const-string v1, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any>"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v5, p0

    iget v6, v5, Lr1/y;->I:I

    packed-switch v6, :pswitch_data_0

    invoke-static/range {p1 .. p1}, LA/f;->i(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    move-result-object v0

    throw v0

    :pswitch_0
    check-cast v0, Lg1/K;

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lg1/K;->c()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, LC1/s;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    check-cast v4, LC1/r;

    goto :goto_0

    :cond_0
    move-object v4, v3

    :goto_0
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v3, v0

    check-cast v3, Ljava/lang/Boolean;

    :cond_1
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v2, v4, LC1/r;->a:I

    invoke-direct {v1, v2, v0}, LC1/s;-><init>(IZ)V

    return-object v1

    :pswitch_2
    const-string v1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    new-instance v1, LC1/e;

    invoke-direct {v1, v0}, LC1/e;-><init>(I)V

    return-object v1

    :pswitch_3
    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2

    check-cast v1, Ljava/lang/Boolean;

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v3, v0

    check-cast v3, Lr1/k;

    :cond_3
    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v0, Lr1/v;

    invoke-direct {v0, v1}, Lr1/v;-><init>(Z)V

    return-object v0

    :pswitch_4
    const-string v1, "null cannot be cast to non-null type kotlin.collections.List<kotlin.Any?>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    new-instance v1, Lr1/E;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    sget v6, LO0/u;->h:I

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    sget-object v7, Lr1/A;->I:Lr1/A;

    if-eqz v4, :cond_4

    invoke-virtual {v7, v4}, Lr1/A;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LO0/u;

    goto :goto_2

    :cond_4
    move-object v4, v3

    :goto_2
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    sget-object v8, LD1/o;->b:[LD1/p;

    sget-object v8, Lr1/C;->q:Lr1/B;

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    iget-object v8, v8, Lr1/B;->J:LK4/c;

    if-eqz v2, :cond_5

    invoke-interface {v8, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/o;

    goto :goto_3

    :cond_5
    move-object v2, v3

    :goto_3
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v9, 0x2

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    sget-object v10, Lv1/y;->J:Lv1/y;

    sget-object v10, Lr1/C;->m:Lo0/p;

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    :cond_6
    move-object v11, v3

    goto :goto_4

    :cond_7
    if-eqz v9, :cond_6

    iget-object v10, v10, Lo0/p;->K:Ljava/lang/Object;

    check-cast v10, LK4/c;

    invoke-interface {v10, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lv1/y;

    move-object v11, v9

    :goto_4
    const/4 v9, 0x3

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_8

    check-cast v9, Lv1/u;

    move-object v12, v9

    goto :goto_5

    :cond_8
    move-object v12, v3

    :goto_5
    const/4 v9, 0x4

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_9

    check-cast v9, Lv1/v;

    move-object v13, v9

    goto :goto_6

    :cond_9
    move-object v13, v3

    :goto_6
    const/4 v9, 0x6

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_a

    check-cast v9, Ljava/lang/String;

    move-object v15, v9

    goto :goto_7

    :cond_a
    move-object v15, v3

    :goto_7
    const/4 v9, 0x7

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-eqz v9, :cond_b

    invoke-interface {v8, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LD1/o;

    goto :goto_8

    :cond_b
    move-object v8, v3

    :goto_8
    invoke-static {v8}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/16 v9, 0x8

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    sget-object v10, Lr1/C;->n:Lo0/p;

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d

    :cond_c
    move-object/from16 v18, v3

    goto :goto_9

    :cond_d
    if-eqz v9, :cond_c

    iget-object v10, v10, Lo0/p;->K:Ljava/lang/Object;

    check-cast v10, LK4/c;

    invoke-interface {v10, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LC1/a;

    move-object/from16 v18, v9

    :goto_9
    const/16 v9, 0x9

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    sget-object v10, Lr1/C;->k:Lo0/p;

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_f

    :cond_e
    move-object/from16 v19, v3

    goto :goto_a

    :cond_f
    if-eqz v9, :cond_e

    iget-object v10, v10, Lo0/p;->K:Ljava/lang/Object;

    check-cast v10, LK4/c;

    invoke-interface {v10, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LC1/p;

    move-object/from16 v19, v9

    :goto_a
    const/16 v9, 0xa

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    sget-object v10, Ly1/b;->K:Ly1/b;

    sget-object v10, Lr1/C;->s:Lo0/p;

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_11

    :cond_10
    move-object/from16 v20, v3

    goto :goto_b

    :cond_11
    if-eqz v9, :cond_10

    iget-object v10, v10, Lo0/p;->K:Ljava/lang/Object;

    check-cast v10, LK4/c;

    invoke-interface {v10, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ly1/b;

    move-object/from16 v20, v9

    :goto_b
    const/16 v9, 0xb

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-eqz v9, :cond_12

    invoke-virtual {v7, v9}, Lr1/A;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LO0/u;

    goto :goto_c

    :cond_12
    move-object v7, v3

    :goto_c
    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/16 v9, 0xc

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    sget-object v10, Lr1/C;->j:Lo0/p;

    invoke-static {v9, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_14

    :cond_13
    move-object/from16 v23, v3

    goto :goto_d

    :cond_14
    if-eqz v9, :cond_13

    iget-object v10, v10, Lo0/p;->K:Ljava/lang/Object;

    check-cast v10, LK4/c;

    invoke-interface {v10, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LC1/l;

    move-object/from16 v23, v9

    :goto_d
    const/16 v9, 0xd

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    sget-object v9, LO0/O;->d:LO0/O;

    sget-object v9, Lr1/C;->o:Lo0/p;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    :cond_15
    :goto_e
    move-object/from16 v24, v3

    goto :goto_f

    :cond_16
    if-eqz v0, :cond_15

    iget-object v3, v9, Lo0/p;->K:Ljava/lang/Object;

    check-cast v3, LK4/c;

    invoke-interface {v3, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, LO0/O;

    goto :goto_e

    :goto_f
    iget-wide v8, v8, LD1/o;->a:J

    move-wide/from16 v16, v8

    iget-wide v6, v7, LO0/u;->a:J

    move-wide/from16 v21, v6

    iget-wide v7, v4, LO0/u;->a:J

    iget-wide v9, v2, LD1/o;->a:J

    const/4 v14, 0x0

    const v25, 0xc020

    move-object v6, v1

    invoke-direct/range {v6 .. v25}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;I)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
