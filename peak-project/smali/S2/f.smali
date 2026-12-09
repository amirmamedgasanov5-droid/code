.class public final synthetic LS2/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Lv0/Y;

.field public final synthetic J:LO0/g;

.field public final synthetic K:LO0/g;

.field public final synthetic L:LO0/g;

.field public final synthetic M:LO0/g;

.field public final synthetic N:LO0/g;

.field public final synthetic O:LO0/g;

.field public final synthetic P:LO0/g;

.field public final synthetic Q:LO0/g;

.field public final synthetic R:LO0/g;

.field public final synthetic S:Lr1/L;

.field public final synthetic T:LO0/g;

.field public final synthetic U:LO0/g;

.field public final synthetic V:LK4/a;

.field public final synthetic W:Lv0/e0;

.field public final synthetic X:Lv0/d0;

.field public final synthetic Y:LL2/j;

.field public final synthetic Z:Landroid/content/Context;

.field public final synthetic a0:Lv0/Y;

.field public final synthetic b0:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(Lv0/Y;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;Lr1/L;LO0/g;LO0/g;LK4/a;Lv0/e0;Lv0/d0;LL2/j;Landroid/content/Context;Lv0/Y;Lv0/Y;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, LS2/f;->I:Lv0/Y;

    move-object v1, p2

    iput-object v1, v0, LS2/f;->J:LO0/g;

    move-object v1, p3

    iput-object v1, v0, LS2/f;->K:LO0/g;

    move-object v1, p4

    iput-object v1, v0, LS2/f;->L:LO0/g;

    move-object v1, p5

    iput-object v1, v0, LS2/f;->M:LO0/g;

    move-object v1, p6

    iput-object v1, v0, LS2/f;->N:LO0/g;

    move-object v1, p7

    iput-object v1, v0, LS2/f;->O:LO0/g;

    move-object v1, p8

    iput-object v1, v0, LS2/f;->P:LO0/g;

    move-object v1, p9

    iput-object v1, v0, LS2/f;->Q:LO0/g;

    move-object v1, p10

    iput-object v1, v0, LS2/f;->R:LO0/g;

    move-object v1, p11

    iput-object v1, v0, LS2/f;->S:Lr1/L;

    move-object v1, p12

    iput-object v1, v0, LS2/f;->T:LO0/g;

    move-object v1, p13

    iput-object v1, v0, LS2/f;->U:LO0/g;

    move-object/from16 v1, p14

    iput-object v1, v0, LS2/f;->V:LK4/a;

    move-object/from16 v1, p15

    iput-object v1, v0, LS2/f;->W:Lv0/e0;

    move-object/from16 v1, p16

    iput-object v1, v0, LS2/f;->X:Lv0/d0;

    move-object/from16 v1, p17

    iput-object v1, v0, LS2/f;->Y:LL2/j;

    move-object/from16 v1, p18

    iput-object v1, v0, LS2/f;->Z:Landroid/content/Context;

    move-object/from16 v1, p19

    iput-object v1, v0, LS2/f;->a0:Lv0/Y;

    move-object/from16 v1, p20

    iput-object v1, v0, LS2/f;->b0:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 59

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LY/q;

    move-object/from16 v10, p2

    check-cast v10, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$BoxWithConstraints"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v10, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/4 v14, 0x0

    const/16 v13, 0x12

    const/4 v11, 0x1

    if-eq v3, v13, :cond_2

    move v3, v11

    goto :goto_1

    :cond_2
    move v3, v14

    :goto_1
    and-int/2addr v2, v11

    invoke-virtual {v10, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    sget-object v12, Lx4/n;->a:Lx4/n;

    if-eqz v2, :cond_21

    invoke-interface {v1}, LY/q;->b()F

    move-result v2

    new-instance v3, LD1/f;

    invoke-direct {v3, v2}, LD1/f;-><init>(F)V

    invoke-interface {v1}, LY/q;->a()F

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    new-instance v5, LD1/f;

    invoke-direct {v5, v2}, LD1/f;-><init>(F)V

    invoke-virtual {v3, v5}, LD1/f;->compareTo(Ljava/lang/Object;)I

    move-result v2

    if-gtz v2, :cond_3

    goto :goto_2

    :cond_3
    move-object v3, v5

    :goto_2
    sget-object v2, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v10, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/c;

    iget v3, v3, LD1/f;->I:F

    invoke-interface {v2, v3}, LD1/c;->o0(F)F

    move-result v2

    const/high16 v5, 0x42f00000    # 120.0f

    div-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v2, v10}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v2

    iget-object v8, v0, LS2/f;->I:Lv0/Y;

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LS2/b;

    invoke-static {v5, v10}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v5

    sget-object v6, LH0/n;->a:LH0/n;

    mul-float/2addr v4, v3

    invoke-static {v6, v3, v4}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->M:LH0/h;

    invoke-interface {v1, v3, v4}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    invoke-virtual {v10, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v10, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v3, v7

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    sget-object v13, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_4

    if-ne v7, v13, :cond_5

    :cond_4
    new-instance v7, LP2/b0;

    invoke-direct {v7, v5, v2}, LP2/b0;-><init>(Lv0/Y;Lv0/Y;)V

    invoke-virtual {v10, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v12, v7}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-static {v2, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v14, v10, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v10}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual {v10}, Lv0/r;->d0()V

    iget-boolean v7, v10, Lv0/r;->S:Z

    if-eqz v7, :cond_6

    invoke-virtual {v10, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_6
    invoke-virtual {v10}, Lv0/r;->n0()V

    :goto_3
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v2, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v10, Lv0/r;->S:Z

    if-nez v7, :cond_7

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    :cond_7
    invoke-static {v3, v10, v3, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v1, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    iget-object v7, v0, LS2/f;->J:LO0/g;

    invoke-virtual {v10, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    iget-object v11, v0, LS2/f;->K:LO0/g;

    invoke-virtual {v10, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v33, v4

    iget-object v4, v0, LS2/f;->L:LO0/g;

    invoke-virtual {v10, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v34, v12

    iget-object v12, v0, LS2/f;->M:LO0/g;

    invoke-virtual {v10, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v35, v1

    iget-object v1, v0, LS2/f;->N:LO0/g;

    invoke-virtual {v10, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v36, v6

    iget-object v6, v0, LS2/f;->O:LO0/g;

    invoke-virtual {v10, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v37, v9

    iget-object v9, v0, LS2/f;->P:LO0/g;

    invoke-virtual {v10, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v38, v5

    iget-object v5, v0, LS2/f;->Q:LO0/g;

    invoke-virtual {v10, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v39, v2

    iget-object v2, v0, LS2/f;->R:LO0/g;

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v40, v14

    iget-object v14, v0, LS2/f;->S:Lr1/L;

    invoke-virtual {v10, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v41, v15

    iget-object v15, v0, LS2/f;->T:LO0/g;

    invoke-virtual {v10, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v42, v3

    iget-object v3, v0, LS2/f;->U:LO0/g;

    invoke-virtual {v10, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    move-object/from16 v31, v5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v43, v10

    iget-object v10, v0, LS2/f;->X:Lv0/d0;

    if-nez v16, :cond_a

    if-ne v5, v13, :cond_9

    goto :goto_4

    :cond_9
    move-object/from16 v44, v13

    move-object/from16 v1, v43

    goto :goto_5

    :cond_a
    :goto_4
    new-instance v5, LS2/g;

    move-object/from16 v44, v13

    iget-object v13, v0, LS2/f;->W:Lv0/e0;

    move-object/from16 v16, v5

    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v19, v14

    move-object/from16 v20, v15

    move-object/from16 v21, v3

    move-object/from16 v22, v13

    move-object/from16 v23, v8

    move-object/from16 v24, v10

    move-object/from16 v25, v11

    move-object/from16 v26, v4

    move-object/from16 v27, v12

    move-object/from16 v28, v1

    move-object/from16 v29, v6

    move-object/from16 v30, v9

    invoke-direct/range {v16 .. v31}, LS2/g;-><init>(LO0/g;LO0/g;Lr1/L;LO0/g;LO0/g;Lv0/e0;Lv0/Y;Lv0/d0;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;)V

    move-object/from16 v1, v43

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_5
    check-cast v5, LK4/c;

    const/4 v9, 0x6

    move-object/from16 v2, v42

    invoke-static {v9, v2, v5, v1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    invoke-virtual {v10}, Lv0/d0;->h()I

    move-result v3

    sget-object v27, Lv1/n;->K:Lv1/A;

    const-wide v28, 0xff8e8e93L

    const/4 v11, 0x1

    if-eq v3, v11, :cond_1b

    const v3, -0x6d2f5836

    invoke-virtual {v1, v3}, Lv0/r;->Z(I)V

    const-wide v3, 0xcc000000L

    invoke-static {v3, v4}, LO0/q;->d(J)J

    move-result-wide v3

    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v1}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v3

    invoke-static {v2, v3}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v2

    const/16 v3, 0x10

    int-to-float v3, v3

    const/16 v4, 0x14

    int-to-float v4, v4

    invoke-static {v2, v3, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->V:LH0/f;

    const/16 v15, 0xc

    int-to-float v4, v15

    invoke-static {v4}, LY/i;->g(F)LY/g;

    move-result-object v4

    const/16 v5, 0x36

    invoke-static {v4, v3, v1, v5}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v6, v1, Lv0/r;->S:Z

    if-eqz v6, :cond_b

    move-object/from16 v14, v41

    invoke-virtual {v1, v14}, Lv0/r;->k(LK4/a;)V

    :goto_6
    move-object/from16 v13, v40

    goto :goto_7

    :cond_b
    move-object/from16 v14, v41

    invoke-virtual {v1}, Lv0/r;->n0()V

    goto :goto_6

    :goto_7
    invoke-static {v13, v3, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v3, v39

    invoke-static {v3, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_c

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    :cond_c
    move-object/from16 v5, v38

    goto :goto_8

    :cond_d
    move-object/from16 v12, v37

    move-object/from16 v5, v38

    goto :goto_9

    :goto_8
    invoke-static {v4, v1, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v12, v37

    :goto_9
    invoke-static {v12, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v2, 0x18

    int-to-float v2, v2

    move-object/from16 v4, v36

    invoke-static {v4, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v1}, LY/c;->d(LH0/q;Lv0/r;)V

    iget-object v2, v0, LS2/f;->a0:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LS2/t;

    invoke-virtual {v10}, Lv0/d0;->h()I

    move-result v7

    const-string v30, "coins"

    const/16 v31, 0xe

    const/16 v16, 0x16

    const-string v15, " "

    const/4 v9, 0x2

    if-ne v7, v9, :cond_f

    if-eqz v6, :cond_f

    const v7, -0x52ca3a13

    invoke-virtual {v1, v7}, Lv0/r;->Z(I)V

    sget-object v32, Lv1/y;->O:Lv1/y;

    invoke-static/range {v16 .. v16}, LO3/D;->b(I)J

    move-result-wide v18

    move-object/from16 v45, v6

    move-wide/from16 v6, v18

    const-wide v18, 0xffff383cL

    invoke-static/range {v18 .. v19}, LO0/q;->d(J)J

    move-result-wide v18

    move-object/from16 v46, v4

    move-object/from16 v48, v5

    move-object/from16 v47, v33

    move-wide/from16 v4, v18

    const/16 v22, 0x0

    const v24, 0x30d86

    const-string v16, "game over"

    move-object/from16 v33, v2

    move-object/from16 v2, v16

    const/16 v16, 0x0

    move-object/from16 v49, v3

    move-object/from16 v3, v16

    move-object/from16 v36, v8

    move-object/from16 v8, v16

    const-wide/16 v18, 0x0

    move-object/from16 v37, v12

    move-wide/from16 v11, v18

    move-object/from16 v18, v13

    move-object/from16 v50, v44

    const/16 v38, 0x12

    move-object/from16 v13, v16

    move-object/from16 v51, v18

    move-object/from16 v18, v14

    move-object/from16 v14, v16

    const-wide/16 v19, 0x0

    move-object/from16 v53, v15

    move-object/from16 v52, v18

    const/16 v39, 0xc

    move-wide/from16 v15, v19

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1ff92

    move-object/from16 v54, v37

    move-object/from16 v9, v32

    move-object/from16 p1, v10

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v10, v45

    iget v2, v10, LS2/t;->a:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x22

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v6

    sget-wide v4, LS2/k;->b:J

    const/16 v22, 0x0

    const v24, 0x30d80

    const/4 v3, 0x0

    const/4 v8, 0x0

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

    const v26, 0x1ff92

    move-object/from16 v9, v32

    move-object/from16 v55, v10

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v10, v55

    iget-boolean v2, v10, LS2/t;->c:Z

    if-eqz v2, :cond_e

    const v2, -0x52c5513e

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v31 .. v31}, LO3/D;->b(I)J

    move-result-wide v6

    const-wide v2, 0xffffd54aL

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v4

    const/16 v22, 0x0

    const v24, 0x30d86

    const-string v2, "new best"

    const/4 v3, 0x0

    const/4 v8, 0x0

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

    const v26, 0x1ff92

    move-object/from16 v9, v32

    move-object/from16 v56, v10

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v10, 0x0

    :goto_a
    invoke-virtual {v1, v10}, Lv0/r;->p(Z)V

    goto :goto_b

    :cond_e
    move-object/from16 v56, v10

    const/4 v10, 0x0

    const v2, -0x536ae5a0

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    goto :goto_a

    :goto_b
    invoke-static/range {v30 .. v30}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "+"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v6, v56

    iget v4, v6, LS2/t;->b:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v15, v53

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v6, LS2/t;->d:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v6, LS2/t;->e:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v39 .. v39}, LO3/D;->b(I)J

    move-result-wide v6

    invoke-static/range {v28 .. v29}, LO0/q;->d(J)J

    move-result-wide v4

    const/16 v22, 0x0

    const/16 v24, 0xd80

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v57, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1ffb2

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_f
    move-object/from16 v49, v3

    move-object/from16 v46, v4

    move-object/from16 v48, v5

    move-object/from16 v36, v8

    move-object/from16 p1, v10

    move-object/from16 v54, v12

    move-object/from16 v51, v13

    move-object/from16 v52, v14

    move-object/from16 v57, v15

    move-object/from16 v47, v33

    move-object/from16 v50, v44

    const/4 v10, 0x0

    const/16 v38, 0x12

    const/16 v39, 0xc

    move-object/from16 v33, v2

    const v2, -0x52c05547

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    sget-object v9, Lv1/y;->O:Lv1/y;

    invoke-static/range {v16 .. v16}, LO3/D;->b(I)J

    move-result-wide v6

    sget-wide v4, LS2/k;->b:J

    const/16 v22, 0x0

    const v24, 0x30d86

    const-string v2, "dodge ball gym"

    const/4 v3, 0x0

    const/4 v8, 0x0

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

    const v26, 0x1ff92

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {v39 .. v39}, LO3/D;->b(I)J

    move-result-wide v6

    invoke-static/range {v28 .. v29}, LO0/q;->d(J)J

    move-result-wide v4

    const/16 v24, 0xd86

    const-string v2, "swipe to move"

    const/4 v9, 0x0

    const v26, 0x1ffb2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v10, 0x0

    invoke-virtual {v1, v10}, Lv0/r;->p(Z)V

    :goto_c
    const-string v2, "best"

    invoke-static {v2}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v9, v0, LS2/f;->b0:Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LS2/p;

    iget v3, v3, LS2/p;->b:I

    invoke-static/range {v30 .. v30}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LS2/p;

    iget v5, v5, LS2/p;->a:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, v57

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "   "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v30, Lv1/y;->O:Lv1/y;

    const/16 v3, 0xd

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v6

    sget-wide v4, LO0/u;->c:J

    const/16 v22, 0x0

    const v24, 0x30d80

    const/4 v3, 0x0

    const/4 v8, 0x0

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

    const v26, 0x1ff92

    move-object/from16 p2, v9

    move-object/from16 v9, v30

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p1 .. p1}, Lv0/d0;->h()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_10

    const-string v2, "play again"

    goto :goto_d

    :cond_10
    const-string v2, "play"

    :goto_d
    iget-object v3, v0, LS2/f;->Y:LL2/j;

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v10, v50

    if-nez v4, :cond_11

    if-ne v5, v10, :cond_12

    :cond_11
    new-instance v5, LP2/T;

    const/16 v22, 0x1

    move-object/from16 v16, v5

    move-object/from16 v17, v33

    move-object/from16 v18, p2

    move-object/from16 v19, v3

    move-object/from16 v20, v36

    move-object/from16 v21, p1

    invoke-direct/range {v16 .. v22}, LP2/T;-><init>(Lv0/Y;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v5, LK4/a;

    const/16 v3, 0x30

    invoke-static {v2, v5, v1, v3}, LS2/k;->c(Ljava/lang/String;LK4/a;Lv0/r;I)V

    const/4 v2, 0x4

    int-to-float v2, v2

    move-object/from16 v9, v46

    invoke-static {v9, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v1}, LY/c;->d(LH0/q;Lv0/r;)V

    invoke-static/range {v31 .. v31}, LO3/D;->b(I)J

    move-result-wide v6

    invoke-static/range {v28 .. v29}, LO0/q;->d(J)J

    move-result-wide v4

    const/16 v22, 0x0

    const v24, 0x30d86

    const-string v2, "shop"

    const/4 v3, 0x0

    const/4 v8, 0x0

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

    const v26, 0x1ff92

    move-object/from16 v31, v9

    move-object/from16 v9, v30

    move-object/from16 v58, v10

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-interface/range {p2 .. p2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v3, v2, LS2/p;->c:I

    sget-object v4, LS2/p;->g:[I

    invoke-interface/range {p2 .. p2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v5, v2, LS2/p;->a:I

    iget-object v9, v0, LS2/f;->Z:Landroid/content/Context;

    invoke-virtual {v1, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v10, v58

    if-nez v2, :cond_14

    if-ne v6, v10, :cond_13

    goto :goto_e

    :cond_13
    move-object/from16 v11, p2

    goto :goto_f

    :cond_14
    :goto_e
    new-instance v6, LS2/h;

    const/4 v2, 0x0

    move-object/from16 v11, p2

    invoke-direct {v6, v11, v9, v2}, LS2/h;-><init>(Lv0/Y;Landroid/content/Context;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_f
    check-cast v6, LK4/c;

    const/4 v8, 0x6

    const-string v2, "hearts"

    move-object v7, v1

    invoke-static/range {v2 .. v8}, LS2/k;->d(Ljava/lang/String;I[IILK4/c;Lv0/r;I)V

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v3, v2, LS2/p;->d:I

    sget-object v4, LS2/p;->h:[I

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v5, v2, LS2/p;->a:I

    invoke-virtual {v1, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v2, :cond_15

    if-ne v6, v10, :cond_16

    :cond_15
    new-instance v6, LS2/h;

    const/4 v2, 0x1

    invoke-direct {v6, v11, v9, v2}, LS2/h;-><init>(Lv0/Y;Landroid/content/Context;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v6, LK4/c;

    const/4 v8, 0x6

    const-string v2, "magnet"

    move-object v7, v1

    invoke-static/range {v2 .. v8}, LS2/k;->d(Ljava/lang/String;I[IILK4/c;Lv0/r;I)V

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v3, v2, LS2/p;->e:I

    sget-object v4, LS2/p;->i:[I

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v5, v2, LS2/p;->a:I

    invoke-virtual {v1, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v2, :cond_17

    if-ne v6, v10, :cond_18

    :cond_17
    new-instance v6, LS2/h;

    const/4 v2, 0x2

    invoke-direct {v6, v11, v9, v2}, LS2/h;-><init>(Lv0/Y;Landroid/content/Context;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v6, LK4/c;

    const/4 v8, 0x6

    const-string v2, "shield"

    move-object v7, v1

    invoke-static/range {v2 .. v8}, LS2/k;->d(Ljava/lang/String;I[IILK4/c;Lv0/r;I)V

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v3, v2, LS2/p;->f:I

    sget-object v4, LS2/p;->j:[I

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/p;

    iget v5, v2, LS2/p;->a:I

    invoke-virtual {v1, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v2, :cond_19

    if-ne v6, v10, :cond_1a

    :cond_19
    new-instance v6, LS2/h;

    const/4 v2, 0x3

    invoke-direct {v6, v11, v9, v2}, LS2/h;-><init>(Lv0/Y;Landroid/content/Context;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v6, LK4/c;

    const/4 v8, 0x6

    const-string v2, "boost"

    move-object v7, v1

    invoke-static/range {v2 .. v8}, LS2/k;->d(Ljava/lang/String;I[IILK4/c;Lv0/r;I)V

    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Lv0/r;->p(Z)V

    const/4 v2, 0x0

    :goto_10
    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_11

    :cond_1b
    move-object/from16 p1, v10

    move v9, v11

    move-object/from16 v47, v33

    move-object/from16 v31, v36

    move-object/from16 v54, v37

    move-object/from16 v48, v38

    move-object/from16 v49, v39

    move-object/from16 v51, v40

    move-object/from16 v52, v41

    move-object/from16 v10, v44

    const/4 v2, 0x0

    const/16 v38, 0x12

    const v3, -0x6dc88011

    invoke-virtual {v1, v3}, Lv0/r;->Z(I)V

    goto :goto_10

    :goto_11
    invoke-static/range {v31 .. v31}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v3

    const/4 v4, 0x6

    int-to-float v4, v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v4, 0x28

    int-to-float v4, v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->K:LH0/h;

    move-object/from16 v5, v35

    invoke-virtual {v5, v3, v4}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    iget-object v4, v0, LS2/f;->V:LK4/a;

    invoke-virtual {v1, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_1c

    if-ne v6, v10, :cond_1d

    :cond_1c
    new-instance v6, LS2/c;

    const/4 v5, 0x1

    move-object/from16 v7, p1

    invoke-direct {v6, v4, v7, v5}, LS2/c;-><init>(LK4/a;Lv0/d0;I)V

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v6, LK4/a;

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static {v3, v2, v5, v6, v4}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v3

    move-object/from16 v4, v47

    invoke-static {v4, v2}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v4, v1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v3, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v6, v1, Lv0/r;->S:Z

    if-eqz v6, :cond_1e

    move-object/from16 v6, v52

    invoke-virtual {v1, v6}, Lv0/r;->k(LK4/a;)V

    :goto_12
    move-object/from16 v6, v51

    goto :goto_13

    :cond_1e
    invoke-virtual {v1}, Lv0/r;->n0()V

    goto :goto_12

    :goto_13
    invoke-static {v6, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v49

    invoke-static {v2, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v1, Lv0/r;->S:Z

    if-nez v2, :cond_1f

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_20

    :cond_1f
    move-object/from16 v2, v48

    goto :goto_15

    :cond_20
    :goto_14
    move-object/from16 v2, v54

    goto :goto_16

    :goto_15
    invoke-static {v4, v1, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_14

    :goto_16
    invoke-static {v2, v3, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lv1/y;->O:Lv1/y;

    invoke-static/range {v38 .. v38}, LO3/D;->b(I)J

    move-result-wide v6

    invoke-static/range {v28 .. v29}, LO0/q;->d(J)J

    move-result-wide v4

    const/16 v22, 0x0

    const v24, 0x30d86

    const-string v2, "x"

    const/4 v3, 0x0

    const/4 v8, 0x0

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

    const v26, 0x1ff92

    move-object v9, v10

    move-object/from16 v10, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_17

    :cond_21
    move-object v1, v10

    move-object/from16 v34, v12

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_17
    return-object v34
.end method
