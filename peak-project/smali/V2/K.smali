.class public abstract LV2/K;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xffff383cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/K;->a:J

    return-void
.end method

.method public static final a(LK4/a;LK4/a;Lv0/r;I)V
    .locals 17

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v11, p3

    const-string v0, "onDeleted"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClose"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x52999920

    invoke-virtual {v10, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v10, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    and-int/lit8 v2, v11, 0x30

    if-nez v2, :cond_3

    invoke-virtual {v10, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    move v12, v0

    and-int/lit8 v0, v12, 0x13

    const/16 v3, 0x12

    const/4 v4, 0x0

    if-eq v0, v3, :cond_4

    const/4 v0, 0x1

    goto :goto_3

    :cond_4
    move v0, v4

    :goto_3
    and-int/lit8 v3, v12, 0x1

    invoke-virtual {v10, v3, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v10, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    invoke-static/range {p2 .. p2}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v5

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v0, v6, :cond_5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v10, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v13, v0

    check-cast v13, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_6

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v10, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v14, v0

    check-cast v14, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_7

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v10, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v15, v0

    check-cast v15, Lv0/Y;

    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v10, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v10, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v0, v0, v16

    and-int/lit8 v2, v12, 0xe

    if-ne v2, v1, :cond_8

    const/4 v2, 0x1

    goto :goto_4

    :cond_8
    move v2, v4

    :goto_4
    or-int/2addr v0, v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_a

    if-ne v1, v6, :cond_9

    goto :goto_5

    :cond_9
    move-object v11, v7

    goto :goto_6

    :cond_a
    :goto_5
    new-instance v6, LV2/J;

    const/16 v16, 0x0

    move-object v0, v6

    move-object v1, v5

    move-object v2, v3

    move-object v3, v13

    move-object v4, v14

    move-object/from16 v5, p0

    move-object v8, v6

    move-object v6, v15

    move-object v11, v7

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v7}, LV2/J;-><init>(LL2/j;Landroid/content/Context;Lv0/Y;Lv0/Y;LK4/a;Lv0/Y;LB4/d;)V

    invoke-virtual {v10, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v8

    :goto_6
    check-cast v1, LK4/e;

    invoke-static {v1, v11, v10}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v0, LP2/v;

    const/4 v1, 0x4

    invoke-direct {v0, v15, v13, v14, v1}, LP2/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v1, -0x3c7ba197

    invoke-static {v1, v0, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    and-int/lit8 v1, v12, 0x70

    or-int/lit16 v1, v1, 0x186

    const-string v2, "delete account"

    invoke-static {v2, v9, v0, v10, v1}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_c

    new-instance v1, LV2/I;

    const/4 v2, 0x0

    move-object/from16 v3, p0

    move/from16 v4, p3

    invoke-direct {v1, v3, v9, v4, v2}, LV2/I;-><init>(LK4/a;LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method
