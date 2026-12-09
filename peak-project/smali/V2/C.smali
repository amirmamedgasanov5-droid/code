.class public final synthetic LV2/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:LK4/c;

.field public final synthetic K:LL2/j;

.field public final synthetic L:Lv0/c0;


# direct methods
.method public synthetic constructor <init>(FLK4/c;LL2/j;Lv0/c0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LV2/C;->I:F

    iput-object p2, p0, LV2/C;->J:LK4/c;

    iput-object p3, p0, LV2/C;->K:LL2/j;

    iput-object p4, p0, LV2/C;->L:Lv0/c0;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 43

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object v3, LH0/c;->P:LH0/h;

    const/4 v5, 0x0

    invoke-static {v3, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v6, v4, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v8, v4, Lv0/r;->S:Z

    if-eqz v8, :cond_0

    invoke-virtual {v4, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_0
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v13, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v4, Lv0/r;->S:Z

    if-nez v7, :cond_1

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    :cond_1
    invoke-static {v6, v4, v6, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object v11, Lg1/j;->d:Lg1/h;

    invoke-static {v11, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v1, v12}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v6, 0x28

    int-to-float v6, v6

    const/4 v7, 0x0

    const/16 v8, 0xc

    invoke-static {v6, v6, v7, v7, v8}, Le0/g;->c(FFFFI)Le0/f;

    move-result-object v7

    invoke-static {v2, v7}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v9, LV2/F;->a:J

    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v2, v9, v10, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    sget-object v10, Lx4/n;->a:Lx4/n;

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-ne v9, v12, :cond_3

    sget-object v9, LV2/E;->a:LV2/E;

    invoke-virtual {v4, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v10, v9}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    const/16 v9, 0x14

    int-to-float v9, v9

    int-to-float v8, v8

    const/16 v5, 0x18

    int-to-float v5, v5

    move-object/from16 p3, v10

    new-instance v10, LD1/f;

    invoke-direct {v10, v5}, LD1/f;-><init>(F)V

    const/16 v5, 0x8

    int-to-float v5, v5

    move-object/from16 v16, v12

    iget v12, v0, LV2/C;->I:F

    add-float/2addr v12, v5

    new-instance v5, LD1/f;

    invoke-direct {v5, v12}, LD1/f;-><init>(F)V

    invoke-static {v10, v5}, LO3/l;->c(LD1/f;LD1/f;)Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, LD1/f;

    iget v5, v5, LD1/f;->I:F

    invoke-static {v2, v9, v8, v9, v5}, Landroidx/compose/foundation/layout/b;->k(LH0/q;FFFF)LH0/q;

    move-result-object v2

    sget-object v5, LH0/c;->V:LH0/f;

    sget-object v8, LY/i;->c:LY/d;

    const/16 v9, 0x30

    invoke-static {v8, v5, v4, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v8, v4, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v10, v4, Lv0/r;->S:Z

    if-eqz v10, :cond_4

    invoke-virtual {v4, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_1
    invoke-static {v14, v5, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v3, v9, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v4, Lv0/r;->S:Z

    if-nez v5, :cond_5

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v5, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    :cond_5
    invoke-static {v8, v4, v8, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_6
    invoke-static {v11, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v2, 0x5

    int-to-float v2, v2

    invoke-static {v1, v6, v2}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v5, Le0/g;->a:Le0/f;

    invoke-static {v2, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v5, LO0/u;->c:J

    const/high16 v8, 0x3e800000    # 0.25f

    invoke-static {v5, v6, v8}, LO0/u;->b(JF)J

    move-result-wide v5

    invoke-static {v2, v5, v6, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v2, v4, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/16 v2, 0x16

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v4}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v1, v12}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v23

    const/16 v21, 0x0

    const/16 v24, 0x1b6

    const-string v2, "your weight"

    const-wide/16 v8, 0x0

    move-object v10, v7

    move-wide v6, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v17, 0x0

    move-object/from16 v30, p3

    move-object/from16 v29, v10

    move-object/from16 v10, v17

    const-wide/16 v17, 0x0

    move-object/from16 v31, v11

    move-object/from16 v32, v16

    move-wide/from16 v11, v17

    const/16 v16, 0x0

    move-object/from16 v33, v13

    move-object/from16 v13, v16

    move-object/from16 v34, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 v35, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 v36, v3

    move-object/from16 v3, v23

    move-object/from16 p1, v4

    move-wide/from16 v4, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v6, 0x6

    int-to-float v2, v6

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v7, p1

    invoke-static {v2, v7}, LY/c;->d(LH0/q;Lv0/r;)V

    const/16 v2, 0xd

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v4, LO2/a;->j:J

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v23

    const/16 v22, 0x0

    const/16 v24, 0xdb6

    const-string v2, "for relative and bodyweight records"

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

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff0

    move-object/from16 v3, v23

    move-object/from16 p1, v7

    move-wide/from16 v6, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0x1c

    int-to-float v12, v2

    invoke-static {v1, v12}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v15, p1

    invoke-static {v2, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v1, v13}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->S:LH0/g;

    sget-object v4, LY/i;->e:LY/e;

    const/16 v5, 0x36

    invoke-static {v4, v3, v15, v5}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_7

    move-object/from16 v14, v35

    invoke-virtual {v15, v14}, Lv0/r;->k(LK4/a;)V

    :goto_2
    move-object/from16 v11, v34

    goto :goto_3

    :cond_7
    move-object/from16 v14, v35

    invoke-virtual {v15}, Lv0/r;->n0()V

    goto :goto_2

    :goto_3
    invoke-static {v11, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v10, v36

    invoke-static {v10, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_8

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    :cond_8
    move-object/from16 v9, v33

    goto :goto_4

    :cond_9
    move-object/from16 v8, v31

    move-object/from16 v9, v33

    goto :goto_5

    :goto_4
    invoke-static {v4, v15, v4, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v8, v31

    :goto_5
    invoke-static {v8, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v7, v0, LV2/C;->K:LL2/j;

    invoke-virtual {v15, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    iget-object v6, v0, LV2/C;->L:Lv0/c0;

    move-object/from16 v5, v32

    if-nez v2, :cond_a

    if-ne v3, v5, :cond_b

    :cond_a
    new-instance v3, LT2/c;

    const/4 v2, 0x2

    invoke-direct {v3, v7, v6, v2}, LT2/c;-><init>(LL2/j;Lv0/c0;I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v3, LK4/a;

    const-string v2, "\u2212"

    const/4 v4, 0x6

    invoke-static {v2, v3, v15, v4}, LT2/s;->c(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual {v6}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_c

    new-instance v3, LV2/n;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, LV2/n;-><init>(I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v4, v3

    check-cast v4, LK4/c;

    sget-object v16, LV2/H;->a:LD0/g;

    const-string v17, "bodyKg"

    const/16 v18, 0x0

    const/4 v3, 0x0

    const/16 v19, 0x0

    const v20, 0x186180

    const/16 v21, 0x2a

    const/4 v13, 0x6

    move-object v13, v5

    move-object/from16 v5, v19

    move-object/from16 v37, v6

    move-object/from16 v6, v17

    move-object/from16 v38, v7

    move-object/from16 v7, v18

    move-object/from16 v39, v8

    move-object/from16 v8, v16

    move-object/from16 v40, v9

    move-object v9, v15

    move-object/from16 v41, v10

    move/from16 v10, v20

    move-object/from16 v42, v11

    move/from16 v11, v21

    invoke-static/range {v2 .. v11}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    move-object/from16 v2, v38

    invoke-virtual {v15, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_e

    if-ne v4, v13, :cond_d

    goto :goto_6

    :cond_d
    move-object/from16 v5, v37

    goto :goto_7

    :cond_e
    :goto_6
    new-instance v4, LT2/c;

    const/4 v3, 0x3

    move-object/from16 v5, v37

    invoke-direct {v4, v2, v5, v3}, LT2/c;-><init>(LL2/j;Lv0/c0;I)V

    invoke-virtual {v15, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_7
    check-cast v4, LK4/a;

    const-string v2, "+"

    const/4 v3, 0x6

    invoke-static {v2, v4, v15, v3}, LT2/s;->c(Ljava/lang/String;LK4/a;Lv0/r;I)V

    const/4 v6, 0x1

    invoke-virtual {v15, v6}, Lv0/r;->p(Z)V

    invoke-static {v1, v12}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x37

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v12}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v2, LO2/a;->g:J

    move-object/from16 v4, v29

    invoke-static {v1, v2, v3, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v2, LL2/g;->J:LL2/g;

    iget-object v3, v0, LV2/C;->J:LK4/c;

    invoke-virtual {v15, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v4, :cond_f

    if-ne v7, v13, :cond_10

    :cond_f
    new-instance v7, LG0/c;

    const/16 v4, 0xa

    invoke-direct {v7, v3, v4, v5}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v7, LK4/a;

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v7, v6}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    invoke-static {v2, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v15, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-eqz v5, :cond_11

    invoke-virtual {v15, v14}, Lv0/r;->k(LK4/a;)V

    :goto_8
    move-object/from16 v5, v42

    goto :goto_9

    :cond_11
    invoke-virtual {v15}, Lv0/r;->n0()V

    goto :goto_8

    :goto_9
    invoke-static {v5, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v41

    invoke-static {v2, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v15, Lv0/r;->S:Z

    if-nez v2, :cond_12

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    :cond_12
    move-object/from16 v2, v40

    goto :goto_b

    :cond_13
    :goto_a
    move-object/from16 v2, v39

    goto :goto_c

    :goto_b
    invoke-static {v3, v15, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_a

    :goto_c
    invoke-static {v2, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v1, 0xf

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v4, LO0/u;->b:J

    const/16 v22, 0x0

    const/16 v24, 0xd86

    const-string v2, "save"

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object v1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff2

    move-wide/from16 v6, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    return-object v30
.end method
