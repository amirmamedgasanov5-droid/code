.class public final synthetic LN2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J

.field public final synthetic K:Z

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(JLK4/a;Z)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LN2/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, LN2/e;->J:J

    iput-object p3, p0, LN2/e;->L:Ljava/lang/Object;

    iput-boolean p4, p0, LN2/e;->K:Z

    return-void
.end method

.method public synthetic constructor <init>(Le0/f;ZJ)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LN2/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LN2/e;->L:Ljava/lang/Object;

    iput-boolean p2, p0, LN2/e;->K:Z

    iput-wide p3, p0, LN2/e;->J:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    iget v1, v0, LN2/e;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LL0/e;

    iget-object v2, v1, LL0/e;->I:LL0/b;

    invoke-interface {v2}, LL0/b;->a()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, LP3/j0;->d(LL0/e;F)LO0/g;

    move-result-object v2

    new-instance v3, LO0/n;

    const/4 v4, 0x5

    iget-wide v5, v0, LN2/e;->J:J

    invoke-direct {v3, v4, v5, v6}, LO0/n;-><init>(IJ)V

    new-instance v4, La0/m;

    iget-object v5, v0, LN2/e;->L:Ljava/lang/Object;

    check-cast v5, LK4/a;

    iget-boolean v6, v0, LN2/e;->K:Z

    invoke-direct {v4, v5, v6, v2, v3}, La0/m;-><init>(LK4/a;ZLO0/g;LO0/n;)V

    invoke-virtual {v1, v4}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v1

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$drawBehind"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    invoke-interface {v1}, LQ0/d;->getLayoutDirection()LD1/m;

    move-result-object v4

    iget-object v5, v0, LN2/e;->L:Ljava/lang/Object;

    check-cast v5, Le0/f;

    invoke-virtual {v5, v2, v3, v4, v1}, Le0/a;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object v2

    instance-of v3, v2, LO0/I;

    if-eqz v3, :cond_0

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v3

    check-cast v2, LO0/I;

    iget-object v2, v2, LO0/I;->e:LN0/c;

    invoke-static {v3, v2}, LO0/j;->a(LO0/j;LN0/c;)V

    :goto_0
    move-object v8, v3

    goto :goto_1

    :cond_0
    instance-of v3, v2, LO0/J;

    if-eqz v3, :cond_1

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v3

    check-cast v2, LO0/J;

    iget-object v2, v2, LO0/J;->e:LN0/d;

    invoke-static {v3, v2}, LO0/j;->b(LO0/j;LN0/d;)V

    goto :goto_0

    :cond_1
    instance-of v3, v2, LO0/H;

    if-eqz v3, :cond_3

    check-cast v2, LO0/H;

    iget-object v2, v2, LO0/H;->e:LO0/j;

    move-object v8, v2

    :goto_1
    iget-boolean v2, v0, LN2/e;->K:Z

    iget-wide v3, v0, LN2/e;->J:J

    if-eqz v2, :cond_2

    move-wide v4, v3

    goto :goto_2

    :cond_2
    invoke-static {v3, v4}, LO0/u;->d(J)F

    move-result v2

    const v5, 0x400ccccd    # 2.2f

    mul-float/2addr v2, v5

    const v5, 0x3f19999a    # 0.6f

    invoke-static {v2, v5}, LO3/y3;->b(FF)F

    move-result v2

    invoke-static {v3, v4, v2}, LO0/u;->b(JF)J

    move-result-wide v2

    move-wide v4, v2

    :goto_2
    const/16 v7, 0x3c

    const/4 v6, 0x0

    move-object v2, v1

    move-object v3, v8

    invoke-static/range {v2 .. v7}, LQ0/d;->P(LQ0/d;LO0/j;JLQ0/g;I)V

    sget-wide v9, LO0/u;->c:J

    const v2, 0x3ca3d70a    # 0.02f

    invoke-static {v9, v10, v2}, LO0/u;->b(JF)J

    move-result-wide v4

    const/16 v7, 0x3c

    const/4 v6, 0x0

    move-object v2, v1

    move-object v3, v8

    invoke-static/range {v2 .. v7}, LQ0/d;->P(LQ0/d;LO0/j;JLQ0/g;I)V

    sget-object v2, LN2/i;->c:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v3

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, LO3/y3;->b(FF)F

    move-result v3

    invoke-static {v9, v10, v3}, LO0/u;->b(JF)J

    move-result-wide v5

    new-instance v3, LO0/u;

    invoke-direct {v3, v5, v6}, LO0/u;-><init>(J)V

    const v5, 0x3d75c28f    # 0.06f

    invoke-static {v9, v10, v5}, LO0/u;->b(JF)J

    move-result-wide v5

    new-instance v7, LO0/u;

    invoke-direct {v7, v5, v6}, LO0/u;-><init>(J)V

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v2, v5

    invoke-static {v2, v4}, LO3/y3;->b(FF)F

    move-result v2

    invoke-static {v9, v10, v2}, LO0/u;->b(JF)J

    move-result-wide v4

    new-instance v2, LO0/u;

    invoke-direct {v2, v4, v5}, LO0/u;-><init>(J)V

    filled-new-array {v3, v7, v2}, [LO0/u;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v5

    const-wide v11, 0xffffffffL

    and-long/2addr v5, v11

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    div-float/2addr v5, v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v6, v2

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v13, v2

    shl-long v5, v6, v4

    and-long/2addr v13, v11

    or-long/2addr v5, v13

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v13

    shr-long/2addr v13, v4

    long-to-int v2, v13

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v13

    and-long/2addr v13, v11

    long-to-int v7, v13

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v2, v7}, LN2/c;->d(FF)J

    move-result-wide v13

    invoke-static {v5, v6, v13, v14}, LN0/b;->h(JJ)J

    move-result-wide v5

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v13

    shr-long/2addr v13, v4

    long-to-int v2, v13

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    div-float/2addr v2, v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v13

    and-long/2addr v13, v11

    long-to-int v7, v13

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    div-float/2addr v7, v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v13, v7

    shl-long/2addr v2, v4

    and-long/2addr v13, v11

    or-long/2addr v2, v13

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v13

    shr-long/2addr v13, v4

    long-to-int v4, v13

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v13

    and-long/2addr v11, v13

    long-to-int v7, v11

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v4, v7}, LN2/c;->d(FF)J

    move-result-wide v11

    invoke-static {v2, v3, v11, v12}, LN0/b;->g(JJ)J

    move-result-wide v13

    new-instance v4, LO0/F;

    const/4 v15, 0x0

    move-object v9, v4

    move-wide v11, v5

    invoke-direct/range {v9 .. v15}, LO0/F;-><init>(Ljava/util/List;JJI)V

    new-instance v6, LQ0/g;

    const/4 v2, 0x1

    int-to-float v2, v2

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x1e

    move-object/from16 v16, v6

    invoke-direct/range {v16 .. v21}, LQ0/g;-><init>(FFIII)V

    const/16 v7, 0x34

    const/4 v5, 0x0

    move-object v2, v1

    move-object v3, v8

    invoke-static/range {v2 .. v7}, LQ0/d;->J(LQ0/d;LO0/j;LO0/q;FLQ0/g;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :cond_3
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
