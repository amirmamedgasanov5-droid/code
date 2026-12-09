.class public final synthetic LP2/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:I

.field public final synthetic L:I

.field public final synthetic M:F

.field public final synthetic N:F

.field public final synthetic O:I


# direct methods
.method public synthetic constructor <init>(FIIFFII)V
    .locals 0

    iput p7, p0, LP2/u;->I:I

    iput p1, p0, LP2/u;->J:F

    iput p2, p0, LP2/u;->K:I

    iput p3, p0, LP2/u;->L:I

    iput p4, p0, LP2/u;->M:F

    iput p5, p0, LP2/u;->N:F

    iput p6, p0, LP2/u;->O:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LP2/u;->I:I

    check-cast p1, LD1/c;

    packed-switch v0, :pswitch_data_0

    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, LP2/u;->K:I

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    iget v0, p0, LP2/u;->J:F

    sub-float/2addr v0, p1

    invoke-static {v0}, LM4/a;->f(F)I

    move-result p1

    const/4 v0, 0x0

    iget v1, p0, LP2/u;->L:I

    invoke-static {p1, v0, v1}, LO3/y3;->e(III)I

    move-result p1

    iget v0, p0, LP2/u;->M:F

    iget v1, p0, LP2/u;->N:F

    sub-float/2addr v0, v1

    iget v1, p0, LP2/u;->O:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    int-to-long v1, p1

    const/16 p1, 0x20

    shl-long/2addr v1, p1

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long v0, v1, v3

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_0
    const-string v0, "$this$offset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, p0, LP2/u;->K:I

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    iget v0, p0, LP2/u;->J:F

    sub-float/2addr v0, p1

    invoke-static {v0}, LM4/a;->f(F)I

    move-result p1

    iget v0, p0, LP2/u;->L:I

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, LO3/y3;->e(III)I

    move-result p1

    iget v0, p0, LP2/u;->M:F

    iget v2, p0, LP2/u;->N:F

    sub-float/2addr v0, v2

    iget v2, p0, LP2/u;->O:I

    int-to-float v2, v2

    sub-float/2addr v0, v2

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    int-to-long v2, p1

    const/16 p1, 0x20

    shl-long/2addr v2, p1

    int-to-long v0, v1

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    new-instance p1, LD1/j;

    invoke-direct {p1, v0, v1}, LD1/j;-><init>(J)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
