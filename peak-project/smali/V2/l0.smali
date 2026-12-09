.class public final synthetic LV2/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:LR/c;

.field public final synthetic K:LU4/w;

.field public final synthetic L:LK4/a;

.field public final synthetic M:Lv0/c0;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LV2/A;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(FLR/c;LU4/w;LK4/a;Lv0/c0;LK4/a;LV2/A;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LV2/l0;->I:F

    iput-object p2, p0, LV2/l0;->J:LR/c;

    iput-object p3, p0, LV2/l0;->K:LU4/w;

    iput-object p4, p0, LV2/l0;->L:LK4/a;

    iput-object p5, p0, LV2/l0;->M:Lv0/c0;

    iput-object p6, p0, LV2/l0;->N:LK4/a;

    iput-object p7, p0, LV2/l0;->O:LV2/A;

    iput-object p8, p0, LV2/l0;->P:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 82

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LY/q;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$BoxWithConstraints"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    const/16 v4, 0x12

    const/4 v11, 0x1

    if-eq v3, v4, :cond_2

    move v3, v11

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    and-int/2addr v2, v11

    invoke-virtual {v15, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    sget-object v10, Lx4/n;->a:Lx4/n;

    if-eqz v2, :cond_3b

    invoke-interface {v1}, LY/q;->b()F

    move-result v1

    const-wide v2, 0x4044400000000000L    # 40.5

    double-to-float v2, v2

    sub-float v2, v1, v2

    const/16 v3, 0x10

    int-to-float v3, v3

    sub-float/2addr v2, v3

    const/4 v9, 0x3

    int-to-float v3, v9

    div-float v7, v2, v3

    sget-object v8, LH0/n;->a:LH0/n;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v8, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v4, 0x1cf

    int-to-float v4, v4

    iget v5, v0, LV2/l0;->I:F

    add-float/2addr v4, v5

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    iget-object v4, v0, LV2/l0;->J:LR/c;

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v14, Lv0/n;->a:Lv0/U;

    iget-object v9, v0, LV2/l0;->M:Lv0/c0;

    if-nez v5, :cond_3

    if-ne v6, v14, :cond_4

    :cond_3
    new-instance v6, LL2/n;

    const/16 v5, 0x14

    invoke-direct {v6, v4, v5, v9}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v6, LK4/c;

    invoke-static {v2, v6}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v14, :cond_5

    new-instance v5, LE0/e;

    const/16 v6, 0xd

    invoke-direct {v5, v6, v9}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v5, LK4/c;

    invoke-static {v2, v5}, Landroidx/compose/ui/layout/a;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    const/16 v5, 0x28

    int-to-float v5, v5

    const/16 v6, 0xc

    const/4 v11, 0x0

    invoke-static {v5, v5, v11, v11, v6}, Le0/g;->c(FFFFI)Le0/f;

    move-result-object v6

    invoke-static {v2, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v11, LV2/r0;->b:J

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v2, v11, v12, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    iget-object v11, v0, LV2/l0;->K:LU4/w;

    invoke-virtual {v15, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v12, v12, v16

    iget-object v13, v0, LV2/l0;->L:LK4/a;

    invoke-virtual {v15, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    or-int v12, v12, v16

    move/from16 v25, v7

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v12, :cond_6

    if-ne v7, v14, :cond_7

    :cond_6
    new-instance v7, LI2/l;

    const/16 v21, 0x1

    move-object/from16 v16, v7

    move-object/from16 v17, v11

    move-object/from16 v18, v4

    move-object/from16 v19, v13

    move-object/from16 v20, v9

    invoke-direct/range {v16 .. v21}, LI2/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;I)V

    invoke-virtual {v15, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v10, v7}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    sget-object v13, LH0/c;->I:LH0/h;

    const/4 v4, 0x0

    invoke-static {v13, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v11, v15, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v11, v15, Lv0/r;->S:Z

    if-eqz v11, :cond_8

    invoke-virtual {v15, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_8
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_2
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v7, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    move-object/from16 v16, v10

    iget-boolean v10, v15, Lv0/r;->S:Z

    if-nez v10, :cond_9

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v17, v14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v10, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_3

    :cond_9
    move-object/from16 v17, v14

    :goto_3
    invoke-static {v4, v15, v4, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    sget-object v14, Lg1/j;->d:Lg1/h;

    invoke-static {v14, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v4, LH0/c;->J:LH0/h;

    invoke-virtual {v10, v8, v4}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    move/from16 v26, v1

    const-wide v0, 0x401ecccccccccccdL    # 7.7

    double-to-float v0, v0

    move-object/from16 v18, v4

    const/4 v1, 0x1

    const/4 v4, 0x0

    invoke-static {v4, v0, v1, v2}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v0

    const/4 v1, 0x5

    int-to-float v1, v1

    invoke-static {v0, v5, v1}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    sget-object v1, Le0/g;->a:Le0/f;

    invoke-static {v0, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    move-object/from16 v19, v1

    sget-wide v1, LV2/r0;->a:J

    invoke-static {v0, v1, v2, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v0, v15, v4}, LY/l;->a(LH0/q;Lv0/r;I)V

    move-wide/from16 v20, v1

    const-wide v0, 0x4033800000000000L    # 19.5

    double-to-float v0, v0

    const-wide v1, 0x40420ccccccccccdL    # 36.1

    double-to-float v1, v1

    invoke-static {v8, v0, v1}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v0

    const-wide v1, 0x4059e00000000000L    # 103.5

    double-to-float v1, v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    const/16 v1, 0x18

    int-to-float v1, v1

    invoke-static {v1}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v0, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    move v2, v5

    sget-wide v4, LO2/a;->b:J

    invoke-static {v0, v4, v5, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    const-wide v4, 0xff8e8e93L

    invoke-static {v4, v5}, LO0/q;->d(J)J

    move-result-wide v4

    move-object/from16 v27, v6

    invoke-static {v1}, Le0/g;->b(F)Le0/f;

    move-result-object v6

    invoke-static {v0, v3, v4, v5, v6}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v13, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v15, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v0, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_b

    invoke-virtual {v15, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_b
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_4
    invoke-static {v11, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v15, Lv0/r;->S:Z

    if-nez v4, :cond_c

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    :cond_c
    invoke-static {v3, v15, v3, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    invoke-static {v14, v0, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LH0/c;->M:LH0/h;

    invoke-virtual {v10, v8, v0}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v0

    invoke-static {v0, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    move-object/from16 v6, v19

    invoke-static {v0, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    const-wide v2, 0xff8d8d8eL

    invoke-static {v2, v3}, LO0/q;->d(J)J

    move-result-wide v2

    move-object/from16 v5, v27

    invoke-static {v0, v2, v3, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v0, v15, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v0, 0x1

    invoke-virtual {v15, v0}, Lv0/r;->p(Z)V

    const/16 v2, 0x82

    int-to-float v2, v2

    int-to-float v4, v3

    invoke-static {v8, v2, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-static {v13, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    move/from16 v22, v1

    iget-wide v0, v15, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v1

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-eqz v3, :cond_e

    invoke-virtual {v15, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_e
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_5
    invoke-static {v11, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v15, Lv0/r;->S:Z

    if-nez v1, :cond_f

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    :cond_f
    invoke-static {v0, v15, v0, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    invoke-static {v14, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const-wide/high16 v0, 0x4025000000000000L    # 10.5

    invoke-static {v0, v1}, LO3/D;->a(D)J

    move-result-wide v3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "rank"

    const/high16 v27, 0x427e0000    # 63.5f

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x61b6

    const/16 v32, 0x1e8

    move-wide/from16 v33, v20

    move-object/from16 v35, v18

    const/16 v18, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v5

    move/from16 v5, v27

    move-object/from16 v38, v6

    move-object/from16 v37, v21

    move-object/from16 v6, v28

    move-object/from16 v41, v7

    move-object/from16 v40, v8

    move/from16 v39, v25

    move-wide/from16 v7, v33

    move-object/from16 v42, v9

    move-object/from16 v9, v29

    move-object/from16 v44, v10

    move-object/from16 v43, v16

    move-object/from16 v10, v30

    move-object/from16 v45, v11

    move-object v11, v0

    move-object/from16 v46, v12

    move/from16 v0, v18

    move v12, v1

    move-object v1, v13

    move-object v13, v15

    move-object/from16 v48, v14

    move-object/from16 v47, v17

    move/from16 v14, v31

    move-object/from16 p1, v15

    move/from16 v15, v32

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    move-object/from16 v15, p0

    iget-object v14, v15, LV2/l0;->O:LV2/A;

    iget-object v2, v14, LV2/A;->b:LV2/i0;

    iget-object v2, v2, LV2/i0;->a:Ljava/lang/String;

    const-wide/high16 v3, 0x402b000000000000L    # 13.5

    invoke-static {v3, v4}, LO3/D;->a(D)J

    move-result-wide v3

    sget-wide v16, LO2/a;->i:J

    const/4 v11, 0x0

    const/4 v12, 0x0

    const v5, 0x42a56666    # 82.7f

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v18, 0x61b0

    const/16 v19, 0x1e8

    move-wide/from16 v7, v16

    move-object/from16 v13, p1

    move-object/from16 v49, v14

    move/from16 v14, v18

    move/from16 v15, v19

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    const-wide v2, 0x4056e66666666666L    # 91.6

    double-to-float v2, v2

    move-object/from16 v14, v40

    const/4 v13, 0x0

    const/4 v15, 0x1

    invoke-static {v13, v2, v15, v14}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    const v3, 0x4315cccd    # 149.8f

    sub-float v3, v26, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    const-wide v3, 0x4021333333333333L    # 8.6

    double-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v4, v38

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    move-wide/from16 v10, v33

    move-object/from16 v12, v37

    invoke-static {v2, v10, v11, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v1, v0}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    move-object/from16 v9, p1

    iget-wide v6, v9, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v9}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v9}, Lv0/r;->d0()V

    iget-boolean v8, v9, Lv0/r;->S:Z

    if-eqz v8, :cond_11

    move-object/from16 v8, v46

    invoke-virtual {v9, v8}, Lv0/r;->k(LK4/a;)V

    :goto_6
    move-object/from16 v15, v45

    goto :goto_7

    :cond_11
    move-object/from16 v8, v46

    invoke-virtual {v9}, Lv0/r;->n0()V

    goto :goto_6

    :goto_7
    invoke-static {v15, v5, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v5, v41

    invoke-static {v5, v7, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v9, Lv0/r;->S:Z

    if-nez v7, :cond_12

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    :cond_12
    move-object/from16 v0, v42

    goto :goto_9

    :cond_13
    move-object/from16 v0, v42

    :goto_8
    move-object/from16 v7, v48

    goto :goto_a

    :goto_9
    invoke-static {v6, v9, v6, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_8

    :goto_a
    invoke-static {v7, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v6, v47

    if-ne v2, v6, :cond_14

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v2, Lv0/Y;

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    move-object/from16 v45, v15

    const/4 v15, 0x0

    if-ne v13, v6, :cond_15

    new-instance v13, LV2/p0;

    invoke-direct {v13, v2, v15}, LV2/p0;-><init>(Lv0/Y;LB4/d;)V

    invoke-virtual {v9, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v13, LK4/e;

    move-object/from16 v47, v6

    move-object/from16 v6, v43

    invoke-static {v13, v6, v9}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move-object/from16 v13, v49

    iget-object v15, v13, LV2/A;->b:LV2/i0;

    if-eqz v2, :cond_17

    iget v2, v15, LV2/i0;->c:I

    move-object/from16 v41, v5

    iget v5, v15, LV2/i0;->b:I

    if-gt v2, v5, :cond_16

    move-object/from16 v43, v6

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    goto :goto_b

    :cond_16
    invoke-virtual {v13}, LV2/A;->b()I

    move-result v2

    sub-int/2addr v2, v5

    int-to-float v2, v2

    move-object/from16 v43, v6

    iget v6, v15, LV2/i0;->c:I

    sub-int/2addr v6, v5

    int-to-float v5, v6

    div-float/2addr v2, v5

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-static {v2, v6, v5}, LO3/y3;->d(FFF)F

    move-result v2

    goto :goto_b

    :cond_17
    move-object/from16 v41, v5

    move-object/from16 v43, v6

    const/4 v6, 0x0

    move v2, v6

    :goto_b
    const v5, 0x3f666666    # 0.9f

    const/high16 v6, 0x42b40000    # 90.0f

    move-object/from16 v42, v0

    move-object/from16 v48, v7

    const/4 v0, 0x0

    const/4 v7, 0x4

    invoke-static {v5, v6, v0, v7}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    const/16 v6, 0xc30

    const-string v7, "rankBar"

    invoke-static {v2, v5, v7, v9, v6}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v2

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-static {v14, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LO2/a;->g:J

    invoke-static {v2, v3, v4, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v9, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v7, 0x1

    invoke-virtual {v9, v7}, Lv0/r;->p(Z)V

    iget v2, v15, LV2/i0;->c:I

    iget v3, v15, LV2/i0;->b:I

    const-string v6, " xp"

    const-string v5, "/"

    if-le v2, v3, :cond_18

    invoke-virtual {v13}, LV2/A;->b()I

    move-result v2

    iget v3, v15, LV2/i0;->c:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    :cond_18
    invoke-virtual {v13}, LV2/A;->b()I

    move-result v2

    invoke-static {v2, v6}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_c
    const/16 v23, 0xb

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/high16 v19, 0x42eb0000    # 117.5f

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x61b0

    const/16 v28, 0x1e8

    move-object/from16 v50, v5

    move-object/from16 v0, v41

    move/from16 v5, v19

    move-object/from16 v52, v6

    move-object/from16 v29, v43

    move-object/from16 v51, v47

    const/16 v19, 0x0

    move-object/from16 v6, v20

    move/from16 v20, v7

    move-object/from16 v53, v8

    move-object/from16 v54, v48

    move-wide v7, v10

    move-object/from16 p2, v9

    move-object/from16 v9, v21

    move-wide/from16 v30, v10

    move-object/from16 v10, v25

    move-object v11, v15

    move-object v15, v12

    move/from16 v12, v18

    move-object/from16 v49, v13

    move-object/from16 v13, p2

    move-object/from16 v55, v14

    move/from16 v14, v27

    move-object/from16 v56, v15

    move/from16 v0, v20

    move-object/from16 v57, v45

    const/16 v25, 0x0

    move/from16 v15, v28

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    move-object/from16 v15, p2

    invoke-virtual {v15, v0}, Lv0/r;->p(Z)V

    const-wide/high16 v2, 0x402d000000000000L    # 14.5

    invoke-static {v2, v3}, LO3/D;->a(D)J

    move-result-wide v3

    const-wide v5, 0x4041c00000000000L    # 35.5

    double-to-float v2, v5

    move-object/from16 v14, v55

    const/4 v5, 0x2

    const/4 v13, 0x0

    invoke-static {v2, v13, v5, v14}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v6

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v2, "awards"

    const v5, 0x43473333    # 199.2f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v18, 0x6db6

    const/16 v19, 0x1e0

    move-wide/from16 v7, v16

    move-object v13, v15

    move-object v0, v14

    move/from16 v14, v18

    move-object/from16 v24, v1

    move-object v1, v15

    move/from16 v15, v19

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    sget-object v15, LH0/c;->K:LH0/h;

    move-object/from16 v14, v44

    invoke-virtual {v14, v0, v15}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const/16 v3, 0xb2

    int-to-float v3, v3

    const/4 v4, 0x1

    const/4 v13, 0x0

    invoke-static {v13, v3, v4, v2}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v5

    const/16 v2, 0x16

    int-to-float v8, v2

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/16 v10, 0xb

    invoke-static/range {v5 .. v10}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    const/16 v3, 0x50

    int-to-float v3, v3

    const/16 v4, 0x24

    int-to-float v4, v4

    invoke-static {v2, v3, v4}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v12, LL2/g;->J:LL2/g;

    move-object/from16 v11, p0

    iget-object v10, v11, LV2/l0;->N:LK4/a;

    invoke-virtual {v1, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v9, v51

    if-nez v3, :cond_19

    if-ne v4, v9, :cond_1a

    :cond_19
    new-instance v4, LM2/f;

    const/16 v3, 0xe

    invoke-direct {v4, v10, v3}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v4, LK4/a;

    const/4 v3, 0x0

    const/4 v5, 0x1

    invoke-static {v2, v3, v12, v4, v5}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    move-object/from16 v7, v24

    invoke-static {v7, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v1, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v6, v1, Lv0/r;->S:Z

    if-eqz v6, :cond_1b

    move-object/from16 v6, v53

    invoke-virtual {v1, v6}, Lv0/r;->k(LK4/a;)V

    :goto_d
    move-object/from16 v6, v57

    goto :goto_e

    :cond_1b
    invoke-virtual {v1}, Lv0/r;->n0()V

    goto :goto_d

    :goto_e
    invoke-static {v6, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v41

    invoke-static {v4, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v1, Lv0/r;->S:Z

    if-nez v4, :cond_1c

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d

    :cond_1c
    move-object/from16 v4, v42

    goto :goto_10

    :cond_1d
    :goto_f
    move-object/from16 v3, v54

    goto :goto_11

    :goto_10
    invoke-static {v3, v1, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_f

    :goto_11
    invoke-static {v3, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const-wide v2, 0x402d99999999999aL    # 14.8

    invoke-static {v2, v3}, LO3/D;->a(D)J

    move-result-wide v3

    invoke-virtual {v14, v0, v15}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v16

    const-wide/high16 v5, 0x402f000000000000L    # 15.5

    double-to-float v8, v5

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v21, 0xb

    move/from16 v19, v8

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    sget-object v24, LC1/l;->c:LC1/l;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v2, "see all"

    const v5, 0x41a9999a    # 21.2f

    const/16 v18, 0x0

    const v19, 0xc061b6

    const/16 v20, 0x160

    move-object/from16 v63, v7

    move/from16 v27, v8

    move-wide/from16 v7, v30

    move-object/from16 v64, v9

    move-object/from16 v9, v18

    move-object/from16 v65, v10

    move-object/from16 v10, v16

    move-object/from16 v11, v24

    move-object/from16 v66, v12

    move/from16 v12, v17

    move-object v13, v1

    move-object/from16 v67, v14

    move/from16 v14, v19

    move-object/from16 v68, v15

    move/from16 v15, v20

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    const v2, -0x12c5cea3

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    invoke-virtual/range {v49 .. v49}, LV2/A;->a()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, LV2/z;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, LV2/z;-><init>(I)V

    invoke-static {v2, v3}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v15, v49

    iget-object v14, v15, LV2/A;->a:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1e
    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LV2/l;

    invoke-virtual {v6}, LV2/l;->a()Z

    move-result v6

    if-nez v6, :cond_1e

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_1f
    new-instance v4, LV2/z;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, LV2/z;-><init>(I)V

    invoke-static {v3, v4}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v3}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v2, v3}, Ly4/l;->J(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    const/4 v12, 0x0

    :goto_13
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0x13

    const-string v13, "+"

    const-string v11, " "

    if-eqz v2, :cond_2a

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v30, v12, 0x1

    if-ltz v12, :cond_29

    move-object v10, v2

    check-cast v10, LV2/l;

    int-to-float v2, v3

    const/16 v3, 0x8

    int-to-float v3, v3

    move/from16 v9, v39

    add-float v7, v9, v3

    int-to-float v3, v12

    mul-float/2addr v7, v3

    add-float/2addr v7, v2

    const-wide v2, 0x406b533333333333L    # 218.6

    double-to-float v2, v2

    invoke-static {v0, v7, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v3, 0x64

    int-to-float v3, v3

    invoke-static {v2, v9, v3}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-static/range {v22 .. v22}, Le0/g;->b(F)Le0/f;

    move-result-object v3

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LV2/r0;->c:J

    move-object/from16 v12, v56

    invoke-static {v2, v3, v4, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-virtual {v1, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v7, v64

    if-nez v3, :cond_20

    if-ne v4, v7, :cond_21

    :cond_20
    new-instance v4, LV2/s;

    const/4 v3, 0x1

    invoke-direct {v4, v10, v3}, LV2/s;-><init>(LV2/l;I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    check-cast v4, LK4/c;

    invoke-static {v2, v4}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    move-object/from16 v8, v65

    invoke-virtual {v1, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_22

    if-ne v4, v7, :cond_23

    :cond_22
    new-instance v4, LM2/f;

    const/16 v3, 0xf

    invoke-direct {v4, v8, v3}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v4, LK4/a;

    move-object/from16 v6, v66

    const/4 v3, 0x0

    const/4 v5, 0x1

    invoke-static {v2, v3, v6, v4, v5}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    move-object/from16 v5, v63

    invoke-static {v5, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v1, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    move-object/from16 v47, v7

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-eqz v7, :cond_24

    invoke-virtual {v1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_14

    :cond_24
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_14
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_25

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_26

    :cond_25
    invoke-static {v3, v1, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_26
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v10, LV2/l;->b:Ljava/lang/String;

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    const/16 v5, 0xf

    int-to-float v7, v5

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0xe

    move-object/from16 v16, v0

    move/from16 v17, v7

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    const/16 v16, 0x0

    const/16 v17, 0x0

    const v5, 0x41ce6666    # 25.8f

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v31, 0xdb0

    const/16 v32, 0x1f0

    move-object/from16 v69, v63

    move-object/from16 v70, v66

    move/from16 v34, v7

    move-object/from16 v33, v8

    move-object/from16 v71, v47

    move-wide/from16 v7, v18

    move/from16 v36, v9

    move-object/from16 v9, v20

    move-object/from16 p1, v10

    move-object/from16 v10, v21

    move-object/from16 v72, v11

    move-object/from16 v11, v16

    move-object/from16 v73, v12

    move/from16 v12, v17

    move-object/from16 v74, v13

    move-object v13, v1

    move-object/from16 v37, v14

    move/from16 v14, v31

    move-object/from16 v75, v15

    move/from16 v15, v32

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    invoke-virtual/range {p1 .. p1}, LV2/l;->a()Z

    move-result v2

    if-eqz v2, :cond_27

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v15, v74

    invoke-direct {v2, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v3, p1

    iget v4, v3, LV2/l;->c:I

    const-string v5, " Xp"

    invoke-static {v2, v4, v5}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v15, v50

    goto :goto_15

    :cond_27
    move-object/from16 v3, p1

    invoke-static {v3}, LV2/H;->e(LV2/l;)I

    move-result v2

    invoke-static {v3}, LV2/H;->f(LV2/l;)I

    move-result v4

    invoke-static {v3}, LV2/H;->g(LV2/l;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v15, v50

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v14, v72

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_15
    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v4

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0xe

    move-object/from16 v16, v0

    move/from16 v17, v34

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    invoke-virtual {v3}, LV2/l;->a()Z

    move-result v3

    if-eqz v3, :cond_28

    sget-wide v7, LO0/u;->c:J

    goto :goto_16

    :cond_28
    sget-wide v7, LV2/r0;->a:J

    :goto_16
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v9, 0x42a10000    # 80.5f

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xdb0

    const/16 v16, 0x1e0

    move-wide v3, v4

    move v5, v9

    move-object v9, v10

    move-object v10, v13

    move-object v13, v1

    move-object/from16 v76, v15

    move/from16 v15, v16

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    move/from16 v12, v30

    move-object/from16 v65, v33

    move/from16 v39, v36

    move-object/from16 v14, v37

    move-object/from16 v63, v69

    move-object/from16 v66, v70

    move-object/from16 v64, v71

    move-object/from16 v56, v73

    move-object/from16 v15, v75

    move-object/from16 v50, v76

    goto/16 :goto_13

    :cond_29
    invoke-static {}, LP3/v5;->j()V

    throw v25

    :cond_2a
    move-object/from16 v37, v14

    move-object/from16 v75, v15

    move-object/from16 v76, v50

    move-object/from16 v73, v56

    move-object/from16 v69, v63

    move-object/from16 v71, v64

    move-object/from16 v70, v66

    const/4 v2, 0x0

    move-object v14, v11

    move-object v15, v13

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    int-to-float v2, v3

    const-wide v3, 0x40746ccccccccccdL    # 326.8

    double-to-float v3, v3

    invoke-static {v0, v2, v3}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const-wide v3, 0x4043400000000000L    # 38.5

    double-to-float v3, v3

    sub-float v3, v26, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    const-wide v3, 0x404f333333333333L    # 62.4

    double-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x14

    int-to-float v3, v3

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v3

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LV2/r0;->c:J

    move-object/from16 v5, v73

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    move-object/from16 v13, v69

    const/4 v3, 0x0

    invoke-static {v13, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v1, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-eqz v7, :cond_2b

    invoke-virtual {v1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_17

    :cond_2b
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_17
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_2c

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2d

    :cond_2c
    invoke-static {v3, v1, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2d
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {v37 .. v37}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2e
    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, LV2/l;

    invoke-virtual {v5}, LV2/l;->a()Z

    move-result v5

    if-nez v5, :cond_2e

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2f
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_30

    move-object/from16 v3, v25

    goto :goto_1a

    :cond_30
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_31

    goto :goto_1a

    :cond_31
    move-object v4, v3

    check-cast v4, LV2/l;

    invoke-virtual {v4}, LV2/l;->b()F

    move-result v4

    :goto_19
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LV2/l;

    invoke-virtual {v6}, LV2/l;->b()F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Float;->compare(FF)I

    move-result v7

    if-gez v7, :cond_32

    move-object v3, v5

    move v4, v6

    :cond_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_3a

    :goto_1a
    move-object v12, v3

    check-cast v12, LV2/l;

    if-eqz v12, :cond_33

    const v2, 0x7b966106

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0xe

    move-object/from16 v16, v0

    move/from16 v17, v27

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    sget-wide v25, LV2/r0;->a:J

    const/4 v11, 0x0

    const/16 v16, 0x0

    const-string v2, "next achievement"

    const v5, 0x41c4cccd    # 24.6f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v17, 0x6db6

    const/16 v18, 0x1e0

    move-wide/from16 v7, v25

    move-object/from16 p1, v12

    move/from16 v12, v16

    move-object/from16 v77, v13

    move-object v13, v1

    move-object/from16 v78, v14

    move/from16 v14, v17

    move-object/from16 v79, v15

    move/from16 v15, v18

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    invoke-static/range {p1 .. p1}, LV2/H;->e(LV2/l;)I

    move-result v2

    invoke-static/range {p1 .. p1}, LV2/H;->f(LV2/l;)I

    move-result v3

    invoke-static/range {p1 .. p1}, LV2/H;->g(LV2/l;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v6, v76

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v15, v78

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    const/16 v18, 0x0

    move-object/from16 v16, v0

    move/from16 v17, v27

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    const/4 v12, 0x0

    const v5, 0x42393333    # 46.3f

    const/16 v14, 0x6db0

    const/16 v16, 0x1e0

    move-object/from16 p2, v1

    move-object v1, v15

    move/from16 v15, v16

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    invoke-static/range {p1 .. p1}, LV2/H;->f(LV2/l;)I

    move-result v2

    invoke-static/range {p1 .. p1}, LV2/H;->g(LV2/l;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    move-object/from16 v1, v67

    move-object/from16 v15, v68

    invoke-virtual {v1, v0, v15}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v57

    const/16 v59, 0x0

    const/16 v61, 0x0

    const/16 v58, 0x0

    const/16 v62, 0xb

    move/from16 v60, v27

    invoke-static/range {v57 .. v62}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    const v5, 0x41c4cccd    # 24.6f

    const/16 v14, 0x61b0

    move-object/from16 v13, p2

    move-object/from16 v80, v15

    move/from16 v15, v16

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    new-instance v2, Ljava/lang/StringBuilder;

    move-object/from16 v5, v79

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v3, p1

    iget v3, v3, LV2/l;->c:I

    move-object/from16 v7, v52

    invoke-static {v2, v3, v7}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    move-object/from16 v8, v80

    invoke-virtual {v1, v0, v8}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v57

    const/16 v59, 0x0

    const/16 v61, 0x0

    const/16 v58, 0x0

    const/16 v62, 0xb

    move/from16 v60, v27

    invoke-static/range {v57 .. v62}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    const/4 v11, 0x0

    const/4 v12, 0x0

    const v5, 0x42393333    # 46.3f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v14, 0x61b0

    const/16 v15, 0x1e0

    move-wide/from16 v7, v25

    move-object/from16 v13, p2

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    move-object/from16 v15, p2

    const/4 v2, 0x0

    invoke-virtual {v15, v2}, Lv0/r;->p(Z)V

    move-object/from16 v40, v0

    move-object v0, v15

    :goto_1b
    const/4 v2, 0x1

    goto :goto_1c

    :cond_33
    move-object v15, v1

    move-object/from16 v77, v13

    move-object/from16 v1, v67

    const v2, 0x7ba01e58

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0xe

    move-object/from16 v16, v0

    move/from16 v17, v27

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    sget-wide v7, LV2/r0;->a:J

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v2, "all awards earned"

    const/high16 v5, 0x420e0000    # 35.5f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v14, 0x6db6

    const/16 v16, 0x1e0

    move-object v13, v15

    move-object/from16 v40, v0

    move-object v0, v15

    move/from16 v15, v16

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    goto :goto_1b

    :goto_1c
    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    move-object/from16 v10, v35

    move-object/from16 v9, v40

    invoke-virtual {v1, v9, v10}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    const/16 v4, 0x1a8

    int-to-float v4, v4

    const/4 v11, 0x0

    invoke-static {v11, v4, v2, v3}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v3

    const/16 v2, 0x96

    int-to-float v2, v2

    const/16 v4, 0x20

    int-to-float v4, v4

    invoke-static {v3, v2, v4}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v15, p0

    iget-object v14, v15, LV2/l0;->P:Lv0/Y;

    move-object/from16 v13, v71

    if-ne v3, v13, :cond_34

    new-instance v3, LU2/c;

    const/16 v4, 0x10

    invoke-direct {v3, v14, v4}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_34
    check-cast v3, LK4/a;

    move-object/from16 v12, v70

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v2, v4, v12, v3, v5}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v2

    move-object/from16 v3, v77

    invoke-static {v3, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v4, v0, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v0}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v0}, Lv0/r;->d0()V

    iget-boolean v7, v0, Lv0/r;->S:Z

    if-eqz v7, :cond_35

    invoke-virtual {v0, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_1d

    :cond_35
    invoke-virtual {v0}, Lv0/r;->n0()V

    :goto_1d
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-nez v5, :cond_36

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_37

    :cond_36
    invoke-static {v4, v0, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_37
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v23 .. v23}, LO3/D;->b(I)J

    move-result-wide v3

    invoke-virtual {v1, v9, v10}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v6

    sget-wide v7, LV2/r0;->a:J

    const/4 v10, 0x0

    const/4 v12, 0x0

    const-string v2, "how ranks work"

    const/high16 v5, 0x41980000    # 19.0f

    const/4 v9, 0x0

    const v1, 0xc061b6

    const/16 v16, 0x160

    move-object/from16 v11, v24

    move-object/from16 v81, v13

    move-object v13, v0

    move-object/from16 p1, v14

    move v14, v1

    move/from16 v15, v16

    invoke-static/range {v2 .. v15}, LV2/r0;->a(Ljava/lang/String;JFLH0/q;JLv1/y;LC1/k;LC1/l;ZLv0/r;II)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    invoke-interface/range {p1 .. p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_39

    const v1, -0x12c44caa

    invoke-virtual {v0, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v13, v81

    if-ne v1, v13, :cond_38

    new-instance v1, LU2/c;

    const/16 v2, 0xf

    move-object/from16 v3, p1

    invoke-direct {v1, v3, v2}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_38
    check-cast v1, LK4/a;

    const/16 v2, 0x30

    move-object/from16 v14, v75

    invoke-static {v14, v1, v0, v2}, LV2/r0;->b(LV2/A;LK4/a;Lv0/r;I)V

    const/4 v15, 0x0

    :goto_1e
    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    goto :goto_1f

    :cond_39
    const/4 v15, 0x0

    const v1, -0x46855f2d

    invoke-virtual {v0, v1}, Lv0/r;->Z(I)V

    goto :goto_1e

    :goto_1f
    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_20

    :cond_3a
    move-object v9, v0

    move-object v0, v1

    move-object v0, v9

    goto/16 :goto_19

    :cond_3b
    move-object/from16 v29, v10

    move-object v0, v15

    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_20
    return-object v29
.end method
