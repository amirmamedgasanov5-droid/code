.class public abstract LV2/F;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff0e0e0fL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/F;->a:J

    return-void
.end method

.method public static final a(FZLK4/c;LK4/a;Lv0/r;I)V
    .locals 22

    move/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v14, p5

    const/4 v2, 0x1

    const/4 v5, 0x0

    const-string v6, "onSave"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "onDismiss"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v6, -0x4956b313

    invoke-virtual {v0, v6}, Lv0/r;->b0(I)Lv0/r;

    const/4 v15, 0x6

    and-int/lit8 v6, v14, 0x6

    const/4 v7, 0x2

    if-nez v6, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    move v6, v7

    :goto_0
    or-int/2addr v6, v14

    goto :goto_1

    :cond_1
    move v6, v14

    :goto_1
    and-int/lit8 v8, v14, 0x30

    move/from16 v12, p1

    if-nez v8, :cond_3

    invoke-virtual {v0, v12}, Lv0/r;->g(Z)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v6, v8

    :cond_3
    and-int/lit16 v8, v14, 0x180

    if-nez v8, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v6, v8

    :cond_5
    and-int/lit16 v8, v14, 0xc00

    if-nez v8, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x800

    goto :goto_4

    :cond_6
    const/16 v8, 0x400

    :goto_4
    or-int/2addr v6, v8

    :cond_7
    and-int/lit16 v8, v6, 0x493

    const/16 v9, 0x492

    if-eq v8, v9, :cond_8

    move v8, v2

    goto :goto_5

    :cond_8
    move v8, v5

    :goto_5
    and-int/2addr v2, v6

    invoke-virtual {v0, v2, v8}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-static/range {p4 .. p4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v2

    sget-object v8, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static/range {p4 .. p4}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object v8

    iget-object v8, v8, LY/q0;->e:LY/a;

    invoke-static {v8, v0}, LY/c;->e(LY/a;Lv0/r;)LY/S;

    move-result-object v8

    invoke-virtual {v8}, LY/S;->c()F

    move-result v11

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    sget-object v10, Lv0/n;->a:Lv0/U;

    if-ne v8, v10, :cond_a

    const/4 v8, 0x0

    cmpl-float v8, v1, v8

    if-lez v8, :cond_9

    move v8, v1

    goto :goto_6

    :cond_9
    const/high16 v8, 0x42960000    # 75.0f

    :goto_6
    new-instance v9, Lv0/c0;

    invoke-direct {v9, v8}, Lv0/c0;-><init>(F)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v8, v9

    :cond_a
    move-object v9, v8

    check-cast v9, Lv0/c0;

    const/16 v8, 0xb4

    const/4 v13, 0x0

    invoke-static {v8, v5, v13, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v8

    invoke-static {v8, v7}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v8

    const/16 v1, 0xa0

    invoke-static {v1, v5, v13, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v7}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    new-instance v7, LV2/B;

    invoke-direct {v7, v4, v5}, LV2/B;-><init>(LK4/a;I)V

    const v5, -0x326b43b

    invoke-static {v5, v7, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v16

    shr-int/lit8 v5, v6, 0x3

    and-int/lit8 v17, v5, 0xe

    const v5, 0x30d80

    or-int v18, v17, v5

    const/4 v6, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x12

    move/from16 v5, p1

    move-object v7, v8

    move-object v8, v1

    move-object v1, v9

    move-object/from16 v9, v19

    move-object v15, v10

    move-object/from16 v10, v16

    move/from16 v21, v11

    move-object/from16 v11, p4

    move/from16 v12, v18

    move-object v14, v13

    const/4 v4, 0x4

    move/from16 v13, v20

    invoke-static/range {v5 .. v13}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    sget-object v6, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const v5, 0x3f6147ae    # 0.88f

    const/high16 v7, 0x43be0000    # 380.0f

    invoke-static {v5, v7, v14, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v15, :cond_b

    new-instance v7, LR/F0;

    const/4 v8, 0x6

    invoke-direct {v7, v8}, LR/F0;-><init>(I)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v7, LK4/c;

    invoke-static {v5, v7}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v7

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v8, 0x44020000    # 520.0f

    invoke-static {v5, v8, v14, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v15, :cond_c

    new-instance v5, LR/F0;

    const/4 v8, 0x6

    invoke-direct {v5, v8}, LR/F0;-><init>(I)V

    invoke-virtual {v0, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v5, LK4/c;

    invoke-static {v5, v4}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v8

    new-instance v4, LV2/C;

    move/from16 v5, v21

    invoke-direct {v4, v5, v3, v2, v1}, LV2/C;-><init>(FLK4/c;LL2/j;Lv0/c0;)V

    const v1, -0x4fc78044

    invoke-static {v1, v4, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v10

    const v1, 0x30db0

    or-int v12, v17, v1

    const/16 v13, 0x10

    const/4 v9, 0x0

    move/from16 v5, p1

    move-object/from16 v11, p4

    invoke-static/range {v5 .. v13}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    goto :goto_7

    :cond_d
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_e

    new-instance v7, LV2/D;

    move-object v0, v7

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LV2/D;-><init>(FZLK4/c;LK4/a;I)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method
