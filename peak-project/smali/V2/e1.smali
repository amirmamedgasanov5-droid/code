.class public final synthetic LV2/e1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LV2/P;

.field public final synthetic J:LU4/w;

.field public final synthetic K:Landroid/content/Context;

.field public final synthetic L:LL2/j;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/T0;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:LK4/c;

.field public final synthetic W:LR/c;

.field public final synthetic X:LK4/a;

.field public final synthetic Y:Lc/i;

.field public final synthetic Z:LK4/a;


# direct methods
.method public synthetic constructor <init>(LV2/P;LU4/w;Landroid/content/Context;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LK4/c;LR/c;LK4/a;Lc/i;LK4/a;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, LV2/e1;->I:LV2/P;

    move-object v1, p2

    iput-object v1, v0, LV2/e1;->J:LU4/w;

    move-object v1, p3

    iput-object v1, v0, LV2/e1;->K:Landroid/content/Context;

    move-object v1, p4

    iput-object v1, v0, LV2/e1;->L:LL2/j;

    move-object v1, p5

    iput-object v1, v0, LV2/e1;->M:Lv0/Y;

    move-object v1, p6

    iput-object v1, v0, LV2/e1;->N:Lv0/Y;

    move-object v1, p7

    iput-object v1, v0, LV2/e1;->O:Lv0/Y;

    move-object v1, p8

    iput-object v1, v0, LV2/e1;->P:Lv0/T0;

    move-object v1, p9

    iput-object v1, v0, LV2/e1;->Q:Lv0/Y;

    move-object v1, p10

    iput-object v1, v0, LV2/e1;->R:Lv0/Y;

    move-object v1, p11

    iput-object v1, v0, LV2/e1;->S:Lv0/Y;

    move-object v1, p12

    iput-object v1, v0, LV2/e1;->T:Lv0/Y;

    move-object v1, p13

    iput-object v1, v0, LV2/e1;->U:Lv0/Y;

    move-object/from16 v1, p14

    iput-object v1, v0, LV2/e1;->V:LK4/c;

    move-object/from16 v1, p15

    iput-object v1, v0, LV2/e1;->W:LR/c;

    move-object/from16 v1, p16

    iput-object v1, v0, LV2/e1;->X:LK4/a;

    move-object/from16 v1, p17

    iput-object v1, v0, LV2/e1;->Y:Lc/i;

    move-object/from16 v1, p18

    iput-object v1, v0, LV2/e1;->Z:LK4/a;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v11, p2

    check-cast v11, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    const/4 v12, 0x4

    const/4 v13, 0x2

    if-nez v3, :cond_1

    invoke-virtual {v11, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v12

    goto :goto_0

    :cond_0
    move v3, v13

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    const/4 v15, 0x0

    if-eq v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    move v3, v15

    :goto_1
    and-int/lit8 v4, v2, 0x1

    invoke-virtual {v11, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_d

    and-int/lit8 v2, v2, 0xe

    if-ne v2, v12, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    move v2, v15

    :goto_2
    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v10, Lv0/n;->a:Lv0/U;

    if-nez v2, :cond_4

    if-ne v3, v10, :cond_5

    :cond_4
    new-instance v3, LE0/e;

    const/16 v2, 0xf

    invoke-direct {v3, v2, v1}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v11, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v1, v3

    check-cast v1, LK4/c;

    sget-object v2, LV2/P;->I:LV2/P;

    iget-object v9, v0, LV2/e1;->I:LV2/P;

    if-eq v9, v2, :cond_7

    sget-object v2, LV2/P;->J:LV2/P;

    if-ne v9, v2, :cond_6

    goto :goto_3

    :cond_6
    move v2, v15

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v2, 0x1

    :goto_4
    const/16 v8, 0xdc

    const/4 v7, 0x0

    const/4 v6, 0x6

    invoke-static {v8, v15, v7, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    invoke-static {v3, v13}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v4

    sget-object v5, LR/y;->a:LR/u;

    const/16 v3, 0x104

    invoke-static {v3, v15, v5, v13}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v10, :cond_8

    new-instance v8, LV2/n;

    const/4 v14, 0x7

    invoke-direct {v8, v14}, LV2/n;-><init>(I)V

    invoke-virtual {v11, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v8, LK4/c;

    invoke-static {v8, v3}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v3

    const/16 v8, 0xc8

    invoke-static {v8, v15, v7, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v8

    invoke-static {v8, v13}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v8

    invoke-virtual {v3, v8}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v8

    new-instance v3, LV2/W0;

    iget-object v14, v0, LV2/e1;->S:Lv0/Y;

    iget-object v13, v0, LV2/e1;->J:LU4/w;

    iget-object v6, v0, LV2/e1;->K:Landroid/content/Context;

    iget-object v15, v0, LV2/e1;->L:LL2/j;

    iget-object v7, v0, LV2/e1;->M:Lv0/Y;

    iget-object v12, v0, LV2/e1;->N:Lv0/Y;

    move-object/from16 v31, v5

    iget-object v5, v0, LV2/e1;->O:Lv0/Y;

    move-object/from16 v32, v10

    iget-object v10, v0, LV2/e1;->P:Lv0/T0;

    move-object/from16 v33, v8

    iget-object v8, v0, LV2/e1;->Q:Lv0/Y;

    move-object/from16 v34, v4

    iget-object v4, v0, LV2/e1;->R:Lv0/Y;

    move/from16 v35, v2

    iget-object v2, v0, LV2/e1;->T:Lv0/Y;

    move-object/from16 v36, v11

    iget-object v11, v0, LV2/e1;->U:Lv0/Y;

    move-object/from16 v16, v3

    move-object/from16 v17, v1

    move-object/from16 v18, v9

    move-object/from16 v19, v13

    move-object/from16 v20, v6

    move-object/from16 v21, v15

    move-object/from16 v22, v7

    move-object/from16 v23, v12

    move-object/from16 v24, v5

    move-object/from16 v25, v10

    move-object/from16 v26, v8

    move-object/from16 v27, v4

    move-object/from16 v28, v14

    move-object/from16 v29, v2

    move-object/from16 v30, v11

    invoke-direct/range {v16 .. v30}, LV2/W0;-><init>(LK4/c;LV2/P;LU4/w;Landroid/content/Context;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v5, 0x550065b9

    move-object/from16 v12, v36

    invoke-static {v5, v3, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v7

    const/4 v3, 0x0

    const/4 v6, 0x0

    const v10, 0x30180

    const/16 v14, 0x12

    move-object/from16 v26, v2

    move/from16 v2, v35

    move-object/from16 v4, v34

    move-object/from16 v37, v31

    move-object/from16 v5, v33

    move-object/from16 v28, v8

    move-object v8, v12

    move-object/from16 v38, v9

    move v9, v10

    move-object/from16 v29, v11

    move-object/from16 v11, v32

    move v10, v14

    invoke-static/range {v2 .. v10}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    sget-object v2, LV2/P;->K:LV2/P;

    move-object/from16 v3, v38

    if-eq v3, v2, :cond_a

    sget-object v2, LV2/P;->L:LV2/P;

    if-eq v3, v2, :cond_a

    sget-object v2, LV2/P;->M:LV2/P;

    if-ne v3, v2, :cond_9

    goto :goto_5

    :cond_9
    const/4 v2, 0x0

    goto :goto_6

    :cond_a
    :goto_5
    const/4 v2, 0x1

    :goto_6
    const v4, 0x3f666666    # 0.9f

    const/high16 v5, 0x43be0000    # 380.0f

    const/4 v6, 0x4

    const/4 v7, 0x0

    invoke-static {v4, v5, v7, v6}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    invoke-virtual {v12}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v11, :cond_b

    new-instance v5, LV2/n;

    const/16 v6, 0x8

    invoke-direct {v5, v6}, LV2/n;-><init>(I)V

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v5, LK4/c;

    invoke-static {v4, v5}, LQ/K;->i(LR/i0;LK4/c;)LQ/P;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0xdc

    const/4 v8, 0x6

    invoke-static {v6, v5, v7, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    const/4 v9, 0x2

    invoke-static {v6, v9}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v6

    invoke-virtual {v4, v6}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v4

    const/16 v6, 0xf0

    move-object/from16 v10, v37

    invoke-static {v6, v5, v10, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    invoke-virtual {v12}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v11, :cond_c

    new-instance v5, LV2/n;

    const/16 v9, 0x9

    invoke-direct {v5, v9}, LV2/n;-><init>(I)V

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v5, LK4/c;

    invoke-static {v5, v6}, LQ/K;->k(LK4/c;LR/z;)LQ/Q;

    move-result-object v5

    const/16 v6, 0xb4

    const/4 v9, 0x0

    invoke-static {v6, v9, v7, v8}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v6, v7}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v6

    invoke-virtual {v5, v6}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v5

    new-instance v6, LV2/X0;

    iget-object v7, v0, LV2/e1;->Y:Lc/i;

    iget-object v8, v0, LV2/e1;->Z:LK4/a;

    iget-object v9, v0, LV2/e1;->V:LK4/c;

    iget-object v10, v0, LV2/e1;->W:LR/c;

    iget-object v11, v0, LV2/e1;->X:LK4/a;

    move-object/from16 v16, v6

    move-object/from16 v17, v3

    move-object/from16 v18, v1

    move-object/from16 v19, v9

    move-object/from16 v20, v15

    move-object/from16 v21, v13

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    invoke-direct/range {v16 .. v29}, LV2/X0;-><init>(LV2/P;LK4/c;LK4/c;LL2/j;LU4/w;LR/c;LK4/a;Lc/i;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v1, 0x5bdd5c30

    invoke-static {v1, v6, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v7

    const/4 v3, 0x0

    const/4 v6, 0x0

    const v9, 0x30180

    const/16 v10, 0x12

    move-object v8, v12

    invoke-static/range {v2 .. v10}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    goto :goto_7

    :cond_d
    move-object v12, v11

    invoke-virtual {v12}, Lv0/r;->U()V

    :goto_7
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
