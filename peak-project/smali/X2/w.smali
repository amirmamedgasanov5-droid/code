.class public abstract LX2/w;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/List;

.field public static final b:Ljava/util/List;

.field public static final c:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .locals 34

    new-instance v7, LX2/S;

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v6, 0x41100000    # 9.0f

    const-string v1, "head"

    const/high16 v2, 0x42240000    # 41.0f

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v1, LX2/S;

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x40400000    # 3.0f

    const-string v9, "traps"

    const/high16 v10, 0x42280000    # 42.0f

    const/high16 v11, 0x41c00000    # 24.0f

    const/high16 v12, 0x41800000    # 16.0f

    move-object v8, v1

    invoke-direct/range {v8 .. v14}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v2, LX2/S;

    const/high16 v20, 0x41500000    # 13.0f

    const/high16 v21, 0x40c00000    # 6.0f

    const-string v16, "shoulders"

    const/high16 v17, 0x41a80000    # 21.0f

    const/high16 v18, 0x41f00000    # 30.0f

    const/high16 v19, 0x41600000    # 14.0f

    move-object v15, v2

    invoke-direct/range {v15 .. v21}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v3, LX2/S;

    const/high16 v13, 0x41500000    # 13.0f

    const/high16 v14, 0x40c00000    # 6.0f

    const-string v9, "shoulders"

    const/high16 v10, 0x42820000    # 65.0f

    const/high16 v11, 0x41f00000    # 30.0f

    const/high16 v12, 0x41600000    # 14.0f

    move-object v8, v3

    invoke-direct/range {v8 .. v14}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v4, LX2/S;

    const/high16 v20, 0x41c00000    # 24.0f

    const-string v16, "chest"

    const/high16 v17, 0x42100000    # 36.0f

    const/high16 v18, 0x42000000    # 32.0f

    const/high16 v19, 0x41e00000    # 28.0f

    move-object v15, v4

    invoke-direct/range {v15 .. v21}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v5, LX2/S;

    const/high16 v13, 0x42200000    # 40.0f

    const/high16 v14, 0x40a00000    # 5.0f

    const-string v9, "abs"

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v11, 0x42680000    # 58.0f

    const/high16 v12, 0x41a00000    # 20.0f

    move-object v8, v5

    invoke-direct/range {v8 .. v14}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v6, LX2/S;

    const/high16 v20, 0x41d00000    # 26.0f

    const/high16 v21, 0x40800000    # 4.0f

    const-string v16, "biceps"

    const/high16 v17, 0x41880000    # 17.0f

    const/high16 v18, 0x42340000    # 45.0f

    const/high16 v19, 0x41100000    # 9.0f

    move-object v15, v6

    invoke-direct/range {v15 .. v21}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v15, LX2/S;

    const/high16 v13, 0x41d00000    # 26.0f

    const/high16 v14, 0x40800000    # 4.0f

    const-string v9, "biceps"

    const/high16 v10, 0x42940000    # 74.0f

    const/high16 v11, 0x42340000    # 45.0f

    const/high16 v12, 0x41100000    # 9.0f

    move-object v8, v15

    invoke-direct/range {v8 .. v14}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v8, LX2/S;

    const/high16 v21, 0x41e00000    # 28.0f

    const/high16 v22, 0x40800000    # 4.0f

    const-string v17, "forearms"

    const/high16 v18, 0x41600000    # 14.0f

    const/high16 v19, 0x42920000    # 73.0f

    const/high16 v20, 0x41100000    # 9.0f

    move-object/from16 v16, v8

    invoke-direct/range {v16 .. v22}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v9, LX2/S;

    const/high16 v28, 0x41e00000    # 28.0f

    const/high16 v29, 0x40800000    # 4.0f

    const-string v24, "forearms"

    const/high16 v25, 0x429a0000    # 77.0f

    const/high16 v26, 0x42920000    # 73.0f

    const/high16 v27, 0x41100000    # 9.0f

    move-object/from16 v23, v9

    invoke-direct/range {v23 .. v29}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v10, LX2/S;

    const/high16 v21, 0x42480000    # 50.0f

    const/high16 v22, 0x40c00000    # 6.0f

    const-string v17, "quads"

    const/high16 v18, 0x42080000    # 34.0f

    const/high16 v19, 0x42cc0000    # 102.0f

    const/high16 v20, 0x41700000    # 15.0f

    move-object/from16 v16, v10

    invoke-direct/range {v16 .. v22}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v11, LX2/S;

    const/high16 v28, 0x42480000    # 50.0f

    const/high16 v29, 0x40c00000    # 6.0f

    const-string v24, "quads"

    const/high16 v25, 0x424c0000    # 51.0f

    const/high16 v26, 0x42cc0000    # 102.0f

    const/high16 v27, 0x41700000    # 15.0f

    move-object/from16 v23, v11

    invoke-direct/range {v23 .. v29}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v12, LX2/S;

    const/high16 v21, 0x42180000    # 38.0f

    const/high16 v22, 0x40a00000    # 5.0f

    const-string v17, "calves"

    const/high16 v18, 0x420c0000    # 35.0f

    const/high16 v19, 0x431a0000    # 154.0f

    const/high16 v20, 0x41500000    # 13.0f

    move-object/from16 v16, v12

    invoke-direct/range {v16 .. v22}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v13, LX2/S;

    const/high16 v28, 0x42180000    # 38.0f

    const/high16 v29, 0x40a00000    # 5.0f

    const-string v24, "calves"

    const/high16 v25, 0x42500000    # 52.0f

    const/high16 v26, 0x431a0000    # 154.0f

    const/high16 v27, 0x41500000    # 13.0f

    move-object/from16 v23, v13

    invoke-direct/range {v23 .. v29}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    move-object v7, v15

    filled-new-array/range {v0 .. v13}, [LX2/S;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LX2/w;->a:Ljava/util/List;

    new-instance v0, LX2/S;

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v7, 0x41100000    # 9.0f

    const-string v2, "head"

    const/high16 v3, 0x42240000    # 41.0f

    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v5, 0x41900000    # 18.0f

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v2, LX2/S;

    const/high16 v13, 0x41600000    # 14.0f

    const/high16 v14, 0x40a00000    # 5.0f

    const-string v9, "traps"

    const/high16 v10, 0x42180000    # 38.0f

    const/high16 v11, 0x41c00000    # 24.0f

    const/high16 v12, 0x41c00000    # 24.0f

    move-object v8, v2

    invoke-direct/range {v8 .. v14}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v3, LX2/S;

    const/high16 v21, 0x40c00000    # 6.0f

    const-string v16, "shoulders"

    const/high16 v17, 0x41a80000    # 21.0f

    const/high16 v18, 0x41f00000    # 30.0f

    const/high16 v19, 0x41600000    # 14.0f

    move-object v15, v3

    invoke-direct/range {v15 .. v21}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v11, LX2/S;

    const/high16 v9, 0x41500000    # 13.0f

    const/high16 v10, 0x40c00000    # 6.0f

    const-string v5, "shoulders"

    const/high16 v6, 0x42820000    # 65.0f

    const/high16 v7, 0x41f00000    # 30.0f

    const/high16 v8, 0x41600000    # 14.0f

    move-object v4, v11

    invoke-direct/range {v4 .. v10}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v5, LX2/S;

    const/high16 v17, 0x42180000    # 38.0f

    const/high16 v18, 0x40c00000    # 6.0f

    const-string v13, "back"

    const/high16 v14, 0x42080000    # 34.0f

    const/high16 v15, 0x42200000    # 40.0f

    const/high16 v16, 0x42000000    # 32.0f

    move-object v12, v5

    invoke-direct/range {v12 .. v18}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v6, LX2/S;

    const/high16 v24, 0x41800000    # 16.0f

    const/high16 v25, 0x40a00000    # 5.0f

    const-string v20, "back"

    const/high16 v21, 0x42180000    # 38.0f

    const/high16 v22, 0x42a00000    # 80.0f

    const/high16 v23, 0x41c00000    # 24.0f

    move-object/from16 v19, v6

    invoke-direct/range {v19 .. v25}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v7, LX2/S;

    const/high16 v17, 0x41d00000    # 26.0f

    const/high16 v18, 0x40800000    # 4.0f

    const-string v13, "triceps"

    const/high16 v14, 0x41880000    # 17.0f

    const/high16 v15, 0x42340000    # 45.0f

    const/high16 v16, 0x41100000    # 9.0f

    move-object v12, v7

    invoke-direct/range {v12 .. v18}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v8, LX2/S;

    const/high16 v24, 0x41d00000    # 26.0f

    const/high16 v25, 0x40800000    # 4.0f

    const-string v20, "triceps"

    const/high16 v21, 0x42940000    # 74.0f

    const/high16 v22, 0x42340000    # 45.0f

    const/high16 v23, 0x41100000    # 9.0f

    move-object/from16 v19, v8

    invoke-direct/range {v19 .. v25}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v9, LX2/S;

    const/high16 v17, 0x41e00000    # 28.0f

    const-string v13, "forearms"

    const/high16 v14, 0x41600000    # 14.0f

    const/high16 v15, 0x42920000    # 73.0f

    move-object v12, v9

    invoke-direct/range {v12 .. v18}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v10, LX2/S;

    const/high16 v24, 0x41e00000    # 28.0f

    const-string v20, "forearms"

    const/high16 v21, 0x429a0000    # 77.0f

    const/high16 v22, 0x42920000    # 73.0f

    move-object/from16 v19, v10

    invoke-direct/range {v19 .. v25}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v19, LX2/S;

    const/high16 v17, 0x41900000    # 18.0f

    const/high16 v18, 0x40e00000    # 7.0f

    const-string v13, "glutes"

    const/high16 v14, 0x42080000    # 34.0f

    const/high16 v15, 0x42c40000    # 98.0f

    const/high16 v16, 0x42000000    # 32.0f

    move-object/from16 v12, v19

    invoke-direct/range {v12 .. v18}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v12, LX2/S;

    const/high16 v25, 0x42080000    # 34.0f

    const/high16 v26, 0x40c00000    # 6.0f

    const-string v21, "hamstrings"

    const/high16 v22, 0x42080000    # 34.0f

    const/high16 v23, 0x42ec0000    # 118.0f

    const/high16 v24, 0x41700000    # 15.0f

    move-object/from16 v20, v12

    invoke-direct/range {v20 .. v26}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v13, LX2/S;

    const/high16 v32, 0x42080000    # 34.0f

    const/high16 v33, 0x40c00000    # 6.0f

    const-string v28, "hamstrings"

    const/high16 v29, 0x424c0000    # 51.0f

    const/high16 v30, 0x42ec0000    # 118.0f

    const/high16 v31, 0x41700000    # 15.0f

    move-object/from16 v27, v13

    invoke-direct/range {v27 .. v33}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v14, LX2/S;

    const/high16 v25, 0x42180000    # 38.0f

    const/high16 v26, 0x40a00000    # 5.0f

    const-string v21, "calves"

    const/high16 v22, 0x420c0000    # 35.0f

    const/high16 v23, 0x431a0000    # 154.0f

    const/high16 v24, 0x41500000    # 13.0f

    move-object/from16 v20, v14

    invoke-direct/range {v20 .. v26}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    new-instance v15, LX2/S;

    const/high16 v32, 0x42180000    # 38.0f

    const/high16 v33, 0x40a00000    # 5.0f

    const-string v28, "calves"

    const/high16 v29, 0x42500000    # 52.0f

    const/high16 v30, 0x431a0000    # 154.0f

    const/high16 v31, 0x41500000    # 13.0f

    move-object/from16 v27, v15

    invoke-direct/range {v27 .. v33}, LX2/S;-><init>(Ljava/lang/String;FFFFF)V

    move-object/from16 v11, v19

    filled-new-array/range {v1 .. v15}, [LX2/S;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LX2/w;->b:Ljava/util/List;

    const-string v5, "traps"

    const-string v6, "calves"

    const-string v1, "back"

    const-string v2, "triceps"

    const-string v3, "hamstrings"

    const-string v4, "glutes"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ly4/z;->c([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LX2/w;->c:Ljava/util/Set;

    return-void
.end method

.method public static final a(Ljava/lang/String;LH0/q;Lv0/r;I)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v15, p2

    move/from16 v14, p3

    const/4 v13, 0x0

    const/4 v11, 0x1

    const/16 v2, 0x30

    const-string v3, "name"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v3, 0xf6df967

    invoke-virtual {v15, v3}, Lv0/r;->b0(I)Lv0/r;

    const/4 v3, 0x6

    and-int/lit8 v4, v14, 0x6

    const/4 v6, 0x4

    if-nez v4, :cond_1

    invoke-virtual {v15, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v14

    goto :goto_1

    :cond_1
    move v4, v14

    :goto_1
    and-int/lit8 v7, v14, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v4, v7

    :cond_3
    and-int/lit8 v7, v4, 0x13

    const/16 v8, 0x12

    if-eq v7, v8, :cond_4

    move v7, v11

    goto :goto_3

    :cond_4
    move v7, v13

    :goto_3
    and-int/lit8 v8, v4, 0x1

    invoke-virtual {v15, v8, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_1f

    sget-object v7, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v15, v7}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/Context;

    const/16 v8, 0xe

    and-int/2addr v4, v8

    if-ne v4, v6, :cond_5

    move v9, v11

    goto :goto_4

    :cond_5
    move v9, v13

    :goto_4
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-nez v9, :cond_6

    if-ne v10, v12, :cond_7

    :cond_6
    invoke-static {v7, v0}, LX2/t;->a(Landroid/content/Context;Ljava/lang/String;)LX2/s;

    move-result-object v10

    invoke-virtual {v15, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v10, LX2/s;

    sget-object v9, LH0/c;->M:LH0/h;

    sget-object v2, LO0/q;->a:LO0/L;

    const/16 v8, 0x1c

    const/4 v5, 0x0

    if-eqz v10, :cond_10

    iget-object v11, v10, LX2/s;->a:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_10

    const v11, -0x712a0f37

    invoke-virtual {v15, v11}, Lv0/r;->Z(I)V

    if-ne v4, v6, :cond_8

    const/4 v4, 0x1

    goto :goto_5

    :cond_8
    move v4, v13

    :goto_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_9

    if-ne v6, v12, :cond_a

    :cond_9
    new-instance v6, Lv0/d0;

    invoke-direct {v6, v13}, Lv0/d0;-><init>(I)V

    invoke-virtual {v15, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v6, Lv0/d0;

    invoke-virtual {v15, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v15, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v4, v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v4, :cond_b

    if-ne v11, v12, :cond_c

    :cond_b
    new-instance v11, LX2/v;

    invoke-direct {v11, v10, v6, v5}, LX2/v;-><init>(LX2/s;Lv0/d0;LB4/d;)V

    invoke-virtual {v15, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v11, LK4/e;

    invoke-static {v11, v0, v15}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    int-to-float v4, v8

    invoke-static {v4}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {v1, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    const-wide v11, 0xfff2f2f2L

    invoke-static {v11, v12}, LO0/q;->d(J)J

    move-result-wide v11

    invoke-static {v4, v11, v12, v2}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v9, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v8, v15, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v12, v15, Lv0/r;->S:Z

    if-eqz v12, :cond_d

    invoke-virtual {v15, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_d
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-nez v9, :cond_e

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f

    :cond_e
    invoke-static {v8, v15, v8, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_f
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v6}, Lv0/d0;->h()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v4, 0x104

    invoke-static {v4, v13, v5, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    new-instance v3, LP2/j;

    const/4 v5, 0x3

    invoke-direct {v3, v10, v0, v7, v5}, LP2/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v5, 0x2fed4ace

    invoke-static {v5, v3, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v3, 0x0

    const-string v5, "exFrames"

    const/16 v8, 0x6d80

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v8}, LO3/z3;->b(Ljava/lang/Object;LH0/q;LR/z;Ljava/lang/String;LD0/g;Lv0/r;I)V

    const/4 v2, 0x1

    invoke-virtual {v15, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v15, v13}, Lv0/r;->p(Z)V

    move v3, v13

    move-object v2, v15

    goto/16 :goto_d

    :cond_10
    const v3, -0x711e8069

    invoke-virtual {v15, v3}, Lv0/r;->Z(I)V

    sget-object v3, LX2/t;->a:Ljava/util/Map;

    sget-object v3, LY2/e;->c:Lx4/k;

    invoke-virtual {v3}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, LY2/b;

    iget-object v6, v6, LY2/b;->a:Ljava/lang/String;

    invoke-static/range {p0 .. p0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x1

    invoke-static {v6, v7, v10}, LS4/q;->e(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_11

    goto :goto_7

    :cond_12
    move-object v4, v5

    :goto_7
    check-cast v4, LY2/b;

    if-eqz v4, :cond_13

    iget-object v5, v4, LY2/b;->b:Ljava/lang/String;

    :cond_13
    int-to-float v3, v8

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {v1, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-wide v6, LO2/a;->c:J

    invoke-static {v4, v6, v7, v2}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v9, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v6, v15, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v9, v15, Lv0/r;->S:Z

    if-eqz v9, :cond_14

    invoke-virtual {v15, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_14
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_8
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v7, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v15, Lv0/r;->S:Z

    if-nez v10, :cond_15

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_16

    :cond_15
    invoke-static {v6, v15, v6, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_16
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, LH0/n;->a:LH0/n;

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v3, v10, v11, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v11, v12}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v11

    const/16 v13, 0xe

    int-to-float v13, v13

    const/4 v12, 0x1

    invoke-static {v10, v13, v12, v11}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v10

    sget-object v11, LH0/c;->S:LH0/g;

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    const/16 v13, 0x36

    invoke-static {v3, v11, v15, v13}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v12, v15, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v10, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v13, v15, Lv0/r;->S:Z

    if-eqz v13, :cond_17

    invoke-virtual {v15, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_17
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_9
    invoke-static {v9, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v12, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_18

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v3, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    :cond_18
    invoke-static {v11, v15, v11, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    invoke-static {v6, v10, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-nez v5, :cond_1a

    const-string v3, "Full body"

    :goto_a
    const/high16 v10, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_1a
    move-object v3, v5

    goto :goto_a

    :goto_b
    invoke-static {v2, v10}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v10

    const/16 v11, 0x46

    int-to-float v11, v11

    invoke-static {v10, v11}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v10

    const/16 v11, 0x30

    invoke-static {v3, v10, v15, v11}, LX2/w;->c(Ljava/lang/String;LH0/q;Lv0/r;I)V

    sget-object v3, LY/i;->c:LY/d;

    sget-object v10, LH0/c;->U:LH0/f;

    const/4 v13, 0x0

    invoke-static {v3, v10, v15, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v10, v15, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v12, v15, Lv0/r;->S:Z

    if-eqz v12, :cond_1b

    invoke-virtual {v15, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_1b
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_c
    invoke-static {v9, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v11, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_1c

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    :cond_1c
    invoke-static {v10, v15, v10, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1d
    invoke-static {v6, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-nez v5, :cond_1e

    const-string v5, "full body"

    :cond_1e
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v4, LO0/u;->c:J

    const/16 v21, 0x0

    const/16 v24, 0x180

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v25, 0xc00

    const v26, 0xdffa

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v22, LO2/b;->i:Lr1/N;

    sget-wide v4, LO2/a;->j:J

    const/16 v21, 0x0

    const/16 v24, 0x6

    const-string v2, "no demo for this exercise yet"

    const/4 v3, 0x0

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

    const/16 v19, 0x2

    const/16 v20, 0x0

    const/16 v25, 0xc00

    const v26, 0xdffa

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_1f
    move v3, v13

    move-object v2, v15

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_20

    new-instance v4, LX2/u;

    move/from16 v5, p3

    invoke-direct {v4, v0, v1, v5, v3}, LX2/u;-><init>(Ljava/lang/String;LH0/q;II)V

    iput-object v4, v2, Lv0/p0;->d:LK4/e;

    :cond_20
    return-void
.end method

.method public static final b(Ljava/lang/String;Ljava/lang/String;LH0/q;Lv0/r;I)V
    .locals 9

    const-string v0, "name"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x4f72c289

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v2, p4, 0x30

    if-nez v2, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, p4, 0x180

    if-nez v2, :cond_5

    invoke-virtual {p3, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit16 v2, v0, 0x93

    const/4 v3, 0x1

    const/16 v4, 0x92

    const/4 v5, 0x0

    if-eq v2, v4, :cond_6

    move v2, v3

    goto :goto_4

    :cond_6
    move v2, v5

    :goto_4
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {p3, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_12

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p3, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    and-int/lit8 v4, v0, 0xe

    if-ne v4, v1, :cond_7

    move v4, v3

    goto :goto_5

    :cond_7
    move v4, v5

    :goto_5
    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-nez v4, :cond_8

    if-ne v6, v7, :cond_9

    :cond_8
    invoke-static {v2, p0}, LX2/t;->a(Landroid/content/Context;Ljava/lang/String;)LX2/s;

    move-result-object v6

    invoke-virtual {p3, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v6, LX2/s;

    invoke-virtual {p3, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v4, :cond_a

    if-ne v8, v7, :cond_c

    :cond_a
    if-eqz v6, :cond_b

    iget-object v4, v6, LX2/s;->a:Ljava/util/List;

    invoke-static {v4}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_b

    invoke-static {v1, v2, v4}, LX2/t;->b(ILandroid/content/Context;Ljava/lang/String;)LO0/g;

    move-result-object v1

    :goto_6
    move-object v8, v1

    goto :goto_7

    :cond_b
    const/4 v1, 0x0

    goto :goto_6

    :goto_7
    invoke-virtual {p3, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v8, LO0/g;

    sget-object v1, LO0/q;->a:LO0/L;

    const/16 v2, 0xe

    if-eqz v8, :cond_d

    const v3, 0x7bc14a9f

    invoke-virtual {p3, v3}, Lv0/r;->Z(I)V

    int-to-float v2, v2

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {p2, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    const-wide v3, 0xfff2f2f2L

    invoke-static {v3, v4}, LO0/q;->d(J)J

    move-result-wide v3

    invoke-static {v2, v3, v4, v1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    shl-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/lit16 v0, v0, 0x6000

    invoke-static {v8, p0, v1, p3, v0}, LO3/L3;->b(LO0/g;Ljava/lang/String;LH0/q;Lv0/r;I)V

    invoke-virtual {p3, v5}, Lv0/r;->p(Z)V

    goto/16 :goto_a

    :cond_d
    const v0, 0x7bc3d9dc

    invoke-virtual {p3, v0}, Lv0/r;->Z(I)V

    int-to-float v0, v2

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    invoke-static {p2, v0}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    sget-wide v6, LO2/a;->c:J

    invoke-static {v0, v6, v7, v1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    invoke-static {v1, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v6, p3, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v0, p3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {p3}, Lv0/r;->d0()V

    iget-boolean v7, p3, Lv0/r;->S:Z

    if-eqz v7, :cond_e

    invoke-virtual {p3, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_e
    invoke-virtual {p3}, Lv0/r;->n0()V

    :goto_8
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v4, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v4, p3, Lv0/r;->S:Z

    if-nez v4, :cond_f

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    :cond_f
    invoke-static {v2, p3, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-nez p1, :cond_11

    const-string v0, "Full body"

    goto :goto_9

    :cond_11
    move-object v0, p1

    :goto_9
    sget-object v1, LH0/n;->a:LH0/n;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x1e

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    const/4 v2, 0x5

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-static {v4, v2, v3, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v1

    const/16 v2, 0x30

    invoke-static {v0, v1, p3, v2}, LX2/w;->c(Ljava/lang/String;LH0/q;Lv0/r;I)V

    invoke-virtual {p3, v3}, Lv0/r;->p(Z)V

    invoke-virtual {p3, v5}, Lv0/r;->p(Z)V

    goto :goto_a

    :cond_12
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_a
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_13

    new-instance v6, LD0/d;

    const/16 v5, 0x9

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method

.method public static final c(Ljava/lang/String;LH0/q;Lv0/r;I)V
    .locals 9

    const v0, 0x645db207

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_16

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    const-string v2, "hamstrings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_5

    :cond_5
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    :goto_4
    move-object v4, v1

    goto/16 :goto_6

    :sswitch_1
    const-string v2, "forearms"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_5

    :cond_6
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_2
    const-string v2, "traps"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_5

    :cond_7
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_3
    const-string v2, "quads"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_5

    :cond_8
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_4
    const-string v2, "chest"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_5

    :cond_9
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_5
    const-string v2, "back"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_5

    :cond_a
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_6
    const-string v2, "abs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_5

    :cond_b
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_7
    const-string v2, "triceps"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_5

    :cond_c
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_8
    const-string v2, "glutes"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_5

    :cond_d
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4

    :sswitch_9
    const-string v2, "calves"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_5

    :cond_e
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto/16 :goto_4

    :sswitch_a
    const-string v2, "biceps"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_5

    :cond_f
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto/16 :goto_4

    :sswitch_b
    const-string v2, "shoulders"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    :goto_5
    const/4 v1, 0x0

    goto/16 :goto_4

    :cond_10
    invoke-static {v2}, Ly4/z;->b(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    goto/16 :goto_4

    :goto_6
    if-eqz v4, :cond_13

    move-object v1, v4

    check-cast v1, Ljava/lang/Iterable;

    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_11

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_8

    :cond_11
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, LX2/w;->c:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    sget-object v1, LX2/w;->b:Ljava/util/List;

    :goto_7
    move-object v3, v1

    goto :goto_9

    :cond_13
    :goto_8
    sget-object v1, LX2/w;->a:Ljava/util/List;

    goto :goto_7

    :goto_9
    const-wide v1, 0xff2e2e31L

    invoke-static {v1, v2}, LO0/q;->d(J)J

    move-result-wide v7

    sget-wide v5, LO2/a;->g:J

    invoke-virtual {p2, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p2, v5, v6}, Lv0/r;->e(J)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_14

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v2, v1, :cond_15

    :cond_14
    new-instance v1, LT/w;

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, LT/w;-><init>(Ljava/util/List;Ljava/util/Set;JJ)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v2, LK4/c;

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0, p1, v2, p2}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_a

    :cond_16
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_a
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_17

    new-instance v0, LX2/u;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, LX2/u;-><init>(Ljava/lang/String;LH0/q;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_17
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x742c4d2d -> :sswitch_b
        -0x52cee554 -> :sswitch_a
        -0x518672ea -> :sswitch_9
        -0x4a13fe0e -> :sswitch_8
        -0x3f2e81f0 -> :sswitch_7
        0x17872 -> :sswitch_6
        0x2e04e7 -> :sswitch_5
        0x5a3e701 -> :sswitch_4
        0x66f080c -> :sswitch_3
        0x697f2e6 -> :sswitch_2
        0x1bd12053 -> :sswitch_1
        0x367ac16e -> :sswitch_0
    .end sparse-switch
.end method
