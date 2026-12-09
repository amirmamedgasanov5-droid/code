.class public final synthetic LM2/M;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lv0/T0;


# direct methods
.method public synthetic constructor <init>(Lv0/T0;I)V
    .locals 0

    iput p2, p0, LM2/M;->I:I

    iput-object p1, p0, LM2/M;->J:Lv0/T0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    iget v1, v0, LM2/M;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v1, v3}, LO0/B;->s(F)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->h(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v1, v3}, LO0/B;->s(F)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->h(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$drawBehind"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v11, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LO0/u;

    iget-wide v2, v2, LO0/u;->a:J

    invoke-static {v2, v3}, LO0/u;->d(J)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    const/16 v2, 0x162

    int-to-float v2, v2

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v12

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LO0/u;

    iget-wide v2, v2, LO0/u;->a:J

    new-instance v4, LO0/u;

    invoke-direct {v4, v2, v3}, LO0/u;-><init>(J)V

    sget-wide v13, LO0/u;->f:J

    new-instance v2, LO0/u;

    invoke-direct {v2, v13, v14}, LO0/u;-><init>(J)V

    filled-new-array {v4, v2}, [LO0/u;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const/4 v15, 0x0

    invoke-static {v2, v15, v12}, LN3/v;->i(Ljava/util/List;FF)LO0/F;

    move-result-object v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    const/16 v16, 0x20

    shr-long v4, v4, v16

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v4, v2

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v6, v2

    shl-long v4, v4, v16

    const-wide v17, 0xffffffffL

    and-long v6, v6, v17

    or-long/2addr v6, v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v4, 0x0

    const/16 v10, 0x7a

    move-object v2, v1

    invoke-static/range {v2 .. v10}, LQ0/d;->w0(LQ0/d;LO0/q;JJFLQ0/c;I)V

    sget-wide v2, LO0/u;->b:J

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LO0/u;

    iget-wide v4, v4, LO0/u;->a:J

    invoke-static {v4, v5}, LO0/u;->d(J)F

    move-result v4

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v4, v5

    invoke-static {v2, v3, v4}, LO0/u;->b(JF)J

    move-result-wide v2

    new-instance v4, LO0/u;

    invoke-direct {v4, v2, v3}, LO0/u;-><init>(J)V

    new-instance v2, LO0/u;

    invoke-direct {v2, v13, v14}, LO0/u;-><init>(J)V

    filled-new-array {v4, v2}, [LO0/u;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    shr-long v2, v2, v16

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v5, v3

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v7, v3

    shl-long v5, v5, v16

    and-long v7, v7, v17

    or-long/2addr v5, v7

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long v2, v2, v16

    and-long v7, v7, v17

    or-long/2addr v7, v2

    new-instance v10, LO0/F;

    const/4 v9, 0x0

    move-object v3, v10

    invoke-direct/range {v3 .. v9}, LO0/F;-><init>(Ljava/util/List;JJI)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    shr-long v2, v2, v16

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    shl-long v2, v2, v16

    and-long v4, v4, v17

    or-long v6, v2, v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v4, 0x0

    const/16 v11, 0x7a

    move-object v2, v1

    move-object v3, v10

    move v10, v11

    invoke-static/range {v2 .. v10}, LQ0/d;->w0(LQ0/d;LO0/q;JJFLQ0/c;I)V

    :cond_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->f(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->l(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_4
    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->l(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v1, v3}, LO0/B;->s(F)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->h(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_6
    move-object/from16 v1, p1

    check-cast v1, LO0/B;

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-interface {v1, v3}, LO0/B;->s(F)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-interface {v1, v2}, LO0/B;->h(F)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_7
    move-object/from16 v2, p1

    check-cast v2, LQ0/d;

    const-string v1, "$this$drawBackdrop"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LM2/M;->J:Lv0/T0;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/u;

    iget-wide v3, v1, LO0/u;->a:J

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const-wide/16 v5, 0x0

    const/16 v10, 0x7e

    invoke-static/range {v2 .. v10}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
