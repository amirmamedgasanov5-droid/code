.class public final synthetic LR2/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/a;LR2/b;LK4/a;LK4/a;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LR2/z;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/z;->J:Ljava/lang/Object;

    iput-object p2, p0, LR2/z;->M:Ljava/lang/Object;

    iput-object p3, p0, LR2/z;->K:Ljava/lang/Object;

    iput-object p4, p0, LR2/z;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LU4/w;LR/c;LK4/a;Ljava/util/List;)V
    .locals 1

    .line 2
    const/4 v0, 0x3

    iput v0, p0, LR2/z;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/z;->K:Ljava/lang/Object;

    iput-object p2, p0, LR2/z;->L:Ljava/lang/Object;

    iput-object p3, p0, LR2/z;->J:Ljava/lang/Object;

    iput-object p4, p0, LR2/z;->M:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LV2/A;LU4/w;LR/c;LK4/a;)V
    .locals 1

    .line 3
    const/4 v0, 0x4

    iput v0, p0, LR2/z;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/z;->K:Ljava/lang/Object;

    iput-object p2, p0, LR2/z;->L:Ljava/lang/Object;

    iput-object p3, p0, LR2/z;->M:Ljava/lang/Object;

    iput-object p4, p0, LR2/z;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LY2/i;LK4/a;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 4
    const/4 v0, 0x5

    iput v0, p0, LR2/z;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/z;->K:Ljava/lang/Object;

    iput-object p2, p0, LR2/z;->J:Ljava/lang/Object;

    iput-object p3, p0, LR2/z;->L:Ljava/lang/Object;

    iput-object p4, p0, LR2/z;->M:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;Lv0/Y;I)V
    .locals 0

    .line 5
    iput p5, p0, LR2/z;->I:I

    iput-object p1, p0, LR2/z;->J:Ljava/lang/Object;

    iput-object p2, p0, LR2/z;->K:Ljava/lang/Object;

    iput-object p3, p0, LR2/z;->L:Ljava/lang/Object;

    iput-object p4, p0, LR2/z;->M:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 53

    move-object/from16 v0, p0

    iget v1, v0, LR2/z;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v9, p2

    check-cast v9, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LR2/z;->K:Ljava/lang/Object;

    check-cast v1, LY2/i;

    invoke-virtual {v1}, LY2/i;->b()LY2/g;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    invoke-virtual {v1}, LY2/i;->b()LY2/g;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v5, v5, LY2/g;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v4

    if-ne v5, v4, :cond_1

    move v3, v4

    :cond_1
    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    iget-object v6, v0, LR2/z;->L:Ljava/lang/Object;

    check-cast v6, Lv0/Y;

    if-ne v4, v5, :cond_2

    new-instance v4, LI2/e;

    iget-object v7, v0, LR2/z;->M:Ljava/lang/Object;

    check-cast v7, Lv0/Y;

    const/16 v8, 0xa

    invoke-direct {v4, v6, v7, v8}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v9, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v4, LK4/a;

    iget-object v7, v0, LR2/z;->J:Ljava/lang/Object;

    check-cast v7, LK4/a;

    invoke-virtual {v9, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v8, :cond_3

    if-ne v10, v5, :cond_4

    :cond_3
    new-instance v10, LX2/B;

    const/4 v8, 0x2

    invoke-direct {v10, v7, v6, v8}, LX2/B;-><init>(LK4/a;Lv0/Y;I)V

    invoke-virtual {v9, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v7, v10

    check-cast v7, LK4/a;

    invoke-virtual {v9, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v8, :cond_5

    if-ne v10, v5, :cond_6

    :cond_5
    new-instance v10, LX2/N0;

    const/4 v8, 0x0

    invoke-direct {v10, v1, v6, v8}, LX2/N0;-><init>(LY2/i;Lv0/Y;I)V

    invoke-virtual {v9, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v8, v10

    check-cast v8, LK4/a;

    invoke-virtual {v9, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_7

    if-ne v11, v5, :cond_8

    :cond_7
    new-instance v11, LX2/N0;

    const/4 v10, 0x1

    invoke-direct {v11, v1, v6, v10}, LX2/N0;-><init>(LY2/i;Lv0/Y;I)V

    invoke-virtual {v9, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v1, v11

    check-cast v1, LK4/a;

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v5, :cond_9

    new-instance v10, LX2/M0;

    const/4 v5, 0x1

    invoke-direct {v10, v6, v5}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-virtual {v9, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v10, LK4/a;

    const v11, 0x180180

    move-object v5, v7

    move-object v6, v8

    move-object v7, v1

    move-object v8, v10

    move v10, v11

    invoke-static/range {v2 .. v10}, LX2/r1;->h(ZZLK4/a;LK4/a;LK4/a;LK4/a;LK4/a;Lv0/r;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_b

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/4 v3, 0x4

    goto :goto_1

    :cond_a
    const/4 v3, 0x2

    :goto_1
    or-int/2addr v2, v3

    :cond_b
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    const/4 v14, 0x0

    const/4 v13, 0x1

    if-eq v3, v4, :cond_c

    move v3, v13

    goto :goto_2

    :cond_c
    move v3, v14

    :goto_2
    and-int/2addr v2, v13

    invoke-virtual {v15, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_19

    iget-object v2, v1, LL2/f;->a:LY/q;

    invoke-interface {v2}, LY/q;->b()F

    move-result v2

    const-wide v3, 0x4044400000000000L    # 40.5

    double-to-float v3, v3

    sub-float/2addr v2, v3

    const/16 v3, 0x10

    int-to-float v3, v3

    sub-float/2addr v2, v3

    const/4 v3, 0x3

    int-to-float v4, v3

    div-float/2addr v2, v4

    iget-object v4, v0, LR2/z;->K:Ljava/lang/Object;

    move-object v12, v4

    check-cast v12, LV2/A;

    iget-object v4, v12, LV2/A;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    div-int/lit8 v6, v5, 0x3

    rem-int/lit8 v7, v5, 0x3

    if-nez v7, :cond_d

    move v7, v14

    goto :goto_3

    :cond_d
    move v7, v13

    :goto_3
    add-int/2addr v6, v7

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v6, v14

    :goto_4
    if-ltz v6, :cond_10

    if-ge v6, v5, :cond_10

    sub-int v8, v5, v6

    if-le v3, v8, :cond_e

    goto :goto_5

    :cond_e
    move v8, v3

    :goto_5
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v8}, Ljava/util/ArrayList;-><init>(I)V

    move v10, v14

    :goto_6
    if-ge v10, v8, :cond_f

    add-int v11, v10, v6

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_f
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x3

    goto :goto_4

    :cond_10
    sget-object v11, LH0/n;->a:LH0/n;

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/high16 v4, 0x43200000    # 160.0f

    iget v10, v1, LL2/f;->b:F

    add-float v9, v4, v10

    const/16 v4, 0x1b

    int-to-float v4, v4

    add-float/2addr v4, v9

    const/16 v5, 0x28

    int-to-float v5, v5

    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/b;->c(FF)LY/c0;

    move-result-object v4

    invoke-virtual {v15, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15, v2}, Lv0/r;->c(F)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-nez v5, :cond_11

    if-ne v6, v8, :cond_12

    :cond_11
    new-instance v6, LN2/d;

    const/4 v5, 0x2

    invoke-direct {v6, v7, v2, v5}, LN2/d;-><init>(Ljava/lang/Object;FI)V

    invoke-virtual {v15, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object/from16 v16, v6

    check-cast v16, LK4/c;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x6

    const/16 v22, 0x1fa

    move-object v2, v3

    move-object v3, v5

    move v5, v6

    move-object v6, v7

    move-object/from16 v7, v19

    move-object/from16 v27, v8

    move-object/from16 v8, v20

    move/from16 v28, v9

    move/from16 v9, v17

    move/from16 v29, v10

    move-object/from16 v10, v18

    move-object/from16 v30, v11

    move-object/from16 v11, v16

    move-object/from16 p1, v12

    move-object v12, v15

    move/from16 v13, v21

    move v0, v14

    move/from16 v14, v22

    invoke-static/range {v2 .. v14}, LO3/n4;->a(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;Lv0/r;II)V

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v4, v30

    invoke-static {v4, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    move/from16 v3, v28

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    sget-wide v5, LO2/a;->a:J

    sget-object v3, LO0/q;->a:LO0/L;

    invoke-static {v2, v5, v6, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v2, v15, v0}, LY/l;->a(LH0/q;Lv0/r;I)V

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v32, LO2/a;->i:J

    const/16 v2, 0x14

    int-to-float v5, v2

    const/high16 v2, 0x42c00000    # 96.0f

    add-float v14, v2, v29

    invoke-static {v4, v5, v14}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "awards"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move/from16 v28, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 p2, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object v0, v4

    move/from16 v34, v5

    move-wide/from16 v4, v32

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p1 .. p1}, LV2/A;->a()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move-object/from16 v4, p1

    iget-object v3, v4, LV2/A;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v4}, LV2/A;->b()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " earned \u00b7 "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " xp"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v22, LO2/b;->g:Lr1/N;

    sget-wide v4, LO2/a;->j:J

    const/16 v3, 0x22

    int-to-float v3, v3

    add-float v14, v28, v3

    const/16 v3, 0xc

    int-to-float v3, v3

    add-float/2addr v14, v3

    move/from16 v3, v34

    invoke-static {v0, v3, v14}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x180

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-virtual {v1, v0, v2}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/16 v2, 0x8

    int-to-float v2, v2

    const/16 v3, 0x2c

    int-to-float v3, v3

    add-float v3, v3, v29

    invoke-static {v1, v2, v3}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v1

    const/16 v2, 0x30

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v1

    sget-object v2, LL2/g;->J:LL2/g;

    const/4 v3, 0x0

    move-object/from16 v10, p0

    iget-object v4, v10, LR2/z;->L:Ljava/lang/Object;

    check-cast v4, LU4/w;

    move-object/from16 v11, p2

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    iget-object v6, v10, LR2/z;->M:Ljava/lang/Object;

    check-cast v6, LR/c;

    invoke-virtual {v11, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    iget-object v7, v10, LR2/z;->J:Ljava/lang/Object;

    check-cast v7, LK4/a;

    invoke-virtual {v11, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v5, v8

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v5, :cond_13

    move-object/from16 v5, v27

    if-ne v8, v5, :cond_14

    goto :goto_7

    :cond_13
    move-object/from16 v5, v27

    :goto_7
    new-instance v8, LV2/a;

    const/4 v9, 0x1

    invoke-direct {v8, v4, v6, v7, v9}, LV2/a;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {v11, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v8, LK4/a;

    const/4 v12, 0x1

    invoke-static {v1, v3, v2, v8, v12}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    invoke-static {v2, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v6, v11, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v11}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v11}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual {v11}, Lv0/r;->d0()V

    iget-boolean v8, v11, Lv0/r;->S:Z

    if-eqz v8, :cond_15

    invoke-virtual {v11, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_15
    invoke-virtual {v11}, Lv0/r;->n0()V

    :goto_8
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v2, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v6, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v11, Lv0/r;->S:Z

    if-nez v6, :cond_16

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_17

    :cond_16
    invoke-static {v4, v11, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v1, 0x7f070074

    invoke-static {v1, v11, v3}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v2

    sget-wide v6, LO0/u;->c:J

    const/16 v1, 0x18

    int-to-float v1, v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-virtual {v11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_18

    new-instance v1, LV2/n;

    const/4 v3, 0x2

    invoke-direct {v1, v3}, LV2/n;-><init>(I)V

    invoke-virtual {v11, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v1, LK4/c;

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    const/16 v8, 0xdb0

    const/4 v9, 0x0

    const-string v3, "close"

    move-wide v5, v6

    move-object v7, v11

    invoke-static/range {v2 .. v9}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v11, v12}, Lv0/r;->p(Z)V

    goto :goto_9

    :cond_19
    move-object v10, v0

    move-object v11, v15

    invoke-virtual {v11}, Lv0/r;->U()V

    :goto_9
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    move-object v10, v0

    move-object/from16 v0, p1

    check-cast v0, LL2/f;

    move-object/from16 v9, p2

    check-cast v9, Lv0/r;

    move-object/from16 v1, p3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "$this$FigmaFrame"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x6

    const/4 v3, 0x2

    if-nez v2, :cond_1b

    invoke-virtual {v9, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v2, 0x4

    goto :goto_a

    :cond_1a
    move v2, v3

    :goto_a
    or-int/2addr v1, v2

    :cond_1b
    and-int/lit8 v2, v1, 0x13

    const/16 v4, 0x12

    const/4 v8, 0x0

    const/4 v13, 0x1

    if-eq v2, v4, :cond_1c

    move v2, v13

    goto :goto_b

    :cond_1c
    move v2, v8

    :goto_b
    and-int/2addr v1, v13

    invoke-virtual {v9, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_2c

    const/16 v1, 0x60

    int-to-float v1, v1

    iget v14, v0, LL2/f;->b:F

    add-float/2addr v1, v14

    sget-object v15, LH0/n;->a:LH0/n;

    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-static {v9}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v4

    invoke-static {v2, v4}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v2

    const/16 v11, 0x14

    int-to-float v4, v11

    const/4 v12, 0x0

    invoke-static {v4, v12, v3, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    sget-object v7, LY/i;->c:LY/d;

    sget-object v6, LH0/c;->U:LH0/f;

    invoke-static {v7, v6, v9, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v9, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v9}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {v9}, Lv0/r;->d0()V

    iget-boolean v11, v9, Lv0/r;->S:Z

    if-eqz v11, :cond_1d

    invoke-virtual {v9, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_1d
    invoke-virtual {v9}, Lv0/r;->n0()V

    :goto_c
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v12, v9, Lv0/r;->S:Z

    if-nez v12, :cond_1e

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1f

    :cond_1e
    invoke-static {v4, v9, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1f
    sget-object v13, Lg1/j;->d:Lg1/h;

    invoke-static {v13, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v15, v1}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v9}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v32, LO2/b;->b:Lr1/N;

    sget-wide v36, LO2/a;->i:J

    const/4 v2, 0x0

    const-wide/16 v16, 0x0

    const/16 v12, 0x36

    const/16 v18, 0x2

    move-object v1, v15

    move-object/from16 v38, v3

    move-wide/from16 v3, v16

    move-object/from16 v39, v5

    move-object v5, v9

    move-object/from16 v40, v6

    move v6, v12

    move-object v12, v7

    move/from16 v7, v18

    invoke-static/range {v1 .. v7}, LO3/T2;->a(LH0/q;IJLv0/r;II)LH0/q;

    move-result-object v1

    move-object v6, v12

    const/4 v7, 0x0

    move-object v12, v1

    const/16 v30, 0x0

    const/16 v33, 0x186

    const-string v1, "about"

    move-object v5, v11

    const/16 v41, 0x14

    move-object v11, v1

    const-wide/16 v1, 0x0

    move-object v3, v15

    move-wide v15, v1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/high16 v34, 0x180000

    const v35, 0xfff8

    move-object v2, v13

    move/from16 v42, v14

    const/4 v4, 0x1

    move-wide/from16 v13, v36

    move-object/from16 v31, v32

    move-object/from16 v32, v9

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v1, 0x1b

    int-to-float v11, v1

    invoke-static {v3, v11}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v9}, LY/c;->d(LH0/q;Lv0/r;)V

    const/4 v12, 0x2

    const-wide/16 v13, 0x0

    const/16 v15, 0x36

    const/16 v16, 0x2

    move-object v1, v3

    move-object/from16 v43, v2

    move v2, v12

    move-object/from16 v44, v3

    move v12, v4

    move-wide v3, v13

    move-object v13, v5

    move-object v5, v9

    move-object v14, v6

    move v6, v15

    move v15, v7

    move/from16 v7, v16

    invoke-static/range {v1 .. v7}, LO3/T2;->a(LH0/q;IJLv0/r;II)LH0/q;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x18

    int-to-float v7, v2

    invoke-static {v7}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v2, LV2/g;->a:J

    sget-object v4, LO0/q;->a:LO0/L;

    invoke-static {v1, v2, v3, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/4 v2, 0x5

    int-to-float v2, v2

    invoke-static {v15, v2, v12, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v1

    move-object/from16 v3, v40

    const/4 v2, 0x0

    invoke-static {v14, v3, v9, v2}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v9, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {v9}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v9}, Lv0/r;->d0()V

    iget-boolean v5, v9, Lv0/r;->S:Z

    if-eqz v5, :cond_20

    invoke-virtual {v9, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_20
    invoke-virtual {v9}, Lv0/r;->n0()V

    :goto_d
    invoke-static {v13, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v3, v38

    invoke-static {v3, v4, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v9, Lv0/r;->S:Z

    if-nez v3, :cond_21

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_22

    :cond_21
    move-object/from16 v3, v39

    goto :goto_f

    :cond_22
    :goto_e
    move-object/from16 v2, v43

    goto :goto_10

    :goto_f
    invoke-static {v2, v9, v2, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_e

    :goto_10
    invoke-static {v2, v1, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v1, 0x11ee66c8

    invoke-virtual {v9, v1}, Lv0/r;->Z(I)V

    iget-object v1, v10, LR2/z;->M:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx4/f;

    iget-object v3, v2, Lx4/f;->I:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Lx4/f;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {v3, v2, v9, v4}, LV2/g;->a(Ljava/lang/String;Ljava/lang/String;Lv0/r;I)V

    goto :goto_11

    :cond_23
    const/4 v4, 0x0

    invoke-virtual {v9, v4}, Lv0/r;->p(Z)V

    invoke-virtual {v9, v12}, Lv0/r;->p(Z)V

    move-object/from16 v8, v44

    invoke-static {v8, v11}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v9}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v31, LO2/b;->g:Lr1/N;

    sget-wide v13, LO2/a;->j:J

    const/4 v2, 0x4

    const-wide/16 v3, 0x0

    const/16 v6, 0x36

    const/4 v11, 0x2

    move-object v1, v8

    move-object v5, v9

    move v15, v7

    move v7, v11

    invoke-static/range {v1 .. v7}, LO3/T2;->a(LH0/q;IJLv0/r;II)LH0/q;

    move-result-object v1

    move v7, v12

    move-object v12, v1

    const/16 v30, 0x0

    const/16 v33, 0x186

    const-string v11, "design and ux"

    const-wide/16 v1, 0x0

    move v6, v15

    move-wide v15, v1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/high16 v34, 0x180000

    const v35, 0xfff8

    move-object/from16 v32, v9

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v1, 0xc

    int-to-float v1, v1

    invoke-static {v8, v1}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v9}, LY/c;->d(LH0/q;Lv0/r;)V

    const v1, 0x5b8fbb17

    invoke-virtual {v9, v1}, Lv0/r;->Z(I)V

    sget-object v1, LV2/g;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v36

    const/4 v1, 0x0

    :goto_12
    invoke-interface/range {v36 .. v36}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface/range {v36 .. v36}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v37, v1, 0x1

    if-ltz v1, :cond_24

    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    const/16 v2, 0xd

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v15

    invoke-static/range {v41 .. v41}, LO3/D;->b(I)J

    move-result-wide v24

    sget-wide v13, LO2/a;->j:J

    add-int/lit8 v2, v1, 0x5

    const/4 v12, 0x6

    const/16 v17, 0x2

    const-wide/16 v3, 0x0

    move-object v1, v8

    move-object v5, v9

    move/from16 v45, v6

    move v6, v12

    move v12, v7

    move/from16 v7, v17

    invoke-static/range {v1 .. v7}, LO3/T2;->a(LH0/q;IJLv0/r;II)LH0/q;

    move-result-object v1

    move v7, v12

    move-object v12, v1

    const/16 v31, 0x0

    const/16 v33, 0xd80

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v34, 0xd86

    const v35, 0x1cbf0

    move-object/from16 v32, v9

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move/from16 v1, v37

    move/from16 v6, v45

    goto :goto_12

    :cond_24
    invoke-static {}, LP3/v5;->j()V

    const/4 v0, 0x0

    throw v0

    :cond_25
    move/from16 v45, v6

    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Lv0/r;->p(Z)V

    const/16 v1, 0x3c

    int-to-float v1, v1

    invoke-static {v8, v1}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v9}, LY/c;->d(LH0/q;Lv0/r;)V

    invoke-virtual {v9, v7}, Lv0/r;->p(Z)V

    sget-object v1, LH0/c;->I:LH0/h;

    invoke-virtual {v0, v8, v1}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v0

    const/16 v1, 0x8

    int-to-float v1, v1

    const/16 v2, 0x2c

    int-to-float v2, v2

    add-float v2, v2, v42

    invoke-static {v0, v1, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v0

    const/16 v1, 0x30

    int-to-float v1, v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    sget-object v1, LL2/g;->J:LL2/g;

    iget-object v2, v10, LR2/z;->K:Ljava/lang/Object;

    check-cast v2, LU4/w;

    invoke-virtual {v9, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    iget-object v4, v10, LR2/z;->L:Ljava/lang/Object;

    check-cast v4, LR/c;

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v3, v5

    iget-object v5, v10, LR2/z;->J:Ljava/lang/Object;

    check-cast v5, LK4/a;

    invoke-virtual {v9, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v3, v6

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_26

    if-ne v6, v11, :cond_27

    :cond_26
    new-instance v6, LV2/a;

    const/4 v3, 0x0

    invoke-direct {v6, v2, v4, v5, v3}, LV2/a;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {v9, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_27
    check-cast v6, LK4/a;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v6, v7}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    invoke-static {v1, v2}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v2, v9, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {v9}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lg1/j;->b:Lg1/i;

    invoke-virtual {v9}, Lv0/r;->d0()V

    iget-boolean v5, v9, Lv0/r;->S:Z

    if-eqz v5, :cond_28

    invoke-virtual {v9, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_13

    :cond_28
    invoke-virtual {v9}, Lv0/r;->n0()V

    :goto_13
    sget-object v4, Lg1/j;->f:Lg1/h;

    invoke-static {v4, v1, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v9, Lv0/r;->S:Z

    if-nez v3, :cond_29

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    :cond_29
    invoke-static {v2, v9, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2a
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v0, 0x7f070074

    const/4 v1, 0x0

    invoke-static {v0, v9, v1}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v1

    sget-wide v4, LO0/u;->c:J

    move/from16 v0, v45

    invoke-static {v8, v0}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v11, :cond_2b

    new-instance v2, LR/F0;

    const/16 v3, 0x1b

    invoke-direct {v2, v3}, LR/F0;-><init>(I)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2b
    check-cast v2, LK4/c;

    invoke-static {v0, v2}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    const/16 v0, 0xdb0

    const/4 v8, 0x0

    const-string v2, "close"

    move-object v6, v9

    move v11, v7

    move v7, v0

    invoke-static/range {v1 .. v8}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v9, v11}, Lv0/r;->p(Z)V

    goto :goto_14

    :cond_2c
    invoke-virtual {v9}, Lv0/r;->U()V

    :goto_14
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    move-object v10, v0

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    move-object/from16 v1, p3

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const-string v1, "exercise"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v10, LR2/z;->K:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, LT2/b;

    new-instance v8, LT2/b;

    if-eqz v7, :cond_2d

    iget-wide v4, v7, LT2/b;->a:J

    goto :goto_15

    :cond_2d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    :goto_15
    move-object v1, v8

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, LT2/b;-><init>(FFJLjava/lang/String;)V

    iget-object v1, v10, LR2/z;->L:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2e
    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, LT2/b;

    if-eqz v7, :cond_2f

    iget-wide v11, v5, LT2/b;->a:J

    iget-wide v13, v7, LT2/b;->a:J

    cmp-long v6, v11, v13

    if-nez v6, :cond_2f

    goto :goto_16

    :cond_2f
    iget-object v5, v5, LT2/b;->b:Ljava/lang/String;

    const/4 v6, 0x1

    invoke-static {v5, v0, v6}, LS4/q;->e(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_2e

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_30
    invoke-static {v3, v8}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iget-object v1, v10, LR2/z;->J:Ljava/lang/Object;

    check-cast v1, LT2/t;

    invoke-virtual {v1, v0}, LT2/t;->b(Ljava/util/List;)V

    iget-object v0, v10, LR2/z;->M:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    move-object v10, v0

    move-object/from16 v0, p1

    check-cast v0, LY/N;

    move-object/from16 v7, p2

    check-cast v7, Lv0/r;

    move-object/from16 v1, p3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "$this$FlowRow"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v0, v1, 0x11

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/16 v15, 0x10

    if-eq v0, v15, :cond_31

    move v0, v8

    goto :goto_17

    :cond_31
    move v0, v9

    :goto_17
    and-int/2addr v1, v8

    invoke-virtual {v7, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, v10, LR2/z;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v10, LR2/z;->L:Ljava/lang/Object;

    move-object/from16 v20, v2

    check-cast v20, Lv0/Y;

    invoke-interface/range {v20 .. v20}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v8}, LS4/q;->e(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_32

    sget-wide v1, LO2/a;->g:J

    goto :goto_19

    :cond_32
    sget-wide v1, LT2/s;->b:J

    :goto_19
    const/16 v13, 0xc8

    const/4 v14, 0x0

    const/4 v6, 0x6

    invoke-static {v13, v9, v14, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    const/16 v16, 0x1b0

    const-string v4, "chipBg"

    move-object v5, v7

    move v15, v6

    move/from16 v6, v16

    invoke-static/range {v1 .. v6}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v16

    if-eqz v12, :cond_33

    sget-wide v1, LO0/u;->b:J

    goto :goto_1a

    :cond_33
    sget-wide v1, LO0/u;->c:J

    :goto_1a
    invoke-static {v13, v9, v14, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    const/16 v6, 0x1b0

    const-string v4, "chipFg"

    move-object v5, v7

    invoke-static/range {v1 .. v6}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    const/16 v2, 0xe

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v2

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/u;

    iget-wide v13, v1, LO0/u;->a:J

    sget-object v1, LH0/n;->a:LH0/n;

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v4

    invoke-static {v1, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    invoke-interface/range {v16 .. v16}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LO0/u;

    iget-wide v4, v4, LO0/u;->a:J

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v1, v4, v5, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v4, LL2/g;->J:LL2/g;

    invoke-virtual {v7, v12}, Lv0/r;->g(Z)Z

    move-result v5

    invoke-virtual {v7, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v6, v10, LR2/z;->K:Ljava/lang/Object;

    check-cast v6, LT2/L;

    invoke-virtual {v7, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v5, v15

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v5, :cond_34

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v15, v5, :cond_35

    :cond_34
    new-instance v15, LT2/e;

    iget-object v5, v10, LR2/z;->M:Ljava/lang/Object;

    move-object/from16 v21, v5

    check-cast v21, Lv0/c0;

    move-object/from16 v16, v15

    move/from16 v17, v12

    move-object/from16 v18, v11

    move-object/from16 v19, v6

    invoke-direct/range {v16 .. v21}, LT2/e;-><init>(ZLjava/lang/String;LT2/L;Lv0/Y;Lv0/c0;)V

    invoke-virtual {v7, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_35
    check-cast v15, LK4/a;

    invoke-static {v1, v9, v4, v15, v8}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    const/16 v4, 0x10

    int-to-float v5, v4

    const/16 v6, 0xa

    int-to-float v6, v6

    invoke-static {v1, v5, v6}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v12

    const/16 v31, 0x0

    const/16 v33, 0xc00

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v34, 0xc00

    const v35, 0x1dff0

    move v1, v4

    move-wide v15, v2

    move-object/from16 v32, v7

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move v15, v1

    goto/16 :goto_18

    :cond_36
    invoke-virtual {v7}, Lv0/r;->U()V

    :cond_37
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_4
    move-object v10, v0

    move-object/from16 v0, p1

    check-cast v0, LL2/f;

    move-object/from16 v1, p2

    check-cast v1, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_39

    invoke-virtual {v1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    const/4 v3, 0x4

    goto :goto_1b

    :cond_38
    const/4 v3, 0x2

    :goto_1b
    or-int/2addr v2, v3

    :cond_39
    and-int/lit8 v3, v2, 0x13

    const/16 v6, 0x12

    const/4 v7, 0x1

    if-eq v3, v6, :cond_3a

    move v3, v7

    goto :goto_1c

    :cond_3a
    const/4 v3, 0x0

    :goto_1c
    and-int/2addr v2, v7

    invoke-virtual {v1, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-static {v1}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v2

    sget-object v3, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v1, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LD1/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v8, Lv0/n;->a:Lv0/U;

    const/4 v9, 0x0

    if-ne v6, v8, :cond_3b

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v6

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3b
    check-cast v6, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_3c

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v11

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3c
    move-object v15, v11

    check-cast v15, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_3d

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v11

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3d
    move-object v13, v11

    check-cast v13, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_3e

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v11

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3e
    move-object v14, v11

    check-cast v14, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_3f

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v11

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3f
    move-object v12, v11

    check-cast v12, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_40

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v11

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_40
    check-cast v11, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v8, :cond_41

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v4

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_41
    check-cast v4, LR/c;

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_42

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5}, LR/d;->a(F)LR/c;

    move-result-object v5

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_42
    check-cast v5, LR/c;

    iget-object v7, v10, LR2/z;->J:Ljava/lang/Object;

    check-cast v7, LK4/a;

    invoke-static {v7, v1}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v7

    iget-object v9, v10, LR2/z;->M:Ljava/lang/Object;

    check-cast v9, LR2/b;

    move-object/from16 v16, v15

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v15

    invoke-virtual {v1, v15}, Lv0/r;->d(I)Z

    move-result v15

    invoke-virtual {v1, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    invoke-virtual {v1, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v15, v15, v17

    move-object/from16 v17, v11

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v15, :cond_44

    if-ne v11, v8, :cond_43

    goto :goto_1d

    :cond_43
    move-object/from16 v40, v3

    move-object/from16 v38, v12

    move-object/from16 v39, v14

    move-object/from16 v3, v16

    move-object/from16 v37, v17

    goto :goto_1e

    :cond_44
    :goto_1d
    new-instance v15, LR2/E;

    const/16 v22, 0x0

    move-object/from16 v37, v17

    move-object v11, v15

    move-object/from16 v38, v12

    move-object v12, v9

    move-object/from16 v39, v14

    move-object/from16 v40, v3

    move-object v10, v15

    move-object/from16 v3, v16

    move-object v15, v4

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v2

    move-object/from16 v19, v38

    move-object/from16 v20, v37

    move-object/from16 v21, v7

    invoke-direct/range {v11 .. v22}, LR2/E;-><init>(LR2/b;LR/c;LR/c;LR/c;LR/c;LR/c;LL2/j;LR/c;LR/c;Lv0/Y;LB4/d;)V

    invoke-virtual {v1, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v11, v10

    :goto_1e
    check-cast v11, LK4/e;

    invoke-static {v11, v9, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, LR2/b;->J:LR2/b;

    if-ne v9, v2, :cond_45

    const/4 v2, 0x1

    goto :goto_1f

    :cond_45
    const/4 v2, 0x0

    :goto_1f
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    invoke-virtual {v1, v7}, Lv0/r;->d(I)Z

    move-result v7

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v7, v10

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    const/4 v13, 0x0

    if-nez v7, :cond_46

    if-ne v10, v8, :cond_47

    :cond_46
    new-instance v10, LR2/F;

    invoke-direct {v10, v9, v3, v13}, LR2/F;-><init>(LR2/b;LR/c;LB4/d;)V

    invoke-virtual {v1, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_47
    check-cast v10, LK4/e;

    invoke-static {v10, v2, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v31, LO2/b;->o:Lr1/N;

    sget-wide v41, LO2/a;->i:J

    sget-object v2, LH0/n;->a:LH0/n;

    sget-object v7, LH0/c;->J:LH0/h;

    invoke-virtual {v0, v2, v7}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v10

    const/16 v11, 0x182

    int-to-float v11, v11

    iget v14, v0, LL2/f;->b:F

    add-float/2addr v11, v14

    const/4 v12, 0x1

    const/4 v15, 0x0

    invoke-static {v15, v11, v12, v10}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v10

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static {v10, v12, v15, v11}, LO3/R2;->b(LH0/q;IFI)LH0/q;

    move-result-object v10

    move-object v12, v10

    const/16 v30, 0x0

    const/16 v33, 0x6

    const-string v10, "Peak"

    move v15, v11

    move-object v11, v10

    const-wide/16 v16, 0x0

    move v10, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v34, 0x0

    const v35, 0xfff8

    move/from16 v43, v14

    move-wide/from16 v13, v41

    move-object/from16 v32, v1

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v31, LO2/b;->p:Lr1/N;

    sget-wide v44, LO2/a;->j:J

    invoke-virtual {v0, v2, v7}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v11

    const/16 v12, 0x1a0

    int-to-float v12, v12

    add-float v12, v12, v43

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-static {v14, v12, v13, v11}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v11

    const/16 v12, 0x10f

    int-to-float v12, v12

    invoke-static {v11, v12}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v11

    const/16 v12, 0x46

    const/4 v13, 0x2

    invoke-static {v11, v12, v14, v13}, LO3/R2;->b(LH0/q;IFI)LH0/q;

    move-result-object v12

    new-instance v13, LC1/k;

    invoke-direct {v13, v10}, LC1/k;-><init>(I)V

    const/16 v30, 0x0

    const/16 v33, 0x6

    const-string v11, "Log every workout. Track your progress."

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v34, 0x0

    const v35, 0xfdf8

    move-object/from16 v23, v13

    move-wide/from16 v13, v44

    move-object/from16 v32, v1

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v11, 0x1e1

    int-to-float v11, v11

    add-float v14, v11, v43

    sget-object v11, LR2/b;->L:LR2/b;

    if-ne v9, v11, :cond_48

    sget-wide v11, LO2/a;->d:J

    :goto_20
    move-wide v12, v11

    goto :goto_21

    :cond_48
    sget-wide v11, LO2/a;->g:J

    goto :goto_20

    :goto_21
    sget-wide v10, LO2/a;->b:J

    move-wide v15, v12

    sget-wide v12, LO2/a;->g:J

    move-object/from16 v47, v3

    move-object/from16 v46, v4

    sget-wide v3, LO2/a;->h:J

    move-wide/from16 v17, v15

    invoke-virtual {v0, v2, v7}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v15

    move-object/from16 v48, v0

    move-object/from16 v49, v7

    const/4 v0, 0x1

    const/4 v7, 0x0

    invoke-static {v7, v14, v0, v15}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v15

    move-object/from16 v0, v37

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v1, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v7, v7, v16

    move/from16 v16, v14

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v7, :cond_49

    if-ne v14, v8, :cond_4a

    :cond_49
    new-instance v14, LL2/n;

    const/16 v7, 0x9

    invoke-direct {v14, v0, v7, v5}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4a
    check-cast v14, LK4/c;

    invoke-static {v15, v14}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    const/16 v5, 0x8c

    const/4 v7, 0x2

    const/4 v14, 0x0

    invoke-static {v0, v5, v14, v7}, LO3/R2;->b(LH0/q;IFI)LH0/q;

    move-result-object v0

    sget-object v5, LR2/b;->I:LR2/b;

    if-ne v9, v5, :cond_4b

    const/4 v14, 0x1

    :goto_22
    move-object/from16 v15, p0

    move-object/from16 v37, v5

    goto :goto_23

    :cond_4b
    const/4 v14, 0x0

    goto :goto_22

    :goto_23
    iget-object v5, v15, LR2/z;->K:Ljava/lang/Object;

    check-cast v5, LK4/a;

    move-object/from16 v50, v9

    const/4 v9, 0x0

    invoke-static {v0, v14, v9, v5, v7}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v0

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    move-object/from16 v7, v40

    invoke-virtual {v1, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v5, v14

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v5, :cond_4c

    if-ne v14, v8, :cond_4d

    :cond_4c
    new-instance v14, LA1/a;

    const/4 v5, 0x3

    invoke-direct {v14, v6, v5, v7}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4d
    check-cast v14, LK4/f;

    invoke-static {v0, v14}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object v0

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v1, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v5, v14

    invoke-virtual {v1, v10, v11}, Lv0/r;->e(J)Z

    move-result v14

    or-int/2addr v5, v14

    invoke-virtual {v1, v12, v13}, Lv0/r;->e(J)Z

    move-result v14

    or-int/2addr v5, v14

    move-object/from16 v14, v46

    invoke-virtual {v1, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    or-int v5, v5, v19

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v5, :cond_4f

    if-ne v9, v8, :cond_4e

    goto :goto_24

    :cond_4e
    move-wide/from16 v51, v3

    move-object v7, v14

    move-object v5, v15

    move/from16 v10, v16

    move-wide/from16 v3, v17

    goto :goto_25

    :cond_4f
    :goto_24
    new-instance v9, LR2/A;

    move-wide/from16 v19, v10

    move-object v11, v9

    move-wide/from16 v51, v3

    move-wide/from16 v3, v17

    move-wide/from16 v17, v12

    move-object v12, v6

    move-object v13, v7

    move-object v7, v14

    move-object v5, v15

    move/from16 v10, v16

    move-wide/from16 v14, v19

    move-wide/from16 v16, v17

    move-object/from16 v18, v7

    invoke-direct/range {v11 .. v18}, LR2/A;-><init>(LR/c;LD1/c;JJLR/c;)V

    invoke-virtual {v1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_25
    check-cast v9, LK4/c;

    invoke-static {v0, v9}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    sget-object v9, LH0/c;->M:LH0/h;

    const/4 v11, 0x0

    invoke-static {v9, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v9

    iget-wide v11, v1, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v0, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v14, v1, Lv0/r;->S:Z

    if-eqz v14, :cond_50

    invoke-virtual {v1, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_26

    :cond_50
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_26
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v9, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v12, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    iget-boolean v12, v1, Lv0/r;->S:Z

    if-nez v12, :cond_51

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_52

    :cond_51
    invoke-static {v11, v1, v11, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_52
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v0, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LO2/b;->s:Lr1/N;

    const/16 v9, 0xc7

    int-to-float v9, v9

    invoke-static {v2, v9}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v9

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_53

    if-ne v12, v8, :cond_54

    :cond_53
    new-instance v12, LL2/s;

    const/4 v11, 0x3

    invoke-direct {v12, v6, v11}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v1, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_54
    check-cast v12, LK4/c;

    invoke-static {v9, v12}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v12

    new-instance v9, LC1/k;

    const/4 v11, 0x3

    invoke-direct {v9, v11}, LC1/k;-><init>(I)V

    const/16 v30, 0x0

    const/16 v33, 0x6

    const-string v11, "continue with google"

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v34, 0xd80

    const v35, 0xcdf8

    move-wide/from16 v13, v41

    move-object/from16 v23, v9

    move-object/from16 v31, v0

    move-object/from16 v32, v1

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v9, 0x32

    int-to-float v9, v9

    invoke-static {v2, v9}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v9

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_55

    if-ne v12, v8, :cond_56

    :cond_55
    new-instance v12, LL2/s;

    const/4 v11, 0x4

    invoke-direct {v12, v6, v11}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v1, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_56
    check-cast v12, LK4/c;

    invoke-static {v9, v12}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    invoke-virtual {v1, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v1, v3, v4}, Lv0/r;->e(J)Z

    move-result v11

    or-int/2addr v9, v11

    move-object/from16 v11, v47

    invoke-virtual {v1, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v9, v12

    move-object/from16 v14, v39

    invoke-virtual {v1, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v9, v12

    move-wide/from16 v12, v51

    invoke-virtual {v1, v12, v13}, Lv0/r;->e(J)Z

    move-result v15

    or-int/2addr v9, v15

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v9, :cond_57

    if-ne v15, v8, :cond_58

    :cond_57
    new-instance v9, LR2/A;

    move-wide/from16 v18, v12

    move-object v12, v9

    move-object v13, v7

    move-object v7, v14

    move-wide v14, v3

    move-object/from16 v16, v11

    move-object/from16 v17, v7

    invoke-direct/range {v12 .. v19}, LR2/A;-><init>(LR/c;JLR/c;LR/c;J)V

    invoke-virtual {v1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v15, v9

    :cond_58
    check-cast v15, LK4/c;

    const/4 v3, 0x0

    invoke-static {v3, v6, v15, v1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lv0/r;->p(Z)V

    move-object/from16 v3, v37

    move-object/from16 v9, v50

    if-ne v9, v3, :cond_59

    sget-object v3, LJ2/d;->a:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_59

    const v3, 0x6237fd7c

    invoke-virtual {v1, v3}, Lv0/r;->Z(I)V

    move-object/from16 v3, v48

    move-object/from16 v4, v49

    invoke-virtual {v3, v2, v4}, LL2/f;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const/16 v3, 0x40

    int-to-float v3, v3

    add-float v14, v10, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v4, v14, v3, v2}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    const/16 v3, 0xc8

    const/4 v6, 0x2

    invoke-static {v2, v3, v4, v6}, LO3/R2;->b(LH0/q;IFI)LH0/q;

    move-result-object v2

    iget-object v3, v5, LR2/z;->L:Ljava/lang/Object;

    check-cast v3, LK4/a;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x3

    invoke-static {v2, v4, v6, v3, v7}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    const/16 v3, 0x14

    int-to-float v3, v3

    const/16 v4, 0xa

    int-to-float v4, v4

    invoke-static {v2, v3, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v12

    new-instance v2, LC1/k;

    invoke-direct {v2, v7}, LC1/k;-><init>(I)V

    const/16 v30, 0x0

    const/16 v33, 0x6

    const-string v11, "continue without account"

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v34, 0xd80

    const v35, 0xcdf8

    move-wide/from16 v13, v44

    move-object/from16 v23, v2

    move-object/from16 v31, v0

    move-object/from16 v32, v1

    invoke-static/range {v11 .. v35}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v0, 0x0

    :goto_27
    invoke-virtual {v1, v0}, Lv0/r;->p(Z)V

    goto :goto_28

    :cond_59
    const/4 v0, 0x0

    const v2, 0x61a60cac

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    goto :goto_27

    :goto_28
    sget-object v0, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    move-object/from16 v11, v38

    invoke-virtual {v1, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v10}, Lv0/r;->c(F)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_5a

    if-ne v3, v8, :cond_5b

    :cond_5a
    new-instance v3, LL2/l;

    const/16 v2, 0x8

    invoke-direct {v3, v11, v10, v2}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5b
    check-cast v3, LK4/c;

    const/4 v2, 0x6

    invoke-static {v2, v0, v3, v1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_29

    :cond_5c
    move-object v5, v10

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_29
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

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
