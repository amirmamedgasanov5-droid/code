.class public abstract Landroidx/compose/ui/graphics/a;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;LK4/c;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/ui/graphics/BlockGraphicsLayerElement;

    invoke-direct {v0, p1}, Landroidx/compose/ui/graphics/BlockGraphicsLayerElement;-><init>(LK4/c;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final b(LH0/q;FFFFFFFFFFJLO0/P;ZLG0/a;JJIILO0/n;)LH0/q;
    .locals 23

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-wide/from16 v11, p11

    move-object/from16 v13, p13

    move/from16 v14, p14

    move-object/from16 v15, p15

    move-wide/from16 v16, p16

    move-wide/from16 v18, p18

    move/from16 v20, p20

    move/from16 v21, p21

    move-object/from16 v22, p22

    new-instance v0, Landroidx/compose/ui/graphics/GraphicsLayerElement;

    move-object/from16 p1, v0

    invoke-direct/range {v0 .. v22}, Landroidx/compose/ui/graphics/GraphicsLayerElement;-><init>(FFFFFFFFFFJLO0/P;ZLG0/a;JJIILO0/n;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    return-object v0
.end method

.method public static c(LH0/q;FFLO0/P;ZI)LH0/q;
    .locals 25

    move/from16 v0, p5

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    move v5, v1

    goto :goto_0

    :cond_0
    move/from16 v5, p1

    :goto_0
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    move v11, v1

    goto :goto_1

    :cond_1
    move/from16 v11, p2

    :goto_1
    sget-wide v13, LO0/T;->b:J

    and-int/lit16 v1, v0, 0x800

    if-eqz v1, :cond_2

    sget-object v1, LO0/q;->a:LO0/L;

    move-object v15, v1

    goto :goto_2

    :cond_2
    move-object/from16 v15, p3

    :goto_2
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    move/from16 v16, v0

    goto :goto_3

    :cond_3
    move/from16 v16, p4

    :goto_3
    sget-wide v20, LO0/C;->a:J

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/high16 v12, 0x41000000    # 8.0f

    const/16 v17, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x3

    const/16 v24, 0x0

    move-object/from16 v2, p0

    move-wide/from16 v18, v20

    invoke-static/range {v2 .. v24}, Landroidx/compose/ui/graphics/a;->b(LH0/q;FFFFFFFFFFJLO0/P;ZLG0/a;JJIILO0/n;)LH0/q;

    move-result-object v0

    return-object v0
.end method
