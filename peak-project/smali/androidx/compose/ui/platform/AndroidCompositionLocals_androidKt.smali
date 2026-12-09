.class public final Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;

.field public static final b:Lv0/U0;

.field public static final c:Lv0/B;

.field public static final d:Lv0/U0;

.field public static final e:Lv0/U0;

.field public static final f:Lv0/U0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Lh1/K;->J:Lh1/K;

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a:Lv0/B;

    sget-object v0, Lh1/K;->K:Lh1/K;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    sget-object v0, Lh1/o;->M:Lh1/o;

    new-instance v1, Lv0/B;

    invoke-direct {v1, v0}, Lv0/B;-><init>(LK4/c;)V

    sput-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->c:Lv0/B;

    sget-object v0, Lh1/K;->L:Lh1/K;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->d:Lv0/U0;

    sget-object v0, Lh1/K;->M:Lh1/K;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->e:Lv0/U0;

    sget-object v0, Lh1/K;->N:Lh1/K;

    new-instance v1, Lv0/U0;

    invoke-direct {v1, v0}, Lv0/o0;-><init>(LK4/a;)V

    sput-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    return-void
.end method

.method public static final a(Lh1/v;LD0/g;Lv0/r;I)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x1

    const v6, -0x1f032317

    invoke-virtual {v2, v6}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v6, v3, 0x6

    if-nez v6, :cond_1

    invoke-virtual {v2, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v3

    goto :goto_1

    :cond_1
    move v6, v3

    :goto_1
    and-int/lit8 v8, v3, 0x30

    if-nez v8, :cond_3

    invoke-virtual {v2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v6, v8

    :cond_3
    and-int/lit8 v8, v6, 0x13

    const/16 v9, 0x12

    if-eq v8, v9, :cond_4

    move v8, v4

    goto :goto_3

    :cond_4
    const/4 v8, 0x0

    :goto_3
    and-int/2addr v6, v4

    invoke-virtual {v2, v6, v8}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-ne v8, v9, :cond_5

    new-instance v8, Landroid/content/res/Configuration;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    invoke-static {v8}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v8

    invoke-virtual {v2, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v8, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v9, :cond_6

    new-instance v10, LG1/e;

    const/16 v11, 0x14

    invoke-direct {v10, v11, v8}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v10, LK4/c;

    invoke-virtual {v0, v10}, Lh1/v;->setConfigurationChangeObserver(LK4/c;)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v9, :cond_7

    new-instance v10, Lh1/Z;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v2, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v10, Lh1/Z;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getViewTreeOwners()Lh1/m;

    move-result-object v11

    if-eqz v11, :cond_1b

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    iget-object v13, v11, Lh1/m;->b:LA2/f;

    if-ne v12, v9, :cond_c

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    const-string v14, "null cannot be cast to non-null type android.view.View"

    invoke-static {v12, v14}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Landroid/view/View;

    const v14, 0x7f09004d

    invoke-virtual {v12, v14}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v14

    instance-of v15, v14, Ljava/lang/String;

    const/16 v16, 0x0

    if-eqz v15, :cond_8

    check-cast v14, Ljava/lang/String;

    goto :goto_4

    :cond_8
    move-object/from16 v14, v16

    :goto_4
    if-nez v14, :cond_9

    invoke-virtual {v12}, Landroid/view/View;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    :cond_9
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-class v15, LE0/k;

    invoke-virtual {v15}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v15, 0x3a

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v13}, LA2/f;->d()Lo0/p;

    move-result-object v14

    invoke-virtual {v14, v12}, Lo0/p;->k(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v15

    if-eqz v15, :cond_a

    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v15}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v16

    check-cast v16, Ljava/lang/Iterable;

    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_b

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v7, v17

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v15, v7}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    move-object/from16 v19, v15

    const-string v15, "null cannot be cast to non-null type java.util.ArrayList<kotlin.Any?>"

    invoke-static {v4, v15}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v15, v19

    const/4 v4, 0x1

    goto :goto_5

    :cond_a
    move-object/from16 v5, v16

    :cond_b
    sget-object v4, Lh1/o;->N:Lh1/o;

    sget-object v7, LE0/m;->a:Lv0/U0;

    new-instance v7, LE0/l;

    invoke-direct {v7, v5, v4}, LE0/l;-><init>(Ljava/util/Map;LK4/c;)V

    :try_start_0
    new-instance v4, Lb/f;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v7}, Lb/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v14, v12, v4}, Lo0/p;->u(Ljava/lang/String;LA2/d;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x1

    goto :goto_6

    :catch_0
    const/4 v4, 0x0

    :goto_6
    new-instance v5, Lh1/p0;

    new-instance v15, Lh1/q0;

    invoke-direct {v15, v4, v14, v12}, Lh1/q0;-><init>(ZLo0/p;Ljava/lang/String;)V

    invoke-direct {v5, v7, v15}, Lh1/p0;-><init>(LE0/l;Lh1/q0;)V

    invoke-virtual {v2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v12, v5

    :cond_c
    check-cast v12, Lh1/p0;

    sget-object v4, Lx4/n;->a:Lx4/n;

    invoke-virtual {v2, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v5, :cond_d

    if-ne v7, v9, :cond_e

    :cond_d
    new-instance v7, LG1/e;

    const/16 v5, 0x15

    invoke-direct {v7, v5, v12}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v7, LK4/c;

    invoke-static {v4, v7, v2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v9, :cond_10

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1f

    if-lt v4, v5, :cond_f

    const-class v4, Landroid/os/Vibrator;

    invoke-virtual {v6, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Vibrator;

    const/4 v5, 0x7

    const/4 v7, 0x2

    const/4 v14, 0x1

    filled-new-array {v14, v5, v7}, [I

    move-result-object v5

    invoke-static {v4, v5}, LV1/T;->i(Landroid/os/Vibrator;[I)Z

    move-result v4

    if-eqz v4, :cond_f

    new-instance v4, LW0/b;

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object v5

    invoke-direct {v4, v5, v14}, LW0/b;-><init>(Landroid/view/View;I)V

    goto :goto_7

    :cond_f
    new-instance v4, Lh1/C0;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    :goto_7
    invoke-virtual {v2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v4, LW0/a;

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/res/Configuration;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v9, :cond_11

    new-instance v7, Lm1/c;

    invoke-direct {v7}, Lm1/c;-><init>()V

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v7, Lm1/c;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v9, :cond_13

    new-instance v14, Landroid/content/res/Configuration;

    invoke-direct {v14}, Landroid/content/res/Configuration;-><init>()V

    if-eqz v5, :cond_12

    invoke-virtual {v14, v5}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;)V

    :cond_12
    invoke-virtual {v2, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v14, Landroid/content/res/Configuration;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v9, :cond_14

    new-instance v5, Lh1/N;

    invoke-direct {v5, v14, v7}, Lh1/N;-><init>(Landroid/content/res/Configuration;Lm1/c;)V

    invoke-virtual {v2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v5, Lh1/N;

    invoke-virtual {v2, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v14, :cond_15

    if-ne v15, v9, :cond_16

    :cond_15
    new-instance v15, LG1/d;

    const/16 v14, 0x8

    invoke-direct {v15, v6, v14, v5}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v15, LK4/c;

    invoke-static {v7, v15, v2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v9, :cond_17

    new-instance v5, Lm1/d;

    invoke-direct {v5}, Lm1/d;-><init>()V

    invoke-virtual {v2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    check-cast v5, Lm1/d;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v9, :cond_18

    new-instance v14, Lh1/O;

    invoke-direct {v14, v5}, Lh1/O;-><init>(Lm1/d;)V

    invoke-virtual {v2, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v14, Lh1/O;

    invoke-virtual {v2, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v15

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v15, :cond_19

    if-ne v3, v9, :cond_1a

    :cond_19
    new-instance v3, LG1/d;

    const/16 v9, 0x9

    invoke-direct {v3, v6, v9, v14}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v3, LK4/c;

    invoke-static {v5, v3, v2}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    sget-object v3, Lh1/n0;->v:Lv0/B;

    invoke-virtual {v2, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getScrollCaptureInProgress$ui_release()Z

    move-result v14

    or-int/2addr v9, v14

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/res/Configuration;

    sget-object v14, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a:Lv0/B;

    invoke-virtual {v14, v8}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v17

    sget-object v8, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v8, v6}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v18

    sget-object v6, Lq2/a;->a:Lv0/o0;

    iget-object v8, v11, Lh1/m;->a:Landroidx/lifecycle/u;

    invoke-virtual {v6, v8}, Lv0/o0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v19

    sget-object v6, LB2/b;->a:Lv0/o0;

    invoke-virtual {v6, v13}, Lv0/o0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v20

    sget-object v6, LE0/m;->a:Lv0/U0;

    invoke-virtual {v6, v12}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v21

    invoke-virtual/range {p0 .. p0}, Lh1/v;->getView()Landroid/view/View;

    move-result-object v6

    sget-object v8, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v8, v6}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v22

    sget-object v6, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->d:Lv0/U0;

    invoke-virtual {v6, v7}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v23

    sget-object v6, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->e:Lv0/U0;

    invoke-virtual {v6, v5}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v24

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v5}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v25

    sget-object v3, Lh1/n0;->l:Lv0/U0;

    invoke-virtual {v3, v4}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v26

    filled-new-array/range {v17 .. v26}, [Lq/u0;

    move-result-object v3

    new-instance v4, Lh1/L;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v10, v1, v5}, Lh1/L;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v5, 0x3f2ad1a9

    invoke-static {v5, v4, v2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v4

    const/16 v5, 0x38

    invoke-static {v3, v4, v2, v5}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    goto :goto_8

    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Called when the ViewTreeOwnersAvailability is not yet in Available state"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_1d

    new-instance v3, Lh1/M;

    move/from16 v4, p3

    const/4 v5, 0x0

    invoke-direct {v3, v0, v1, v4, v5}, Lh1/M;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_1d
    return-void
.end method

.method public static final b(Ljava/lang/String;)V
    .locals 3

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CompositionLocal "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not present"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final getLocalLifecycleOwner()Lv0/o0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv0/o0;"
        }
    .end annotation

    sget-object v0, Lq2/a;->a:Lv0/o0;

    return-object v0
.end method

.method public static final getLocalSavedStateRegistryOwner()Lv0/o0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv0/o0;"
        }
    .end annotation

    sget-object v0, LB2/b;->a:Lv0/o0;

    return-object v0
.end method
