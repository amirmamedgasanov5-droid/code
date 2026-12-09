.class public abstract LW2/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[LO0/u;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    sget v0, LO0/u;->h:I

    sget-wide v0, LO0/u;->f:J

    new-instance v2, LO0/u;

    invoke-direct {v2, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xfff2b98cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v3, LO0/u;

    invoke-direct {v3, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xffd99668L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v4, LO0/u;

    invoke-direct {v4, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xff3b2a20L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v5, LO0/u;

    invoke-direct {v5, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xffffa000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v6, LO0/u;

    invoke-direct {v6, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xffffffffL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v7, LO0/u;

    invoke-direct {v7, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v8, LO0/u;

    invoke-direct {v8, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xff7a2a2aL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v9, LO0/u;

    invoke-direct {v9, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xffe85d75L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v10, LO0/u;

    invoke-direct {v10, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xff0b0b0cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v11, LO0/u;

    invoke-direct {v11, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xffe8836aL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v12, LO0/u;

    invoke-direct {v12, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xffe0a070L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v13, LO0/u;

    invoke-direct {v13, v0, v1}, LO0/u;-><init>(J)V

    const-wide v0, 0xff6ec6ffL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    new-instance v14, LO0/u;

    invoke-direct {v14, v0, v1}, LO0/u;-><init>(J)V

    filled-new-array/range {v2 .. v14}, [LO0/u;

    move-result-object v0

    sput-object v0, LW2/l;->a:[LO0/u;

    return-void
.end method

.method public static final a(LW2/e;FLH0/q;Lv0/r;I)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    const v4, -0x5c57aa31

    invoke-virtual {v2, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v3, 0x6

    const/4 v5, 0x2

    const/4 v6, 0x4

    if-nez v4, :cond_1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    invoke-virtual {v2, v4}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    :goto_0
    or-int/2addr v4, v3

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    and-int/lit8 v7, v3, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v2, v1}, Lv0/r;->c(F)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v4, v7

    :cond_3
    or-int/lit16 v4, v4, 0x180

    and-int/lit16 v7, v4, 0x93

    const/4 v8, 0x1

    const/16 v9, 0x92

    const/4 v10, 0x0

    if-eq v7, v9, :cond_4

    move v7, v8

    goto :goto_3

    :cond_4
    move v7, v10

    :goto_3
    and-int/lit8 v9, v4, 0x1

    invoke-virtual {v2, v9, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_11

    sget-object v7, LH0/n;->a:LH0/n;

    and-int/lit8 v4, v4, 0xe

    if-ne v4, v6, :cond_5

    move v4, v8

    goto :goto_4

    :cond_5
    move v4, v10

    :goto_4
    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-nez v4, :cond_6

    if-ne v6, v9, :cond_e

    :cond_6
    const/16 v4, 0x400

    new-array v6, v4, [I

    const/16 v15, 0x1f

    const/16 v16, 0x1

    const/4 v12, 0x4

    const/16 v13, 0x18

    const/16 v14, 0x1b

    move-object v11, v6

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v16, 0x9

    const/16 v12, 0x9

    const/16 v13, 0x19

    const/16 v14, 0x16

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x19

    const/16 v13, 0x18

    const/16 v14, 0xa

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v12, 0x15

    const/16 v14, 0x16

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x1d

    const/16 v16, 0x4

    const/16 v12, 0x9

    const/16 v13, 0x1d

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x18

    const/16 v16, 0x2

    const/16 v12, 0xd

    const/16 v13, 0x15

    const/16 v14, 0x12

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0xd

    const/16 v16, 0x1

    const/4 v12, 0x7

    const/16 v13, 0xb

    const/4 v14, 0x7

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v12, 0x18

    const/16 v14, 0x18

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x14

    const/16 v12, 0x8

    const/4 v13, 0x6

    const/16 v14, 0x17

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v4, 0xc8

    aput v10, v6, v4

    const/16 v4, 0xd7

    aput v10, v6, v4

    const/16 v4, 0x288

    aput v10, v6, v4

    const/16 v4, 0x297

    aput v10, v6, v4

    const/16 v4, 0x289

    aput v10, v6, v4

    const/16 v4, 0x296

    aput v10, v6, v4

    const/4 v15, 0x5

    const/16 v16, 0x3

    const/16 v12, 0x9

    const/4 v13, 0x3

    const/16 v14, 0x16

    move-object v11, v6

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x9

    const/16 v12, 0x8

    const/4 v13, 0x6

    const/16 v14, 0x9

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v12, 0x16

    const/16 v14, 0x17

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/4 v15, 0x6

    const/16 v12, 0xa

    const/16 v14, 0x15

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x8

    const/16 v16, 0x4

    const/16 v12, 0x8

    const/4 v13, 0x7

    const/16 v14, 0x17

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x9

    const/16 v12, 0x18

    const/16 v14, 0x19

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    sget-object v4, LW2/e;->J:LW2/e;

    if-ne v0, v4, :cond_7

    const/16 v4, 0x9

    :goto_5
    move v15, v4

    goto :goto_6

    :cond_7
    const/16 v4, 0xa

    goto :goto_5

    :goto_6
    const/16 v12, 0xa

    const/16 v14, 0x15

    const/16 v16, 0x3

    move-object v11, v6

    move v13, v15

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0xd

    const/16 v16, 0x5

    const/16 v12, 0xb

    const/16 v13, 0xb

    const/16 v14, 0xd

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v12, 0x12

    const/16 v14, 0x14

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/4 v11, 0x6

    const/16 v12, 0x192

    if-eqz v4, :cond_a

    if-eq v4, v8, :cond_9

    if-ne v4, v5, :cond_8

    const/16 v4, 0x18b

    aput v11, v6, v4

    aput v11, v6, v12

    goto :goto_7

    :cond_8
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_9
    const/16 v4, 0x18c

    aput v11, v6, v4

    const/16 v4, 0x193

    aput v11, v6, v4

    goto :goto_7

    :cond_a
    const/16 v4, 0x18d

    aput v11, v6, v4

    aput v11, v6, v12

    :goto_7
    const/16 v15, 0xf

    const/16 v16, 0xb

    const/16 v12, 0xf

    const/16 v13, 0xe

    const/16 v14, 0x10

    move-object v11, v6

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x10

    const/16 v16, 0xa

    const/16 v12, 0xa

    const/16 v13, 0xf

    const/16 v14, 0xb

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v12, 0x14

    const/16 v14, 0x15

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_d

    if-eq v4, v8, :cond_c

    if-ne v4, v5, :cond_b

    const/16 v15, 0x12

    const/16 v16, 0x7

    const/16 v12, 0xd

    const/16 v13, 0x12

    const/16 v14, 0x12

    move-object v11, v6

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v4, 0x126

    const/16 v5, 0xc

    aput v5, v6, v4

    const/16 v4, 0x146

    aput v5, v6, v4

    const/16 v4, 0x145

    aput v5, v6, v4

    const/16 v4, 0x166

    aput v5, v6, v4

    goto :goto_8

    :cond_b
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_c
    const/16 v15, 0x13

    const/16 v16, 0x7

    const/16 v12, 0xe

    const/16 v13, 0x11

    const/16 v14, 0x11

    move-object v11, v6

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    goto :goto_8

    :cond_d
    const/16 v15, 0x12

    const/16 v16, 0x7

    const/16 v12, 0xc

    const/16 v13, 0x11

    const/16 v14, 0x13

    move-object v11, v6

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x11

    const/16 v16, 0x5

    const/16 v12, 0xd

    const/16 v14, 0x12

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    const/16 v15, 0x14

    const/16 v16, 0x8

    const/16 v12, 0x11

    const/16 v13, 0x13

    const/16 v14, 0x13

    invoke-static/range {v11 .. v16}, LW2/l;->b([IIIIII)V

    :goto_8
    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v6, [I

    invoke-static {v7, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v4

    invoke-virtual {v2, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v5, :cond_f

    if-ne v8, v9, :cond_10

    :cond_f
    new-instance v8, LE0/e;

    const/16 v5, 0x11

    invoke-direct {v8, v5, v6}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v8, LK4/c;

    invoke-static {v10, v4, v8, v2}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_9

    :cond_11
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    move-object/from16 v7, p2

    :goto_9
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_12

    new-instance v4, LW2/k;

    invoke-direct {v4, v0, v1, v7, v3}, LW2/k;-><init>(LW2/e;FLH0/q;I)V

    iput-object v4, v2, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public static final b([IIIIII)V
    .locals 2

    if-gt p2, p4, :cond_1

    :goto_0
    if-gt p1, p3, :cond_0

    move v0, p1

    :goto_1
    mul-int/lit8 v1, p2, 0x20

    add-int/2addr v1, v0

    aput p5, p0, v1

    if-eq v0, p3, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    if-eq p2, p4, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
