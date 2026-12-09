.class public final synthetic LM2/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;

.field public final synthetic K:LK4/a;


# direct methods
.method public synthetic constructor <init>(LK4/a;LK4/a;I)V
    .locals 0

    iput p3, p0, LM2/l;->I:I

    iput-object p1, p0, LM2/l;->J:LK4/a;

    iput-object p2, p0, LM2/l;->K:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v0, p0

    iget v1, v0, LM2/l;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Li0/g;

    iget-object v2, v0, LM2/l;->J:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    iget-object v2, v0, LM2/l;->K:LK4/a;

    if-eqz v2, :cond_0

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    if-eqz v2, :cond_1

    invoke-interface {v1}, Li0/g;->close()V

    :cond_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, LQ0/d;

    const-string v1, "$this$drawBehind"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LN2/i;->a:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    sget-object v3, LN2/i;->b:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v4, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    const/16 v1, 0x20

    shl-long v3, v4, v1

    const-wide v8, 0xffffffffL

    and-long v5, v6, v8

    or-long/2addr v3, v5

    invoke-static {v3, v4}, LN0/b;->d(J)F

    move-result v5

    const v6, 0x3a83126f    # 0.001f

    invoke-static {v5, v6}, LO3/y3;->a(FF)F

    move-result v5

    shr-long v6, v3, v1

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    div-float/2addr v6, v5

    and-long/2addr v3, v8

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float/2addr v3, v5

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v6, v3

    shl-long v3, v4, v1

    and-long v5, v6, v8

    or-long/2addr v3, v5

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v5

    shr-long/2addr v5, v1

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v10

    and-long/2addr v10, v8

    long-to-int v7, v10

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    div-float/2addr v7, v6

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v10, v5

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v12, v5

    shl-long/2addr v10, v1

    and-long/2addr v12, v8

    or-long/2addr v10, v12

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v12

    shr-long/2addr v12, v1

    long-to-int v5, v12

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v12

    and-long/2addr v12, v8

    long-to-int v7, v12

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v5, v6

    sget-wide v12, LO0/u;->c:J

    sget-object v7, LN2/i;->c:Lv0/c0;

    invoke-virtual {v7}, Lv0/c0;->h()F

    move-result v14

    const v15, 0x3f59999a    # 0.85f

    mul-float/2addr v14, v15

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v14, v15}, LO3/y3;->b(FF)F

    move-result v14

    invoke-static {v12, v13, v14}, LO0/u;->b(JF)J

    move-result-wide v8

    new-instance v14, LO0/u;

    invoke-direct {v14, v8, v9}, LO0/u;-><init>(J)V

    const v8, 0x3d75c28f    # 0.06f

    invoke-static {v12, v13, v8}, LO0/u;->b(JF)J

    move-result-wide v8

    new-instance v1, LO0/u;

    invoke-direct {v1, v8, v9}, LO0/u;-><init>(J)V

    invoke-virtual {v7}, Lv0/c0;->h()F

    move-result v7

    const v8, 0x3eae147b    # 0.34f

    mul-float/2addr v7, v8

    invoke-static {v7, v15}, LO3/y3;->b(FF)F

    move-result v7

    invoke-static {v12, v13, v7}, LO0/u;->b(JF)J

    move-result-wide v7

    new-instance v9, LO0/u;

    invoke-direct {v9, v7, v8}, LO0/u;-><init>(J)V

    filled-new-array {v14, v1, v9}, [LO0/u;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v18

    invoke-static {v3, v4, v5}, LN0/b;->i(JF)J

    move-result-wide v7

    invoke-static {v10, v11, v7, v8}, LN0/b;->h(JJ)J

    move-result-wide v19

    invoke-static {v3, v4, v5}, LN0/b;->i(JF)J

    move-result-wide v3

    invoke-static {v10, v11, v3, v4}, LN0/b;->g(JJ)J

    move-result-wide v21

    new-instance v3, LO0/F;

    const/16 v23, 0x0

    move-object/from16 v17, v3

    invoke-direct/range {v17 .. v23}, LO0/F;-><init>(Ljava/util/List;JJI)V

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v7

    iget-object v1, v0, LM2/l;->J:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const v4, 0x3ec28f5c    # 0.38f

    mul-float/2addr v1, v4

    add-float/2addr v1, v15

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v4

    const-wide v9, 0xffffffffL

    and-long/2addr v4, v9

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    iget-object v5, v0, LM2/l;->K:LK4/a;

    invoke-interface {v5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    invoke-static {v1, v9}, LM2/e;->c(FF)F

    move-result v9

    mul-float/2addr v9, v4

    invoke-interface {v5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v1, v4}, LM2/e;->b(FF)F

    move-result v1

    div-float/2addr v9, v1

    div-float/2addr v9, v6

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v4

    const-wide v10, 0xffffffffL

    and-long/2addr v4, v10

    long-to-int v1, v4

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    div-float/2addr v1, v6

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v12, v1

    const/16 v1, 0x20

    shl-long/2addr v4, v1

    and-long v9, v12, v10

    or-long/2addr v9, v4

    new-instance v1, LQ0/g;

    const/4 v4, 0x1

    int-to-float v4, v4

    invoke-interface {v2, v4}, LD1/c;->o0(F)F

    move-result v12

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1e

    move-object v11, v1

    invoke-direct/range {v11 .. v16}, LQ0/g;-><init>(FFIII)V

    const/16 v11, 0xd2

    const-wide/16 v4, 0x0

    move-wide v6, v7

    move-wide v8, v9

    move-object v10, v1

    invoke-static/range {v2 .. v11}, LQ0/d;->E(LQ0/d;LO0/q;JJJLQ0/c;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
