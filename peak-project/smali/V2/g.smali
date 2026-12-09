.class public abstract LV2/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/g;->a:J

    const-string v0, "with respect to the original and love"

    const-string v1, "for the Android community"

    const-string v2, "the design and ux of the app are inspired by"

    const-string v3, "the legendary iOS tracker total."

    const-string v4, "made by the younger brother of the total developer"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LV2/g;->b:Ljava/util/List;

    return-void
.end method

.method public static final a(Ljava/lang/String;Ljava/lang/String;Lv0/r;I)V
    .locals 28

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v0, p2

    move/from16 v15, p3

    const v1, 0x256b2e18

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v15, 0x6

    const/4 v4, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    or-int/2addr v1, v15

    goto :goto_1

    :cond_1
    move v1, v15

    :goto_1
    and-int/lit8 v5, v15, 0x30

    if-nez v5, :cond_3

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v1, v5

    :cond_3
    move/from16 v25, v1

    and-int/lit8 v1, v25, 0x13

    const/4 v13, 0x1

    const/16 v5, 0x12

    if-eq v1, v5, :cond_4

    move v1, v13

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v5, v25, 0x1

    invoke-virtual {v0, v5, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v1, LH0/n;->a:LH0/n;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v1, v14}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v5, 0x37

    int-to-float v5, v5

    invoke-static {v1, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v5, 0x14

    int-to-float v5, v5

    const/4 v6, 0x0

    invoke-static {v5, v6, v4, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v1

    sget-object v4, LH0/c;->S:LH0/g;

    sget-object v5, LY/i;->a:LY/b;

    const/16 v6, 0x30

    invoke-static {v5, v4, v0, v6}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v4

    iget-wide v5, v0, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_5

    invoke-virtual {v0, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-nez v6, :cond_6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    :cond_6
    invoke-static {v5, v0, v5, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v20, LO2/b;->f:Lr1/N;

    sget-wide v26, LO0/u;->c:J

    and-int/lit8 v1, v25, 0xe

    or-int/lit16 v1, v1, 0x180

    move/from16 v22, v1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x1

    const v23, 0x180d80

    const v24, 0xcffa

    move-object/from16 v0, p0

    move-wide/from16 v2, v26

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/high16 v0, 0x3f800000    # 1.0f

    float-to-double v1, v0

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    if-lez v1, :cond_8

    goto :goto_5

    :cond_8
    const-string v1, "invalid weight; must be greater than zero"

    invoke-static {v1}, LZ/a;->a(Ljava/lang/String;)V

    :goto_5
    new-instance v1, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v0, v2}, LO3/y3;->b(FF)F

    move-result v0

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    move-object/from16 v3, p2

    invoke-static {v1, v3}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v20, LO2/b;->g:Lr1/N;

    sget-wide v26, LO2/a;->j:J

    shr-int/lit8 v0, v25, 0x3

    and-int/lit8 v0, v0, 0xe

    or-int/lit16 v0, v0, 0x180

    move/from16 v22, v0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const v23, 0x180d80

    const v24, 0xcffa

    move-object/from16 v0, p1

    move-wide/from16 v2, v26

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_9
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_a

    new-instance v1, LD0/e;

    const/4 v2, 0x6

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v1, v3, v4, v5, v2}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final b(LK4/a;Lv0/r;I)V
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v0, "onClose"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x2891130c

    invoke-virtual {v2, v0}, Lv0/r;->b0(I)Lv0/r;

    const/4 v6, 0x6

    and-int/lit8 v0, v3, 0x6

    const/4 v8, 0x2

    if-nez v0, :cond_1

    invoke-virtual {v2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v8

    :goto_0
    or-int/2addr v0, v3

    move v9, v0

    goto :goto_1

    :cond_1
    move v9, v3

    :goto_1
    and-int/lit8 v0, v9, 0x3

    if-eq v0, v8, :cond_2

    move v0, v5

    goto :goto_2

    :cond_2
    move v0, v4

    :goto_2
    and-int/lit8 v10, v9, 0x1

    invoke-virtual {v2, v10, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v10, Lv0/n;->a:Lv0/U;

    if-ne v0, v10, :cond_3

    invoke-static/range {p1 .. p1}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v0

    invoke-virtual {v2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v11, v0

    check-cast v11, LU4/w;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_4

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, LR/d;->a(F)LR/c;

    move-result-object v0

    invoke-virtual {v2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v12, v0

    check-cast v12, LR/c;

    sget-object v13, Lx4/n;->a:Lx4/n;

    invoke-virtual {v2, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    const/4 v15, 0x0

    if-nez v0, :cond_5

    if-ne v14, v10, :cond_6

    :cond_5
    new-instance v14, LV2/b;

    invoke-direct {v14, v12, v15}, LV2/b;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v2, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v14, LK4/e;

    invoke-static {v14, v13, v2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v14

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_3
    instance-of v14, v0, Lx4/h;

    if-eqz v14, :cond_7

    goto :goto_4

    :cond_7
    move-object v15, v0

    :goto_4
    check-cast v15, Ljava/lang/String;

    if-nez v15, :cond_8

    const-string v15, "1.0"

    :cond_8
    new-instance v0, Lx4/f;

    const-string v14, "version"

    invoke-direct {v0, v14, v15}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v14, Lx4/f;

    const-string v15, "diary"

    const-string v5, "wheel \u00b7 hold to finish"

    invoke-direct {v14, v15, v5}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lx4/f;

    const-string v15, "analytics"

    const-string v8, "every exercise"

    invoke-direct {v5, v15, v8}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v8, LV2/q;->a:Ljava/util/List;

    sget-object v8, Ly4/s;->I:Ly4/s;

    invoke-static {v8}, LV2/q;->a(Ljava/util/List;)LV2/A;

    move-result-object v8

    iget-object v8, v8, LV2/A;->a:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    sget-object v15, LV2/q;->b:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " awards \u00b7 "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " ranks"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lx4/f;

    const-string v15, "awards"

    invoke-direct {v8, v15, v4}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Lx4/f;

    const-string v15, "glass"

    const-string v7, "real refraction"

    invoke-direct {v4, v15, v7}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lx4/f;

    const-string v15, "data"

    const-string v6, "in your account"

    invoke-direct {v7, v15, v6}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v16, v0

    move-object/from16 v17, v14

    move-object/from16 v18, v5

    move-object/from16 v19, v8

    move-object/from16 v20, v4

    move-object/from16 v21, v7

    filled-new-array/range {v16 .. v21}, [Lx4/f;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sget-object v4, LH0/n;->a:LH0/n;

    sget-wide v5, LO2/a;->a:J

    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v4, v5, v6, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    invoke-virtual {v2, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_9

    if-ne v6, v10, :cond_a

    :cond_9
    new-instance v6, LL2/s;

    const/4 v5, 0x6

    invoke-direct {v6, v12, v5}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v6, LK4/c;

    invoke-static {v4, v6}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    invoke-virtual {v2, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v2, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    and-int/lit8 v6, v9, 0xe

    const/4 v7, 0x4

    if-ne v6, v7, :cond_b

    const/16 v22, 0x1

    goto :goto_5

    :cond_b
    const/16 v22, 0x0

    :goto_5
    or-int v5, v5, v22

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_d

    if-ne v6, v10, :cond_c

    goto :goto_6

    :cond_c
    const/4 v5, 0x0

    goto :goto_7

    :cond_d
    :goto_6
    new-instance v6, LV2/e;

    const/4 v5, 0x0

    invoke-direct {v6, v11, v12, v1, v5}, LV2/e;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_7
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v4, v13, v6}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v4

    new-instance v6, LR2/z;

    invoke-direct {v6, v11, v12, v1, v0}, LR2/z;-><init>(LU4/w;LR/c;LK4/a;Ljava/util/List;)V

    const v0, 0x483f05c8

    invoke-static {v0, v6, v2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v6, 0x30

    invoke-static {v4, v0, v2, v6, v5}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_8

    :cond_e
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_f

    new-instance v2, LR2/u;

    const/4 v4, 0x2

    invoke-direct {v2, v1, v3, v4}, LR2/u;-><init>(LK4/a;II)V

    iput-object v2, v0, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method
