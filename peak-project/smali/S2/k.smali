.class public abstract LS2/k;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:Le0/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff141416L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LS2/k;->a:J

    const-wide v0, 0xffffa000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LS2/k;->b:J

    const/16 v0, 0xa

    int-to-float v0, v0

    new-instance v1, Le0/d;

    invoke-direct {v1, v0}, Le0/d;-><init>(F)V

    new-instance v0, Le0/c;

    invoke-direct {v0, v1, v1, v1, v1}, Le0/a;-><init>(Le0/b;Le0/b;Le0/b;Le0/b;)V

    sput-object v0, LS2/k;->c:Le0/c;

    return-void
.end method

.method public static final a(LK4/a;Lv0/r;I)V
    .locals 34

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move/from16 v13, p2

    const/4 v0, 0x0

    const/4 v12, 0x1

    const-string v1, "onClose"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0x6956dff1

    invoke-virtual {v14, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v13, 0x6

    const/4 v3, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v14, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    or-int/2addr v1, v13

    goto :goto_1

    :cond_1
    move v1, v13

    :goto_1
    and-int/lit8 v4, v1, 0x3

    if-eq v4, v3, :cond_2

    move v4, v12

    goto :goto_2

    :cond_2
    move v4, v0

    :goto_2
    and-int/lit8 v5, v1, 0x1

    invoke-virtual {v14, v5, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_1c

    sget-object v4, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v14, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/content/Context;

    invoke-static/range {p1 .. p1}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v24

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v4, v5, :cond_3

    const-string v4, "context"

    invoke-static {v11, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v6, "game"

    invoke-virtual {v4, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    new-instance v6, LS2/p;

    const-string v7, "coins"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v17

    const-string v7, "best"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v18

    const-string v7, "hearts"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v19

    const-string v7, "magnet"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v20

    const-string v7, "shield"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v21

    const-string v7, "boost"

    invoke-interface {v4, v7, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v22

    move-object/from16 v16, v6

    invoke-direct/range {v16 .. v22}, LS2/p;-><init>(IIIIII)V

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object/from16 v25, v4

    check-cast v25, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_4

    new-instance v4, Lv0/d0;

    invoke-direct {v4, v0}, Lv0/d0;-><init>(I)V

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v10, v4

    check-cast v10, Lv0/d0;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x0

    if-ne v4, v5, :cond_5

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v4, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v5, :cond_6

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object/from16 v26, v7

    check-cast v26, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v5, :cond_7

    new-instance v6, Lv0/e0;

    const-wide/16 v7, 0x0

    invoke-direct {v6, v7, v8}, Lv0/e0;-><init>(J)V

    invoke-virtual {v14, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object/from16 v27, v6

    check-cast v27, Lv0/e0;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v5, :cond_c

    sget-object v6, LS2/m;->a:Ljava/lang/Object;

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v7, 0x78

    const/16 v8, 0xf0

    invoke-static {v7, v8, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    const-string v9, "createBitmap(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v22, 0x78

    const/16 v23, 0xb0

    const-wide v18, 0xff101014L

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/4 v0, 0x0

    :goto_3
    const/16 v12, 0xb0

    if-ge v0, v12, :cond_9

    const/16 v22, 0x78

    const/16 v23, 0x1

    const-wide v18, 0xff17171cL

    const/16 v20, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    move/from16 v21, v0

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    div-int/lit8 v12, v0, 0x8

    rem-int/2addr v12, v3

    mul-int/lit8 v12, v12, 0x8

    :goto_4
    if-ge v12, v7, :cond_8

    const-wide v18, 0xff17171cL

    const/16 v22, 0x1

    const/16 v23, 0x8

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    move/from16 v20, v12

    move/from16 v21, v0

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    add-int/lit8 v12, v12, 0x10

    goto :goto_4

    :cond_8
    add-int/lit8 v0, v0, 0x8

    goto :goto_3

    :cond_9
    const/16 v23, 0x2

    const-wide v18, 0xff2a2a2eL

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x78

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x1

    const-wide v18, 0xffffa000L

    const/16 v21, 0x2

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x2

    const-wide v18, 0xffffd54aL

    const/16 v20, 0x14

    const/16 v21, 0x3

    const/16 v22, 0xe

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v20, 0x56

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x22

    const-wide v18, 0xff1d1d22L

    const/16 v20, 0x6

    const/16 v21, 0x16

    const/16 v22, 0x1a

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x1

    const-wide v18, 0xffffa000L

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v21, 0x37

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x2

    const/16 v20, 0x9

    const/16 v21, 0x1c

    const/16 v22, 0x14

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x1

    const-wide v18, 0xff8e8e93L

    const/16 v21, 0x22

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v21, 0x26

    const/16 v22, 0xe

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v21, 0x2a

    const/16 v22, 0x11

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x22

    const-wide v18, 0xff1d1d22L

    const/16 v20, 0x58

    const/16 v21, 0x16

    const/16 v22, 0x1a

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x1

    const-wide v18, 0xffffa000L

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v21, 0x37

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x6

    const-wide v18, 0xffff383cL

    const/16 v20, 0x62

    const/16 v21, 0x1d

    const/16 v22, 0x6

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x1

    const-wide v18, 0xfff2f2f7L

    const/16 v20, 0x63

    const/16 v21, 0x1e

    const/16 v22, 0x4

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const-wide v18, 0xff8e8e93L

    const/16 v20, 0x5b

    const/16 v21, 0x2a

    const/16 v22, 0x14

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v21, 0x2e

    const/16 v22, 0xe

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x40

    const-wide v18, 0xff2a1c10L

    const/16 v20, 0x0

    const/16 v21, 0xb0

    const/16 v22, 0x78

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v23, 0x2

    const-wide v18, 0xffffa000L

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v0, 0xb4

    :goto_5
    if-ge v0, v8, :cond_b

    const/16 v22, 0x78

    const/16 v23, 0x1

    const-wide v18, 0xff3a2616L

    const/16 v20, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    move/from16 v21, v0

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    div-int/lit8 v12, v0, 0x6

    rem-int/2addr v12, v3

    mul-int/lit8 v12, v12, 0xc

    :goto_6
    if-ge v12, v7, :cond_a

    const-wide v18, 0xff3a2616L

    const/16 v22, 0x1

    const/16 v23, 0x6

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    move/from16 v20, v12

    move/from16 v21, v0

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    add-int/lit8 v12, v12, 0x18

    goto :goto_6

    :cond_a
    add-int/lit8 v0, v0, 0x6

    goto :goto_5

    :cond_b
    const/16 v22, 0x4

    const/16 v23, 0x40

    const-wide v18, 0xffc77a00L

    const/16 v20, 0x3a

    const/16 v21, 0xb0

    move-object/from16 v16, v2

    move-object/from16 v17, v9

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    const/16 v22, 0x2

    const-wide v18, 0xffffa000L

    const/16 v20, 0x3b

    invoke-static/range {v16 .. v23}, LS2/m;->a(Landroid/graphics/Paint;Landroid/graphics/Canvas;JIIII)V

    new-instance v0, LO0/g;

    invoke-direct {v0, v6}, LO0/g;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v6, v0

    :cond_c
    move-object v2, v6

    check-cast v2, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_d

    sget-object v0, LS2/a;->a:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    move-object v6, v0

    check-cast v6, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_e

    sget-object v0, LS2/a;->b:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object v7, v0

    check-cast v7, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_f

    sget-object v0, LS2/a;->c:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object v8, v0

    check-cast v8, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_10

    sget-object v0, LS2/a;->d:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object v9, v0

    check-cast v9, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_11

    sget-object v0, LS2/a;->e:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    move-object v3, v0

    check-cast v3, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_12

    sget-object v0, LS2/a;->f:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object v12, v0

    check-cast v12, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_13

    sget-object v0, LS2/a;->g:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    move-object/from16 v28, v0

    check-cast v28, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_14

    sget-object v0, LS2/a;->h:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object/from16 v29, v0

    check-cast v29, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_15

    sget-object v0, LS2/a;->i:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object/from16 v30, v0

    check-cast v30, LO0/g;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_16

    sget-object v0, LS2/a;->j:Ljava/util/List;

    invoke-static {v0}, LS2/m;->b(Ljava/util/List;)LO0/g;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object/from16 v31, v0

    check-cast v31, LO0/g;

    const/4 v0, 0x1

    const/4 v13, 0x0

    invoke-static {v13, v14, v13, v0}, Lr1/D;->j(ILv0/r;II)Lr1/L;

    move-result-object v32

    and-int/lit8 v0, v1, 0xe

    const/4 v1, 0x4

    if-ne v0, v1, :cond_17

    const/4 v0, 0x1

    goto :goto_7

    :cond_17
    const/4 v0, 0x0

    :goto_7
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_19

    if-ne v1, v5, :cond_18

    goto :goto_8

    :cond_18
    const/4 v0, 0x0

    goto :goto_9

    :cond_19
    :goto_8
    new-instance v1, LS2/c;

    const/4 v0, 0x0

    invoke-direct {v1, v15, v10, v0}, LS2/c;-><init>(LK4/a;Lv0/d0;I)V

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_9
    check-cast v1, LK4/a;

    const/4 v13, 0x1

    invoke-static {v0, v1, v14, v0, v13}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    invoke-virtual {v10}, Lv0/d0;->h()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LS2/b;

    invoke-virtual {v14, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v16, :cond_1a

    if-ne v13, v5, :cond_1b

    :cond_1a
    new-instance v13, LS2/i;

    const/16 v23, 0x0

    move-object/from16 v16, v13

    move-object/from16 v17, v11

    move-object/from16 v18, v4

    move-object/from16 v19, v10

    move-object/from16 v20, v27

    move-object/from16 v21, v25

    move-object/from16 v22, v26

    invoke-direct/range {v16 .. v23}, LS2/i;-><init>(Landroid/content/Context;Lv0/Y;Lv0/d0;Lv0/e0;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v14, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v13, LK4/e;

    invoke-static {v0, v1, v13, v14}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    sget-object v0, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    move-object/from16 v16, v10

    move-object v13, v11

    sget-wide v10, LO0/u;->b:J

    sget-object v1, LO0/q;->a:LO0/L;

    invoke-static {v0, v10, v11, v1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v21

    new-instance v11, LS2/f;

    move-object v0, v11

    move-object v1, v4

    move-object v4, v12

    move-object/from16 v5, v28

    move-object/from16 v10, v31

    move-object/from16 v18, v13

    move-object v13, v11

    move-object/from16 v11, v32

    move-object/from16 v12, v29

    move-object/from16 v33, v13

    move-object/from16 v13, v30

    move-object/from16 v14, p0

    move-object/from16 v15, v27

    move-object/from16 v17, v24

    move-object/from16 v19, v26

    move-object/from16 v20, v25

    invoke-direct/range {v0 .. v20}, LS2/f;-><init>(Lv0/Y;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;LO0/g;Lr1/L;LO0/g;LO0/g;LK4/a;Lv0/e0;Lv0/d0;LL2/j;Landroid/content/Context;Lv0/Y;Lv0/Y;)V

    const v0, -0x34437207    # -2.4714226E7f

    move-object/from16 v7, p1

    move-object/from16 v1, v33

    invoke-static {v0, v1, v7}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v5, 0xc06

    const/4 v6, 0x6

    move-object/from16 v0, v21

    move-object/from16 v4, p1

    invoke-static/range {v0 .. v6}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    goto :goto_a

    :cond_1c
    move-object v7, v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_1d

    new-instance v1, LR2/u;

    const/4 v4, 0x1

    move-object/from16 v2, p0

    move/from16 v3, p2

    invoke-direct {v1, v2, v3, v4}, LR2/u;-><init>(LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_1d
    return-void
.end method

.method public static final b(LQ0/d;FLO0/g;FF)V
    .locals 17

    move-object/from16 v1, p2

    mul-float v0, p3, p1

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    mul-float v2, p4, p1

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    int-to-long v3, v0

    const/16 v0, 0x20

    shl-long/2addr v3, v0

    int-to-long v5, v2

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    or-long v9, v3, v5

    iget-object v2, v1, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p1

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    iget-object v3, v1, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p1

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v3

    int-to-long v4, v2

    shl-long/2addr v4, v0

    int-to-long v2, v3

    and-long/2addr v2, v7

    or-long v11, v4, v2

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1e6

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-wide v6, v9

    move-wide v8, v11

    move v10, v15

    move-object v11, v13

    move v12, v14

    move/from16 v13, v16

    invoke-static/range {v0 .. v13}, LQ0/d;->u0(LQ0/d;LO0/g;JJJJFLO0/n;II)V

    return-void
.end method

.method public static final c(Ljava/lang/String;LK4/a;Lv0/r;I)V
    .locals 30

    move-object/from16 v8, p0

    move-object/from16 v7, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    const v0, 0x1dfb79cf

    invoke-virtual {v4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v5, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v4, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v5

    goto :goto_1

    :cond_1
    move v0, v5

    :goto_1
    and-int/lit8 v1, v5, 0x30

    const/4 v2, 0x1

    const/16 v3, 0x10

    if-nez v1, :cond_3

    invoke-virtual {v4, v2}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v5, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v4, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v6, 0x92

    const/4 v9, 0x0

    if-eq v1, v6, :cond_6

    move v1, v2

    goto :goto_4

    :cond_6
    move v1, v9

    :goto_4
    and-int/lit8 v6, v0, 0x1

    invoke-virtual {v4, v6, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, LH0/n;->a:LH0/n;

    const v6, 0x3f333333    # 0.7f

    invoke-static {v1, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v6

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static {v6, v9, v11, v7, v10}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v6

    sget-object v10, LS2/k;->c:Le0/c;

    sget-wide v11, LS2/k;->b:J

    invoke-static {v6, v11, v12, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v6

    invoke-interface {v6, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    const/16 v6, 0xe

    int-to-float v10, v6

    const/4 v11, 0x0

    invoke-static {v11, v10, v2, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v1

    sget-object v10, LH0/c;->M:LH0/h;

    invoke-static {v10, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v9

    iget-wide v10, v4, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v1, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v12, Lg1/k;->f:Lg1/j;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v13, v4, Lv0/r;->S:Z

    if-eqz v13, :cond_7

    invoke-virtual {v4, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_7
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_5
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v9, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v11, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v4, Lv0/r;->S:Z

    if-nez v11, :cond_8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    :cond_8
    invoke-static {v10, v4, v10, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_9
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v1, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v21, Lv1/n;->K:Lv1/A;

    sget-object v25, Lv1/y;->O:Lv1/y;

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v26

    sget-wide v28, LO0/u;->b:J

    const v1, 0x30c00

    and-int/2addr v0, v6

    or-int v22, v0, v1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/4 v1, 0x0

    const/4 v6, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v23, 0x0

    const v24, 0x1ff92

    move-object/from16 v0, p0

    move-wide/from16 v2, v28

    move-wide/from16 v4, v26

    move-object/from16 v7, v25

    move-object/from16 v8, v21

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_a
    move-object v0, v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_b

    new-instance v1, LI2/g;

    const/4 v2, 0x1

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v1, v3, v4, v5, v2}, LI2/g;-><init>(Ljava/lang/String;LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final d(Ljava/lang/String;I[IILK4/c;Lv0/r;I)V
    .locals 46

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v0, p5

    move/from16 v1, p6

    const v6, -0x5cd5947a

    invoke-virtual {v0, v6}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v6, v1, 0x6

    move-object/from16 v14, p0

    if-nez v6, :cond_1

    invoke-virtual {v0, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v1

    goto :goto_1

    :cond_1
    move v6, v1

    :goto_1
    and-int/lit8 v7, v1, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->d(I)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v6, v7

    :cond_3
    and-int/lit16 v7, v1, 0x180

    if-nez v7, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x100

    goto :goto_3

    :cond_4
    const/16 v7, 0x80

    :goto_3
    or-int/2addr v6, v7

    :cond_5
    and-int/lit16 v7, v1, 0xc00

    if-nez v7, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->d(I)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_4

    :cond_6
    const/16 v7, 0x400

    :goto_4
    or-int/2addr v6, v7

    :cond_7
    and-int/lit16 v7, v1, 0x6000

    if-nez v7, :cond_9

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const/16 v7, 0x4000

    goto :goto_5

    :cond_8
    const/16 v7, 0x2000

    :goto_5
    or-int/2addr v6, v7

    :cond_9
    move v10, v6

    and-int/lit16 v6, v10, 0x2493

    const/16 v7, 0x2492

    if-eq v6, v7, :cond_a

    const/4 v6, 0x1

    goto :goto_6

    :cond_a
    const/4 v6, 0x0

    :goto_6
    and-int/lit8 v7, v10, 0x1

    invoke-virtual {v0, v7, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_1f

    array-length v6, v3

    if-lt v2, v6, :cond_b

    const/16 v31, 0x1

    goto :goto_7

    :cond_b
    const/16 v31, 0x0

    :goto_7
    if-eqz v31, :cond_c

    const/4 v9, 0x0

    goto :goto_8

    :cond_c
    aget v6, v3, v2

    move v9, v6

    :goto_8
    if-nez v31, :cond_d

    if-lt v4, v9, :cond_d

    const/4 v6, 0x1

    goto :goto_9

    :cond_d
    const/4 v6, 0x0

    :goto_9
    sget-object v15, LH0/n;->a:LH0/n;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v15, v7}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v12

    sget-wide v13, LS2/k;->a:J

    sget-object v11, LS2/k;->c:Le0/c;

    invoke-static {v12, v13, v14, v11}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v12

    const-wide/high16 v13, 0x3ff8000000000000L    # 1.5

    double-to-float v13, v13

    if-eqz v6, :cond_e

    sget-wide v16, LS2/k;->b:J

    :goto_a
    move/from16 v33, v9

    move-wide/from16 v8, v16

    goto :goto_b

    :cond_e
    const-wide v16, 0xff3a3a3cL

    invoke-static/range {v16 .. v17}, LO0/q;->d(J)J

    move-result-wide v16

    goto :goto_a

    :goto_b
    invoke-static {v12, v13, v8, v9, v11}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v8

    const/16 v9, 0xe

    int-to-float v9, v9

    const/16 v11, 0xa

    int-to-float v11, v11

    invoke-static {v8, v9, v11}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v8

    sget-object v9, LH0/c;->S:LH0/g;

    sget-object v11, LY/i;->a:LY/b;

    const/16 v12, 0x30

    invoke-static {v11, v9, v0, v12}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v9

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v8, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v8

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v14, v0, Lv0/r;->S:Z

    if-eqz v14, :cond_f

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_f
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_c
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v0, Lv0/r;->S:Z

    if-nez v7, :cond_10

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    :cond_10
    invoke-static {v11, v0, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_11
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v7, 0x3f800000    # 1.0f

    float-to-double v4, v7

    const-wide/16 v17, 0x0

    cmpl-double v4, v4, v17

    if-lez v4, :cond_12

    goto :goto_d

    :cond_12
    const-string v4, "invalid weight; must be greater than zero"

    invoke-static {v4}, LZ/a;->a(Ljava/lang/String;)V

    :goto_d
    new-instance v4, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v5, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v7, v5}, LO3/y3;->b(FF)F

    move-result v5

    const/4 v8, 0x1

    invoke-direct {v4, v5, v8}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    sget-object v5, LY/i;->c:LY/d;

    sget-object v7, LH0/c;->U:LH0/f;

    const/4 v11, 0x0

    invoke-static {v5, v7, v0, v11}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    move-object/from16 v16, v12

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_13

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_e

    :cond_13
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_e
    invoke-static {v14, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v9, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-nez v5, :cond_14

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15

    :cond_14
    move-object/from16 v5, v16

    goto :goto_f

    :cond_15
    move-object/from16 v5, v16

    goto :goto_10

    :goto_f
    invoke-static {v7, v0, v7, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :goto_10
    invoke-static {v1, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lv1/n;->K:Lv1/A;

    sget-object v34, Lv1/y;->O:Lv1/y;

    const/16 v35, 0xd

    invoke-static/range {v35 .. v35}, LO3/D;->b(I)J

    move-result-wide v36

    sget-wide v38, LO0/u;->c:J

    and-int/lit8 v7, v10, 0xe

    const v11, 0x30d80

    or-int v28, v7, v11

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object v11, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v29, 0x0

    const v30, 0x1ff92

    move/from16 v40, v6

    move-object/from16 v6, p0

    move-object/from16 v42, v9

    move/from16 v41, v33

    move-wide/from16 v8, v38

    move/from16 v32, v10

    move-object/from16 v43, v11

    move-wide/from16 v10, v36

    move-object/from16 v44, v13

    move-object/from16 v13, v34

    move-object/from16 v45, v14

    move-object v14, v4

    move-object/from16 v27, p5

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const-string v6, "\u25a0"

    invoke-static {v2, v6}, LS4/q;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    array-length v7, v3

    sub-int/2addr v7, v2

    const-string v8, "\u25a1"

    invoke-static {v7, v8}, LS4/q;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v14, 0xc

    invoke-static {v14}, LO3/D;->b(I)J

    move-result-wide v10

    const/16 v28, 0xd80

    const/4 v7, 0x0

    sget-wide v36, LS2/k;->b:J

    move-wide/from16 v8, v36

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    const v30, 0x1ffb2

    move-object v14, v4

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v14, 0x1

    invoke-virtual {v0, v14}, Lv0/r;->p(Z)V

    move/from16 v11, v40

    invoke-virtual {v0, v11}, Lv0/r;->g(Z)Z

    move-result v6

    const v7, 0xe000

    and-int v7, v32, v7

    const/16 v8, 0x4000

    if-ne v7, v8, :cond_16

    move v7, v14

    goto :goto_11

    :cond_16
    const/4 v7, 0x0

    :goto_11
    or-int/2addr v6, v7

    move/from16 v7, v41

    invoke-virtual {v0, v7}, Lv0/r;->d(I)Z

    move-result v8

    or-int/2addr v6, v8

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_18

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v8, v6, :cond_17

    goto :goto_12

    :cond_17
    move-object/from16 v13, p4

    goto :goto_13

    :cond_18
    :goto_12
    new-instance v8, LS2/d;

    move-object/from16 v13, p4

    invoke-direct {v8, v11, v13, v7}, LS2/d;-><init>(ZLK4/c;I)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_13
    check-cast v8, LK4/a;

    const/4 v6, 0x3

    const/4 v9, 0x0

    move-object/from16 v12, v43

    const/4 v10, 0x0

    invoke-static {v12, v10, v9, v8, v6}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v6

    if-eqz v11, :cond_19

    :goto_14
    move-wide/from16 v8, v36

    goto :goto_15

    :cond_19
    const-wide v8, 0xff2a2a2eL

    invoke-static {v8, v9}, LO0/q;->d(J)J

    move-result-wide v36

    goto :goto_14

    :goto_15
    const/4 v12, 0x6

    int-to-float v12, v12

    new-instance v15, Le0/d;

    invoke-direct {v15, v12}, Le0/d;-><init>(F)V

    new-instance v12, Le0/c;

    invoke-direct {v12, v15, v15, v15, v15}, Le0/a;-><init>(Le0/b;Le0/b;Le0/b;Le0/b;)V

    invoke-static {v6, v8, v9, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v6

    const/16 v8, 0xc

    int-to-float v8, v8

    const/16 v9, 0x8

    int-to-float v9, v9

    invoke-static {v6, v8, v9}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v6

    sget-object v8, LH0/c;->I:LH0/h;

    invoke-static {v8, v10}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_1a

    move-object/from16 v12, v44

    invoke-virtual {v0, v12}, Lv0/r;->k(LK4/a;)V

    :goto_16
    move-object/from16 v12, v45

    goto :goto_17

    :cond_1a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    goto :goto_16

    :goto_17
    invoke-static {v12, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v8, v42

    invoke-static {v8, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-nez v8, :cond_1b

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1c

    :cond_1b
    invoke-static {v9, v0, v9, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1c
    invoke-static {v1, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v31, :cond_1d

    const-string v1, "max"

    :goto_18
    move-object v6, v1

    goto :goto_19

    :cond_1d
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_18

    :goto_19
    invoke-static/range {v35 .. v35}, LO3/D;->b(I)J

    move-result-wide v31

    if-eqz v11, :cond_1e

    sget-wide v7, LO0/u;->b:J

    :goto_1a
    move-wide v8, v7

    goto :goto_1b

    :cond_1e
    sget-wide v7, LO2/a;->j:J

    goto :goto_1a

    :goto_1b
    const/16 v26, 0x0

    const v28, 0x30c00

    const/4 v7, 0x0

    const/4 v12, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v29, 0x0

    const v30, 0x1ff92

    move-wide/from16 v10, v31

    move-object/from16 v13, v34

    move v1, v14

    move-object v14, v4

    move-object/from16 v27, p5

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_1c

    :cond_1f
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_1c
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_20

    new-instance v8, LS2/e;

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LS2/e;-><init>(Ljava/lang/String;I[IILK4/c;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_20
    return-void
.end method

.method public static final e(LQ0/d;Lr1/L;Ljava/lang/String;FFJF)V
    .locals 23

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {p4 .. p4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    const-wide v5, 0xffffffffL

    and-long/2addr v2, v5

    or-long/2addr v0, v2

    move-object/from16 v2, p0

    move/from16 v3, p7

    invoke-interface {v2, v3}, LD1/c;->D0(F)J

    move-result-wide v10

    sget-object v13, Lv1/n;->K:Lv1/A;

    sget-object v12, Lv1/y;->O:Lv1/y;

    new-instance v3, Lr1/N;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const v22, 0xffffd8

    move-object v7, v3

    move-wide/from16 v8, p5

    invoke-direct/range {v7 .. v22}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    new-instance v8, Lr1/g;

    move-object/from16 v7, p2

    invoke-direct {v8, v7}, Lr1/g;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p0 .. p0}, LQ0/d;->a()J

    move-result-wide v9

    shr-long/2addr v9, v4

    long-to-int v7, v9

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    shr-long v9, v0, v4

    long-to-int v4, v9

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    sub-float/2addr v7, v9

    float-to-double v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-float v7, v9

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-interface/range {p0 .. p0}, LQ0/d;->a()J

    move-result-wide v9

    and-long/2addr v9, v5

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    and-long/2addr v0, v5

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr v9, v1

    float-to-double v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v5, 0x0

    invoke-static {v5, v7, v5, v1}, LD1/b;->a(IIII)J

    move-result-wide v13

    invoke-interface/range {p0 .. p0}, LQ0/d;->getLayoutDirection()LD1/m;

    move-result-object v15

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const v12, 0x7fffffff

    const/16 v19, 0x620

    move-object/from16 v7, p1

    move-object v9, v3

    move-object/from16 v16, p0

    invoke-static/range {v7 .. v19}, Lr1/L;->b(Lr1/L;Lr1/g;Lr1/N;IZIJLD1/m;LD1/c;Lv1/m;ZI)Lr1/J;

    move-result-object v1

    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v3

    invoke-virtual {v3}, LB/d;->s()J

    move-result-wide v5

    invoke-virtual {v3}, LB/d;->j()LO0/s;

    move-result-object v7

    invoke-interface {v7}, LO0/s;->g()V

    :try_start_0
    iget-object v7, v3, LB/d;->J:Ljava/lang/Object;

    check-cast v7, LC/f;

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-virtual {v7, v4, v0}, LC/f;->x(FF)V

    invoke-static {v7, v1}, Lr1/D;->c(LC/f;Lr1/J;)V

    iget-object v8, v1, Lr1/J;->b:Lr1/o;

    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v9

    const/4 v14, 0x0

    const/16 v16, 0x1e

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v16}, Lr1/o;->j(Lr1/o;LO0/s;JLO0/O;LC1/l;LQ0/c;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v3, v5, v6}, LA/f;->v(LB/d;J)V

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v3, v5, v6}, LA/f;->v(LB/d;J)V

    throw v0
.end method
