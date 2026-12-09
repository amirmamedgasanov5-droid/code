.class public final synthetic LR1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LR1/b;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4

    iget v0, p0, LR1/b;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lz/c;

    check-cast p2, Lz/c;

    iget-object p1, p1, Lz/c;->a:Ljava/lang/String;

    iget-object p2, p2, Lz/c;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1

    :pswitch_0
    check-cast p1, Lv0/N;

    check-cast p2, Lv0/N;

    iget p1, p1, Lv0/N;->b:I

    iget p2, p2, Lv0/N;->b:I

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->h(II)I

    move-result p1

    return p1

    :pswitch_1
    check-cast p1, Lx4/f;

    check-cast p2, Lx4/f;

    iget-object v0, p1, Lx4/f;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object p1, p1, Lx4/f;->I:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    sub-int/2addr v0, p1

    iget-object p1, p2, Lx4/f;->J:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object p2, p2, Lx4/f;->I:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    sub-int/2addr p1, p2

    sub-int/2addr v0, p1

    return v0

    :pswitch_2
    check-cast p1, Landroid/util/Size;

    check-cast p2, Landroid/util/Size;

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-long v2, p1

    mul-long/2addr v0, v2

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-long p1, p1

    mul-long/2addr v2, p1

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->signum(J)I

    move-result p1

    return p1

    :pswitch_3
    check-cast p1, Lg1/I;

    check-cast p2, Lg1/I;

    iget-object v0, p1, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->p:Lg1/a0;

    iget v0, v0, Lg1/a0;->n0:F

    iget-object v1, p2, Lg1/I;->n0:Lg1/M;

    iget-object v1, v1, Lg1/M;->p:Lg1/a0;

    iget v1, v1, Lg1/a0;->n0:F

    cmpg-float v2, v0, v1

    if-nez v2, :cond_0

    invoke-virtual {p1}, Lg1/I;->v()I

    move-result p1

    invoke-virtual {p2}, Lg1/I;->v()I

    move-result p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->h(II)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    :goto_0
    return p1

    :pswitch_4
    check-cast p1, La0/o;

    check-cast p2, La0/o;

    iget p1, p1, La0/o;->a:I

    iget p2, p2, La0/o;->a:I

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->h(II)I

    move-result p1

    return p1

    :pswitch_5
    check-cast p1, Lb0/c0;

    check-cast p2, Lb0/c0;

    iget p2, p2, Lb0/c0;->a:I

    iget p1, p1, Lb0/c0;->a:I

    invoke-static {p2, p1}, Lkotlin/jvm/internal/k;->h(II)I

    move-result p1

    return p1

    :pswitch_6
    check-cast p1, [B

    check-cast p2, [B

    array-length v0, p1

    array-length v1, p2

    if-eq v0, v1, :cond_1

    array-length p1, p1

    array-length p2, p2

    sub-int/2addr p1, p2

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    array-length v2, p1

    if-ge v1, v2, :cond_3

    aget-byte v2, p1, v1

    aget-byte v3, p2, v1

    if-eq v2, v3, :cond_2

    sub-int p1, v2, v3

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    move p1, v0

    :goto_2
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
