.class public final LG1/i;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LG1/w;Lg1/I;LG1/w;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LG1/i;->I:I

    .line 1
    iput-object p1, p0, LG1/i;->J:Ljava/lang/Object;

    iput-object p2, p0, LG1/i;->L:Ljava/lang/Object;

    iput-object p3, p0, LG1/i;->K:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public constructor <init>(LM0/v;LM0/m;LK4/c;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LG1/i;->I:I

    .line 2
    iput-object p1, p0, LG1/i;->J:Ljava/lang/Object;

    iput-object p2, p0, LG1/i;->K:Ljava/lang/Object;

    check-cast p3, Lkotlin/jvm/internal/l;

    iput-object p3, p0, LG1/i;->L:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 3
    iput p4, p0, LG1/i;->I:I

    iput-object p1, p0, LG1/i;->J:Ljava/lang/Object;

    iput-object p2, p0, LG1/i;->K:Ljava/lang/Object;

    iput-object p3, p0, LG1/i;->L:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    iget v0, v1, LG1/i;->I:I

    packed-switch v0, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    iget-object v0, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v0, Lx2/k;

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, LF0/v;

    invoke-virtual {v2, v0}, LF0/v;->add(Ljava/lang/Object;)Z

    new-instance v3, LE0/h;

    iget-object v4, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v4, Ly2/p;

    const/4 v5, 0x2

    invoke-direct {v3, v4, v0, v2, v5}, LE0/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-object v3

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, LQ0/d;

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, Lg1/K;

    iget-object v3, v2, Lg1/K;->J:Lg1/p;

    iget-object v4, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v4, Lg1/p;

    iput-object v4, v2, Lg1/K;->J:Lg1/p;

    :try_start_0
    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v4

    invoke-virtual {v4}, LB/d;->m()LD1/c;

    move-result-object v4

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v5

    invoke-virtual {v5}, LB/d;->r()LD1/m;

    move-result-object v5

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v6

    invoke-virtual {v6}, LB/d;->j()LO0/s;

    move-result-object v6

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v7

    invoke-virtual {v7}, LB/d;->s()J

    move-result-wide v7

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    iget-object v0, v0, LB/d;->K:Ljava/lang/Object;

    check-cast v0, LR0/c;

    iget-object v9, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v9, LK4/c;

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v10

    invoke-virtual {v10}, LB/d;->m()LD1/c;

    move-result-object v10

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v11

    invoke-virtual {v11}, LB/d;->r()LD1/m;

    move-result-object v11

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v12

    invoke-virtual {v12}, LB/d;->j()LO0/s;

    move-result-object v12

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v13

    invoke-virtual {v13}, LB/d;->s()J

    move-result-wide v13

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v15

    iget-object v15, v15, LB/d;->K:Ljava/lang/Object;

    check-cast v15, LR0/c;

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v1

    invoke-virtual {v1, v4}, LB/d;->D(LD1/c;)V

    invoke-virtual {v1, v5}, LB/d;->F(LD1/m;)V

    invoke-virtual {v1, v6}, LB/d;->C(LO0/s;)V

    invoke-virtual {v1, v7, v8}, LB/d;->G(J)V

    iput-object v0, v1, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v6}, LO0/s;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-interface {v9, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-interface {v6}, LO0/s;->b()V

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0, v10}, LB/d;->D(LD1/c;)V

    invoke-virtual {v0, v11}, LB/d;->F(LD1/m;)V

    invoke-virtual {v0, v12}, LB/d;->C(LO0/s;)V

    invoke-virtual {v0, v13, v14}, LB/d;->G(J)V

    iput-object v15, v0, LB/d;->K:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iput-object v3, v2, Lg1/K;->J:Lg1/p;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_3
    invoke-interface {v6}, LO0/s;->b()V

    invoke-virtual {v2}, Lg1/K;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0, v10}, LB/d;->D(LD1/c;)V

    invoke-virtual {v0, v11}, LB/d;->F(LD1/m;)V

    invoke-virtual {v0, v12}, LB/d;->C(LO0/s;)V

    invoke-virtual {v0, v13, v14}, LB/d;->G(J)V

    iput-object v15, v0, LB/d;->K:Ljava/lang/Object;

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    iput-object v3, v2, Lg1/K;->J:Lg1/p;

    throw v0

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    move-object/from16 v1, p0

    iget-object v0, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v0, Lb/D;

    iget-object v2, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v2, Landroidx/lifecycle/u;

    iget-object v3, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v3, Lc/l;

    invoke-virtual {v0, v2, v3}, Lb/D;->a(Landroidx/lifecycle/u;Lb/v;)V

    new-instance v0, LH1/b;

    const/16 v2, 0xc

    invoke-direct {v0, v2, v3}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_2
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    iget-object v0, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v0, Lb/D;

    iget-object v2, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v2, Landroidx/lifecycle/u;

    iget-object v3, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v3, Lc/e;

    invoke-virtual {v0, v2, v3}, Lb/D;->a(Landroidx/lifecycle/u;Lb/v;)V

    new-instance v0, LH1/b;

    const/16 v2, 0xb

    invoke-direct {v0, v2, v3}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v0

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    const/4 v0, 0x0

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, LK4/c;

    iget-object v3, v1, LG1/i;->K:Ljava/lang/Object;

    invoke-static {v2, v3, v0}, LZ4/a;->a(LK4/c;Ljava/lang/Object;LD2/c;)LD2/c;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v2, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v2, LB4/i;

    invoke-static {v2, v0}, LU4/y;->m(LB4/i;Ljava/lang/Throwable;)V

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, LQ/E;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v2, 0x0

    iget-object v3, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v3, LQ/P;

    iget-object v4, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v4, LQ/Q;

    if-eqz v0, :cond_4

    const/4 v5, 0x1

    if-eq v0, v5, :cond_3

    const/4 v5, 0x2

    if-ne v0, v5, :cond_2

    iget-object v0, v4, LQ/Q;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->d:LQ/X;

    if-eqz v0, :cond_1

    new-instance v2, LO0/T;

    iget-wide v3, v0, LQ/X;->b:J

    invoke-direct {v2, v3, v4}, LO0/T;-><init>(J)V

    goto :goto_1

    :cond_1
    iget-object v0, v3, LQ/P;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->d:LQ/X;

    if-eqz v0, :cond_6

    new-instance v2, LO0/T;

    iget-wide v3, v0, LQ/X;->b:J

    invoke-direct {v2, v3, v4}, LO0/T;-><init>(J)V

    goto :goto_1

    :cond_2
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_3
    iget-object v0, v1, LG1/i;->J:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, LO0/T;

    goto :goto_1

    :cond_4
    iget-object v0, v3, LQ/P;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->d:LQ/X;

    if-eqz v0, :cond_5

    new-instance v2, LO0/T;

    iget-wide v3, v0, LQ/X;->b:J

    invoke-direct {v2, v3, v4}, LO0/T;-><init>(J)V

    goto :goto_1

    :cond_5
    iget-object v0, v4, LQ/Q;->a:LQ/c0;

    iget-object v0, v0, LQ/c0;->d:LQ/X;

    if-eqz v0, :cond_6

    new-instance v2, LO0/T;

    iget-wide v3, v0, LQ/X;->b:J

    invoke-direct {v2, v3, v4}, LO0/T;-><init>(J)V

    :cond_6
    :goto_1
    if-eqz v2, :cond_7

    iget-wide v2, v2, LO0/T;->a:J

    goto :goto_2

    :cond_7
    sget-wide v2, LO0/T;->b:J

    :goto_2
    new-instance v0, LO0/T;

    invoke-direct {v0, v2, v3}, LO0/T;-><init>(J)V

    return-object v0

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, LO0/B;

    const/high16 v2, 0x3f800000    # 1.0f

    iget-object v3, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v3, LR/q0;

    if-eqz v3, :cond_8

    invoke-virtual {v3}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    goto :goto_3

    :cond_8
    move v3, v2

    :goto_3
    invoke-interface {v0, v3}, LO0/B;->f(F)V

    iget-object v3, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v3, LR/q0;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    goto :goto_4

    :cond_9
    move v4, v2

    :goto_4
    invoke-interface {v0, v4}, LO0/B;->s(F)V

    if-eqz v3, :cond_a

    invoke-virtual {v3}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    :cond_a
    invoke-interface {v0, v2}, LO0/B;->h(F)V

    iget-object v2, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v2, LR/q0;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, LR/q0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LO0/T;

    iget-wide v2, v2, LO0/T;->a:J

    goto :goto_5

    :cond_b
    sget-wide v2, LO0/T;->b:J

    :goto_5
    invoke-interface {v0, v2, v3}, LO0/B;->D(J)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    new-instance v0, LE0/h;

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, LF0/v;

    iget-object v3, v1, LG1/i;->K:Ljava/lang/Object;

    iget-object v4, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v4, LQ/q;

    const/4 v5, 0x1

    invoke-direct {v0, v2, v3, v4, v5}, LE0/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-object v0

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, LM0/v;

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, LM0/v;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v0, 0x0

    goto :goto_6

    :cond_c
    iget-object v2, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v2, LM0/m;

    iget-object v2, v2, LM0/m;->c:LM0/v;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/l;

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :goto_6
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Focus search landed at the root."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, Lg1/G0;

    move-object v2, v0

    check-cast v2, LK0/e;

    iget-object v3, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v3, LK0/e;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v3

    check-cast v3, Lh1/v;

    invoke-virtual {v3}, Lh1/v;->getDragAndDropManager()LK0/c;

    move-result-object v3

    check-cast v3, LK0/a;

    iget-object v3, v3, LK0/a;->b:LO/g;

    invoke-virtual {v3, v2}, LO/g;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    iget-object v3, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v3, Lh4/c;

    invoke-static {v3}, LO3/K2;->a(Lh4/c;)J

    move-result-wide v3

    invoke-static {v2, v3, v4}, LO3/J2;->a(LK0/e;J)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/u;

    iput-object v0, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object v0, Lg1/F0;->K:Lg1/F0;

    goto :goto_7

    :cond_e
    sget-object v0, Lg1/F0;->I:Lg1/F0;

    :goto_7
    return-object v0

    :pswitch_9
    move-object/from16 v0, p1

    check-cast v0, LK0/e;

    iget-boolean v2, v0, LH0/p;->V:Z

    if-nez v2, :cond_f

    sget-object v0, Lg1/F0;->J:Lg1/F0;

    goto :goto_b

    :cond_f
    iget-object v2, v0, LK0/e;->Y:LK0/e;

    if-nez v2, :cond_10

    goto :goto_8

    :cond_10
    const-string v2, "DragAndDropTarget self reference must be null at the start of a drag and drop session"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_8
    iget-object v2, v0, LK0/e;->W:LK4/c;

    if-eqz v2, :cond_11

    iget-object v3, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v3, Lh4/c;

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK0/e;

    goto :goto_9

    :cond_11
    const/4 v2, 0x0

    :goto_9
    iput-object v2, v0, LK0/e;->Y:LK0/e;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_12

    move v2, v4

    goto :goto_a

    :cond_12
    move v2, v3

    :goto_a
    if-eqz v2, :cond_13

    iget-object v5, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v5, LK0/e;

    invoke-static {v5}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v5

    check-cast v5, Lh1/v;

    invoke-virtual {v5}, Lh1/v;->getDragAndDropManager()LK0/c;

    move-result-object v5

    check-cast v5, LK0/a;

    iget-object v5, v5, LK0/a;->b:LO/g;

    invoke-virtual {v5, v0}, LO/g;->add(Ljava/lang/Object;)Z

    :cond_13
    iget-object v0, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/q;

    iget-boolean v5, v0, Lkotlin/jvm/internal/q;->I:Z

    if-nez v5, :cond_14

    if-eqz v2, :cond_15

    :cond_14
    move v3, v4

    :cond_15
    iput-boolean v3, v0, Lkotlin/jvm/internal/q;->I:Z

    sget-object v0, Lg1/F0;->I:Lg1/F0;

    :goto_b
    return-object v0

    :pswitch_a
    move-object/from16 v0, p1

    check-cast v0, LQ0/d;

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    iget-object v2, v1, LG1/i;->J:Ljava/lang/Object;

    check-cast v2, LG1/w;

    invoke-virtual {v2}, LG1/n;->getView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_18

    const/4 v3, 0x1

    iput-boolean v3, v2, LG1/n;->i0:Z

    iget-object v3, v1, LG1/i;->L:Ljava/lang/Object;

    check-cast v3, Lg1/I;

    iget-object v3, v3, Lg1/I;->U:Lh1/v;

    if-eqz v3, :cond_16

    goto :goto_c

    :cond_16
    const/4 v3, 0x0

    :goto_c
    if-eqz v3, :cond_17

    invoke-static {v0}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v0

    invoke-virtual {v3}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v1, LG1/i;->K:Ljava/lang/Object;

    check-cast v3, LG1/w;

    invoke-virtual {v3, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    :cond_17
    const/4 v0, 0x0

    iput-boolean v0, v2, LG1/n;->i0:Z

    :cond_18
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
