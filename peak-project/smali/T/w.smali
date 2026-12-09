.class public final synthetic LT/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J

.field public final synthetic K:J

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LO0/S;JJLQ0/c;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LT/w;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/w;->L:Ljava/lang/Object;

    iput-wide p2, p0, LT/w;->J:J

    iput-wide p4, p0, LT/w;->K:J

    iput-object p6, p0, LT/w;->M:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/Set;JJ)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LT/w;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/w;->L:Ljava/lang/Object;

    iput-object p2, p0, LT/w;->M:Ljava/lang/Object;

    iput-wide p3, p0, LT/w;->J:J

    iput-wide p5, p0, LT/w;->K:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    iget v1, v0, LT/w;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    const-wide v13, 0xffffffffL

    and-long/2addr v2, v13

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/high16 v3, 0x43480000    # 200.0f

    div-float/2addr v2, v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v3

    const/16 v15, 0x20

    shr-long/2addr v3, v15

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v16

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    shr-long/2addr v2, v15

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    mul-float v4, v4, v16

    sub-float/2addr v2, v4

    const/high16 v3, 0x40000000    # 2.0f

    div-float v17, v2, v3

    iget-object v2, v0, LT/w;->L:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX2/S;

    iget-object v3, v0, LT/w;->M:Ljava/lang/Object;

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_1

    iget-object v3, v2, LX2/S;->a:Ljava/lang/String;

    const-string v4, "head"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    iget-object v4, v2, LX2/S;->a:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    :goto_1
    if-eqz v3, :cond_2

    iget-wide v3, v0, LT/w;->J:J

    goto :goto_2

    :cond_2
    iget-wide v3, v0, LT/w;->K:J

    :goto_2
    iget v5, v2, LX2/S;->b:F

    mul-float v5, v5, v16

    add-float v5, v5, v17

    iget v6, v2, LX2/S;->c:F

    mul-float v6, v6, v16

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v7, v5

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    shl-long/2addr v7, v15

    and-long/2addr v5, v13

    or-long/2addr v5, v7

    iget v7, v2, LX2/S;->d:F

    mul-float v7, v7, v16

    iget v8, v2, LX2/S;->e:F

    mul-float v8, v8, v16

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v9, v7

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long/2addr v9, v15

    and-long/2addr v7, v13

    or-long/2addr v7, v9

    iget v2, v2, LX2/S;->f:F

    mul-float v2, v2, v16

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v11, v2

    shl-long/2addr v9, v15

    and-long/2addr v11, v13

    or-long/2addr v9, v11

    const/16 v12, 0xf0

    const/4 v11, 0x0

    move-object v2, v1

    invoke-static/range {v2 .. v12}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    goto :goto_0

    :cond_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, Lg1/K;

    invoke-virtual {v2}, Lg1/K;->c()V

    iget-object v1, v0, LT/w;->M:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, LQ0/c;

    iget-object v1, v0, LT/w;->L:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, LO0/S;

    iget-wide v4, v0, LT/w;->J:J

    iget-wide v6, v0, LT/w;->K:J

    const/4 v8, 0x0

    const/16 v10, 0x68

    invoke-static/range {v2 .. v10}, LQ0/d;->w0(LQ0/d;LO0/q;JJFLQ0/c;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
