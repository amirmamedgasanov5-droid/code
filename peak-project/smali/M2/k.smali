.class public final synthetic LM2/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J


# direct methods
.method public synthetic constructor <init>(IJ)V
    .locals 0

    iput p1, p0, LM2/k;->I:I

    iput-wide p2, p0, LM2/k;->J:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, LM2/k;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Lo1/j;

    sget-object v2, Lq0/G;->c:Lo1/w;

    new-instance v9, Lq0/F;

    sget-object v4, Lf0/F;->I:Lf0/F;

    sget-object v7, Lq0/E;->J:Lq0/E;

    const/4 v8, 0x1

    iget-wide v5, v0, LM2/k;->J:J

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lq0/F;-><init>(Lf0/F;JLq0/E;Z)V

    invoke-virtual {v1, v2, v9}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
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

    move-result-object v3

    new-instance v4, LO0/n;

    const/4 v5, 0x5

    iget-wide v6, v0, LM2/k;->J:J

    invoke-direct {v4, v5, v6, v7}, LO0/n;-><init>(IJ)V

    new-instance v5, LP2/P;

    invoke-direct {v5, v2, v3, v4}, LP2/P;-><init>(FLO0/g;LO0/n;)V

    invoke-virtual {v1, v5}, LL0/e;->c(LK4/c;)LC/f;

    move-result-object v1

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$drawBehind"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    const-wide v13, 0xffffffffL

    and-long/2addr v2, v13

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v15, 0x40000000    # 2.0f

    div-float/2addr v2, v15

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    const/16 v16, 0x20

    shl-long v2, v3, v16

    and-long v4, v5, v13

    or-long v9, v2, v4

    const-wide/16 v7, 0x0

    const/4 v11, 0x0

    iget-wide v3, v0, LM2/k;->J:J

    const-wide/16 v5, 0x0

    const/16 v12, 0xf6

    move-object v2, v1

    invoke-static/range {v2 .. v12}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    sget-wide v2, LO0/u;->c:J

    const v4, 0x3d75c28f    # 0.06f

    invoke-static {v2, v3, v4}, LO0/u;->b(JF)J

    move-result-wide v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v5

    and-long/2addr v5, v13

    long-to-int v2, v5

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    div-float/2addr v2, v15

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    shl-long v5, v5, v16

    and-long/2addr v7, v13

    or-long v9, v5, v7

    const-wide/16 v7, 0x0

    const/4 v11, 0x0

    const-wide/16 v5, 0x0

    const/16 v12, 0xf6

    move-object v2, v1

    invoke-static/range {v2 .. v12}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
