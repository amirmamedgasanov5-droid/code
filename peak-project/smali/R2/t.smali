.class public final synthetic LR2/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LU4/w;

.field public final synthetic K:LK4/a;

.field public final synthetic L:Lv0/Y;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Ljava/lang/Object;

.field public final synthetic R:Ljava/lang/Object;

.field public final synthetic S:Ljava/lang/Object;

.field public final synthetic T:Ljava/lang/Object;

.field public final synthetic U:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/c;LK4/c;LL2/j;LU4/w;LR/c;LK4/a;Lc/i;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LR2/t;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/t;->P:Ljava/lang/Object;

    iput-object p2, p0, LR2/t;->Q:Ljava/lang/Object;

    iput-object p3, p0, LR2/t;->R:Ljava/lang/Object;

    iput-object p4, p0, LR2/t;->J:LU4/w;

    iput-object p5, p0, LR2/t;->S:Ljava/lang/Object;

    iput-object p6, p0, LR2/t;->K:LK4/a;

    iput-object p7, p0, LR2/t;->T:Ljava/lang/Object;

    iput-object p8, p0, LR2/t;->U:Ljava/lang/Object;

    iput-object p9, p0, LR2/t;->L:Lv0/Y;

    iput-object p10, p0, LR2/t;->M:Lv0/Y;

    iput-object p11, p0, LR2/t;->N:Lv0/Y;

    iput-object p12, p0, LR2/t;->O:Lv0/Y;

    return-void
.end method

.method public synthetic constructor <init>(LU4/w;Landroid/content/Context;Lv0/Y;LJ2/g;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LR2/t;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/t;->J:LU4/w;

    iput-object p2, p0, LR2/t;->P:Ljava/lang/Object;

    iput-object p3, p0, LR2/t;->L:Lv0/Y;

    iput-object p4, p0, LR2/t;->U:Ljava/lang/Object;

    iput-object p5, p0, LR2/t;->K:LK4/a;

    iput-object p6, p0, LR2/t;->M:Lv0/Y;

    iput-object p7, p0, LR2/t;->N:Lv0/Y;

    iput-object p8, p0, LR2/t;->O:Lv0/Y;

    iput-object p9, p0, LR2/t;->Q:Ljava/lang/Object;

    iput-object p10, p0, LR2/t;->R:Ljava/lang/Object;

    iput-object p11, p0, LR2/t;->S:Ljava/lang/Object;

    iput-object p12, p0, LR2/t;->T:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    iget v1, v0, LR2/t;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, LV2/P;

    move-object/from16 v15, p3

    check-cast v15, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedContent"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "p"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    iget-object v3, v0, LR2/t;->P:Ljava/lang/Object;

    check-cast v3, LK4/c;

    iget-object v4, v0, LR2/t;->R:Ljava/lang/Object;

    check-cast v4, LL2/j;

    iget-object v13, v0, LR2/t;->N:Lv0/Y;

    const/4 v5, 0x2

    const/4 v14, 0x0

    if-eq v1, v5, :cond_5

    const/4 v5, 0x4

    iget-object v6, v0, LR2/t;->U:Ljava/lang/Object;

    move-object v10, v6

    check-cast v10, LK4/a;

    if-eq v1, v5, :cond_2

    const v1, -0x63230f89

    invoke-virtual {v15, v1}, Lv0/r;->Z(I)V

    iget-object v1, v0, LR2/t;->O:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_0

    if-ne v6, v2, :cond_1

    :cond_0
    new-instance v6, LV2/Z0;

    const/4 v2, 0x1

    invoke-direct {v6, v4, v13, v2}, LV2/Z0;-><init>(LL2/j;Lv0/Y;I)V

    invoke-virtual {v15, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    move-object v9, v6

    check-cast v9, LK4/a;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v5, 0x0

    const-string v6, "retry"

    const-string v7, "type it in"

    const/4 v8, 0x0

    const v2, 0x36d80

    const/16 v16, 0x300

    move-object v4, v1

    move-object v13, v15

    move v1, v14

    move v14, v2

    move-object v2, v15

    move/from16 v15, v16

    invoke-static/range {v3 .. v15}, LV2/s1;->e(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZLv0/r;II)V

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto/16 :goto_0

    :cond_2
    move v1, v14

    const v4, -0x63234b5a

    invoke-virtual {v15, v4}, Lv0/r;->Z(I)V

    iget-object v4, v0, LR2/t;->T:Ljava/lang/Object;

    check-cast v4, Lc/i;

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_3

    if-ne v6, v2, :cond_4

    :cond_3
    new-instance v6, LA2/e;

    const/16 v2, 0xd

    invoke-direct {v6, v2, v4}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v15, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v9, v6

    check-cast v9, LK4/a;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v4, "camera access is off"

    const/4 v5, 0x0

    const-string v6, "allow"

    const-string v7, "type it in"

    const/4 v8, 0x0

    const v14, 0x36db0

    const/16 v2, 0x300

    move-object v13, v15

    move-object v0, v15

    move v15, v2

    invoke-static/range {v3 .. v15}, LV2/s1;->e(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZLv0/r;II)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_5
    move v1, v14

    move-object v0, v15

    const v5, -0x15112f8

    invoke-virtual {v0, v5}, Lv0/r;->Z(I)V

    move-object/from16 v0, p0

    iget-object v7, v0, LR2/t;->L:Lv0/Y;

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v14, v5

    check-cast v14, Ljava/lang/Float;

    iget-object v5, v0, LR2/t;->M:Lv0/Y;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v16, v5

    check-cast v16, Ljava/lang/String;

    iget-object v5, v0, LR2/t;->Q:Ljava/lang/Object;

    move-object v8, v5

    check-cast v8, LK4/c;

    invoke-virtual {v15, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v9, v0, LR2/t;->J:LU4/w;

    invoke-virtual {v15, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v6, v0, LR2/t;->S:Ljava/lang/Object;

    move-object v10, v6

    check-cast v10, LR/c;

    invoke-virtual {v15, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v11, v0, LR2/t;->K:LK4/a;

    invoke-virtual {v15, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_6

    if-ne v6, v2, :cond_7

    :cond_6
    new-instance v12, LE0/b;

    const/16 v17, 0x2

    move-object v5, v12

    move-object v6, v4

    move-object v1, v12

    move/from16 v12, v17

    invoke-direct/range {v5 .. v12}, LE0/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v15, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v6, v1

    :cond_7
    move-object v9, v6

    check-cast v9, LK4/a;

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_8

    if-ne v5, v2, :cond_9

    :cond_8
    new-instance v5, LV2/Z0;

    const/4 v1, 0x0

    invoke-direct {v5, v4, v13, v1}, LV2/Z0;-><init>(LL2/j;Lv0/Y;I)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object v10, v5

    check-cast v10, LK4/a;

    const/4 v8, 0x1

    const/4 v12, 0x0

    const-string v4, "is it correct?"

    const-string v6, "yes"

    const-string v7, "no"

    const v1, 0x36c30

    const/16 v2, 0x200

    move-object v5, v14

    move-object/from16 v11, v16

    move-object v13, v15

    move v14, v1

    move-object v1, v15

    move v15, v2

    invoke-static/range {v3 .. v15}, LV2/s1;->e(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZLv0/r;II)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    :goto_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ/l;

    move-object/from16 v2, p2

    check-cast v2, LR2/y;

    move-object/from16 v10, p3

    check-cast v10, Lv0/r;

    move-object/from16 v3, p4

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedContent"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "current"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    iget-object v3, v0, LR2/t;->O:Lv0/Y;

    iget-object v4, v0, LR2/t;->P:Ljava/lang/Object;

    check-cast v4, Landroid/content/Context;

    iget-object v5, v0, LR2/t;->L:Lv0/Y;

    iget-object v6, v0, LR2/t;->U:Ljava/lang/Object;

    check-cast v6, LJ2/g;

    iget-object v7, v0, LR2/t;->K:LK4/a;

    iget-object v8, v0, LR2/t;->M:Lv0/Y;

    iget-object v9, v0, LR2/t;->N:Lv0/Y;

    const/4 v15, 0x0

    if-eqz v1, :cond_1b

    const/4 v11, 0x1

    if-eq v1, v11, :cond_14

    const/4 v11, 0x2

    iget-object v12, v0, LR2/t;->Q:Ljava/lang/Object;

    move-object v14, v12

    check-cast v14, Lv0/Y;

    if-eq v1, v11, :cond_f

    const/4 v3, 0x3

    if-ne v1, v3, :cond_e

    const v1, -0xd3fa7b7

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    iget-object v1, v0, LR2/t;->R:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v10, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_a

    if-ne v12, v2, :cond_b

    :cond_a
    new-instance v12, LI2/h;

    const/16 v11, 0x8

    invoke-direct {v12, v1, v11}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object v13, v12

    check-cast v13, LK4/c;

    invoke-virtual {v10, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v10, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_d

    if-ne v12, v2, :cond_c

    goto :goto_1

    :cond_c
    move-object v6, v13

    move v7, v15

    goto :goto_2

    :cond_d
    :goto_1
    new-instance v2, LR2/s;

    move-object v11, v2

    move-object v12, v6

    move-object v6, v13

    move-object v13, v4

    move-object v4, v14

    move-object v14, v7

    move v7, v15

    move-object v15, v5

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    move-object/from16 v18, v4

    move-object/from16 v19, v1

    invoke-direct/range {v11 .. v19}, LR2/s;-><init>(LJ2/g;Landroid/content/Context;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v10, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v12, v2

    :goto_2
    check-cast v12, LK4/a;

    invoke-static {v3, v6, v12, v10, v7}, LR2/f;->c(ILK4/c;LK4/a;Lv0/r;I)V

    invoke-virtual {v10, v7}, Lv0/r;->p(Z)V

    goto/16 :goto_5

    :cond_e
    move v7, v15

    const v1, -0xd417c4f

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v10, v7}, Lv0/r;->p(Z)V

    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_f
    move-object v4, v14

    move v7, v15

    const v1, -0xd3fb2a8

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v10, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_10

    if-ne v6, v2, :cond_11

    :cond_10
    new-instance v6, LI2/h;

    const/4 v5, 0x7

    invoke-direct {v6, v4, v5}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v6, LK4/c;

    invoke-virtual {v10, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_12

    if-ne v5, v2, :cond_13

    :cond_12
    new-instance v5, LI2/f;

    const/4 v2, 0x5

    invoke-direct {v5, v3, v2}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v5, LK4/a;

    invoke-static {v1, v6, v5, v10, v7}, LR2/f;->a(ILK4/c;LK4/a;Lv0/r;I)V

    invoke-virtual {v10, v7}, Lv0/r;->p(Z)V

    goto/16 :goto_5

    :cond_14
    move v7, v15

    const v1, -0xd3fc32e

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v10, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_15

    if-ne v6, v2, :cond_16

    :cond_15
    new-instance v6, LI2/h;

    const/4 v5, 0x5

    invoke-direct {v6, v8, v5}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object v5, v6

    check-cast v5, LK4/c;

    invoke-virtual {v10, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_17

    if-ne v8, v2, :cond_18

    :cond_17
    new-instance v8, LI2/h;

    const/4 v6, 0x6

    invoke-direct {v8, v9, v6}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    move-object v6, v8

    check-cast v6, LK4/c;

    invoke-virtual {v10, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_19

    if-ne v9, v2, :cond_1a

    :cond_19
    new-instance v9, LI2/f;

    const/4 v2, 0x4

    invoke-direct {v9, v3, v2}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    move-object v2, v9

    check-cast v2, LK4/a;

    const/4 v9, 0x0

    move-object v3, v1

    move v1, v7

    move-object v7, v2

    move-object v8, v10

    invoke-static/range {v3 .. v9}, LR2/q;->b(Ljava/lang/String;Ljava/lang/String;LK4/c;LK4/c;LK4/a;Lv0/r;I)V

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto/16 :goto_5

    :cond_1b
    move v1, v15

    const v11, 0x65125d20

    invoke-virtual {v10, v11}, Lv0/r;->Z(I)V

    iget-object v11, v0, LR2/t;->S:Ljava/lang/Object;

    move-object v13, v11

    check-cast v13, Lv0/Y;

    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v22, v11

    check-cast v22, LR2/b;

    iget-object v12, v0, LR2/t;->J:LU4/w;

    invoke-virtual {v10, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    iget-object v15, v0, LR2/t;->T:Ljava/lang/Object;

    check-cast v15, Lv0/Y;

    if-nez v11, :cond_1d

    if-ne v14, v2, :cond_1c

    goto :goto_3

    :cond_1c
    move-object v4, v15

    goto :goto_4

    :cond_1d
    :goto_3
    new-instance v14, LR2/r;

    move-object v11, v14

    move-object v1, v14

    move-object v14, v4

    move-object v4, v15

    move-object v15, v6

    move-object/from16 v16, v5

    move-object/from16 v17, v7

    move-object/from16 v18, v4

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move-object/from16 v21, v3

    invoke-direct/range {v11 .. v21}, LR2/r;-><init>(LU4/w;Lv0/Y;Landroid/content/Context;LJ2/g;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v10, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v14, v1

    :goto_4
    move-object v1, v14

    check-cast v1, LK4/a;

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v2, :cond_1e

    new-instance v6, LI2/f;

    const/4 v7, 0x3

    invoke-direct {v6, v4, v7}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v6, LK4/a;

    invoke-virtual {v10, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v10, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v4, v7

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v4, :cond_1f

    if-ne v7, v2, :cond_20

    :cond_1f
    new-instance v7, LI2/e;

    const/4 v2, 0x3

    invoke-direct {v7, v5, v3, v2}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v10, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    move-object v2, v7

    check-cast v2, LK4/a;

    const/16 v8, 0x180

    move-object/from16 v3, v22

    move-object v4, v1

    move-object v5, v6

    move-object v6, v2

    move-object v7, v10

    invoke-static/range {v3 .. v8}, LR2/a;->b(LR2/b;LK4/a;LK4/a;LK4/a;Lv0/r;I)V

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
