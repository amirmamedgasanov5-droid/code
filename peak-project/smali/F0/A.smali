.class public final LF0/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk3/b;


# instance fields
.field public I:I

.field public J:Ljava/lang/Object;

.field public K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x8

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, LF0/A;->J:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, LF0/A;->I:I

    return-void

    .line 2
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance p1, Lx0/b;

    const/16 v0, 0x10

    new-array v0, v0, [Lb0/i;

    invoke-direct {p1, v0}, Lx0/b;-><init>([Ljava/lang/Object;)V

    .line 4
    iput-object p1, p0, LF0/A;->J:Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(LP3/j5;I)V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LD0/n;

    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    iput-object p1, p0, LF0/A;->J:Ljava/lang/Object;

    invoke-static {}, LP3/Z7;->c()V

    iput p2, p0, LF0/A;->I:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, LF0/A;->I:I

    .line 29
    iput-object p1, p0, LF0/A;->J:Ljava/lang/Object;

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 6

    .line 8
    array-length v0, p2

    if-nez v0, :cond_0

    const-string p2, ""

    goto :goto_1

    .line 9
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 10
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x5b

    .line 11
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 12
    aget-object v3, p2, v2

    .line 13
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    const-string v4, ","

    .line 14
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const-string p2, "] "

    .line 16
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 17
    :goto_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LF0/A;->K:Ljava/lang/Object;

    iput-object p1, p0, LF0/A;->J:Ljava/lang/Object;

    .line 18
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x17

    .line 19
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    if-gt p2, v0, :cond_4

    const/4 p1, 0x2

    :goto_2
    const/4 p2, 0x7

    if-gt p1, p2, :cond_3

    .line 20
    iget-object p2, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    .line 21
    invoke-static {p2, p1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_3

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_3
    iput p1, p0, LF0/A;->I:I

    return-void

    .line 22
    :cond_4
    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v0, "tag \"%s\" is longer than the %d character maximum"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public constructor <init>(Lr/p;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    .line 25
    iput-object p1, p0, LF0/A;->K:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 26
    iput p1, p0, LF0/A;->I:I

    return-void
.end method


# virtual methods
.method public a(ILB/d;)V
    .locals 2

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "size should be >=0"

    invoke-static {v0}, LX/a;->a(Ljava/lang/String;)V

    :goto_0
    if-nez p1, :cond_1

    return-void

    :cond_1
    new-instance v0, Lb0/i;

    iget v1, p0, LF0/A;->I:I

    invoke-direct {v0, v1, p1, p2}, Lb0/i;-><init>(IILB/d;)V

    iget p2, p0, LF0/A;->I:I

    add-int/2addr p2, p1

    iput p2, p0, LF0/A;->I:I

    iget-object p1, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast p1, Lx0/b;

    invoke-virtual {p1, v0}, Lx0/b;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public b()V
    .locals 3

    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1}, Lk/N;->a(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    if-eqz v1, :cond_1

    iget-object v2, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v2, Lk/G0;

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Lk/n;->c(Landroid/graphics/drawable/Drawable;Lk/G0;[I)V

    :cond_1
    return-void
.end method

.method public c(I)Lb0/i;
    .locals 3

    if-ltz p1, :cond_0

    iget v0, p0, LF0/A;->I:I

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Index "

    const-string v1, ", size "

    invoke-static {v0, p1, v1}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, LF0/A;->I:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/a;->e(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, Lb0/i;

    if-eqz v0, :cond_1

    iget v1, v0, Lb0/i;->a:I

    iget v2, v0, Lb0/i;->b:I

    add-int/2addr v2, v1

    if-ge p1, v2, :cond_1

    if-gt v1, p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-static {p1, v0}, Lb0/D;->e(ILx0/b;)I

    move-result p1

    iget-object v0, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object p1, v0, p1

    move-object v0, p1

    check-cast v0, Lb0/i;

    iput-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    :goto_1
    return-object v0
.end method

.method public d()Landroid/util/Range;
    .locals 2

    iget-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    return-object v0
.end method

.method public e(Ljava/lang/Object;)I
    .locals 1

    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, LO/D;

    invoke-virtual {v0, p1}, LO/D;->d(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    iget-object v0, v0, LO/D;->c:[I

    aget p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method public f(IIIIIIZZ)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, LF0/A;->J:Ljava/lang/Object;

    check-cast v1, [J

    iget v2, v0, LF0/A;->I:I

    add-int/lit8 v3, v2, 0x3

    iput v3, v0, LF0/A;->I:I

    array-length v4, v1

    if-gt v4, v3, :cond_0

    mul-int/lit8 v4, v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    const-string v4, "copyOf(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, LF0/A;->J:Ljava/lang/Object;

    iget-object v1, v0, LF0/A;->K:Ljava/lang/Object;

    check-cast v1, [J

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, LF0/A;->K:Ljava/lang/Object;

    :cond_0
    iget-object v1, v0, LF0/A;->J:Ljava/lang/Object;

    check-cast v1, [J

    move v3, p2

    int-to-long v3, v3

    const/16 v5, 0x20

    shl-long/2addr v3, v5

    move/from16 v6, p3

    int-to-long v6, v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    or-long/2addr v3, v6

    aput-wide v3, v1, v2

    add-int/lit8 v3, v2, 0x1

    move/from16 v4, p4

    int-to-long v6, v4

    shl-long v4, v6, v5

    move/from16 v6, p5

    int-to-long v6, v6

    and-long/2addr v6, v8

    or-long/2addr v4, v6

    aput-wide v4, v1, v3

    add-int/lit8 v3, v2, 0x2

    move/from16 v4, p8

    int-to-long v4, v4

    const/16 v6, 0x3f

    shl-long/2addr v4, v6

    move/from16 v6, p7

    int-to-long v6, v6

    const/16 v8, 0x3e

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    const/4 v6, 0x1

    int-to-long v6, v6

    const/16 v8, 0x3d

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    const/4 v6, 0x0

    const/16 v7, 0x1ff

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    int-to-long v8, v6

    const/16 v6, 0x34

    shl-long/2addr v8, v6

    or-long/2addr v4, v8

    const v8, 0x3ffffff

    and-int v9, p6, v8

    int-to-long v10, v9

    const/16 v12, 0x1a

    shl-long/2addr v10, v12

    or-long/2addr v4, v10

    and-int v10, p1, v8

    int-to-long v10, v10

    or-long/2addr v4, v10

    aput-wide v4, v1, v3

    if-gez p6, :cond_1

    return-void

    :cond_1
    add-int/lit8 v3, v2, -0x3

    :goto_0
    if-ltz v3, :cond_3

    add-int/lit8 v4, v3, 0x2

    aget-wide v10, v1, v4

    long-to-int v5, v10

    and-int/2addr v5, v8

    if-ne v5, v9, :cond_2

    sub-int/2addr v2, v3

    const-wide v8, -0x1ff0000000000001L    # -5.363123171977038E154

    and-long/2addr v8, v10

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v2, v6

    or-long/2addr v2, v8

    aput-wide v2, v1, v4

    return-void

    :cond_2
    add-int/lit8 v3, v3, -0x3

    goto :goto_0

    :cond_3
    return-void
.end method

.method public g()Z
    .locals 2

    iget-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public h()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, Li3/g;

    iget-object v0, v0, Li3/g;->d:Li3/d;

    iget v1, p0, LF0/A;->I:I

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v3, Ld3/b;

    invoke-virtual {v0, v3, v1, v2}, Li3/d;->a(Ld3/b;IZ)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public i(I)V
    .locals 8

    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v3, Lg/a;->e:[I

    const/4 v4, 0x0

    invoke-static {v1, v4, v3, p1}, LB/d;->w(Landroid/content/Context;Landroid/util/AttributeSet;[II)LB/d;

    move-result-object v7

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v1, v7, LB/d;->K:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Landroid/content/res/TypedArray;

    move-object v1, v0

    move v6, p1

    invoke-static/range {v1 .. v6}, LV1/x;->c(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    :try_start_0
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    iget-object v2, v7, LB/d;->K:Ljava/lang/Object;

    check-cast v2, Landroid/content/res/TypedArray;

    if-nez p1, :cond_0

    const/4 v3, 0x1

    :try_start_1
    invoke-virtual {v2, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-eq v3, v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v3}, LO3/E4;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lk/N;->a(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    const/4 p1, 0x2

    invoke-virtual {v2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v7, p1}, LB/d;->k(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    :cond_2
    const/4 p1, 0x3

    invoke-virtual {v2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2, p1, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lk/N;->b(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageTintMode(Landroid/graphics/PorterDuff$Mode;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    invoke-virtual {v7}, LB/d;->z()V

    return-void

    :goto_1
    invoke-virtual {v7}, LB/d;->z()V

    throw p1
.end method

.method public j(ILK4/g;)V
    .locals 6

    const v0, 0x3ffffff

    and-int/2addr p1, v0

    iget-object v1, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v1, [J

    iget v2, p0, LF0/A;->I:I

    const/4 v3, 0x0

    :goto_0
    array-length v4, v1

    add-int/lit8 v4, v4, -0x2

    if-ge v3, v4, :cond_1

    if-ge v3, v2, :cond_1

    add-int/lit8 v4, v3, 0x2

    aget-wide v4, v1, v4

    long-to-int v4, v4

    and-int/2addr v4, v0

    if-ne v4, p1, :cond_0

    aget-wide v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    aget-wide v0, v1, v3

    const/16 p1, 0x20

    shr-long v2, v4, p1

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    long-to-int v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    shr-long v4, v0, p1

    long-to-int p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v2, v3, p1, v0}, LK4/g;->c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    add-int/lit8 v3, v3, 0x3

    goto :goto_0

    :cond_1
    return-void
.end method

.method public k(Ljava/lang/String;Lr3/c;)V
    .locals 4

    iget v0, p0, LF0/A;->I:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    array-length v2, v1

    add-int/2addr v0, v0

    if-le v0, v2, :cond_3

    if-ltz v0, :cond_2

    shr-int/lit8 v3, v2, 0x1

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    if-ge v2, v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v0

    add-int v2, v0, v0

    :cond_0
    if-gez v2, :cond_1

    const v2, 0x7fffffff

    :cond_1
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/lang/AssertionError;

    const-string p2, "cannot store more than MAX_VALUE elements"

    invoke-direct {p1, p2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_3
    :goto_0
    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    iget v1, p0, LF0/A;->I:I

    add-int v2, v1, v1

    aput-object p1, v0, v2

    add-int/lit8 v2, v2, 0x1

    aput-object p2, v0, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, LF0/A;->I:I

    return-void
.end method

.method public l()[B
    .locals 6

    iget-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, LD0/n;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, LD0/n;->i:Ljava/lang/Object;

    iget-object v0, p0, LF0/A;->K:Ljava/lang/Object;

    check-cast v0, LD0/n;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, v0, LD0/n;->g:Ljava/lang/Object;

    new-instance v1, LP3/t7;

    invoke-direct {v1, v0}, LP3/t7;-><init>(LD0/n;)V

    iget-object v0, p0, LF0/A;->J:Ljava/lang/Object;

    check-cast v0, LP3/j5;

    iput-object v1, v0, LP3/j5;->I:Ljava/lang/Object;

    :try_start_0
    invoke-static {}, LP3/Z7;->c()V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    sget-object v1, LP3/Z7;->c:LP3/Z7;

    :try_start_1
    new-instance v2, LP3/E5;

    invoke-direct {v2, v0}, LP3/E5;-><init>(LP3/j5;)V

    new-instance v0, LP3/O;

    invoke-direct {v0}, LP3/O;-><init>()V

    invoke-virtual {v1, v0}, LP3/Z7;->b(La4/a;)V

    new-instance v1, LP3/O;

    new-instance v3, Ljava/util/HashMap;

    iget-object v4, v0, LP3/O;->a:Ljava/util/HashMap;

    invoke-direct {v3, v4}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    new-instance v4, Ljava/util/HashMap;

    iget-object v5, v0, LP3/O;->b:Ljava/util/HashMap;

    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iget-object v0, v0, LP3/O;->c:LP3/M;

    invoke-direct {v1, v3, v4, v0}, LP3/O;-><init>(Ljava/util/HashMap;Ljava/util/HashMap;LP3/M;)V

    invoke-virtual {v1, v2}, LP3/O;->b(LP3/E5;)[B

    move-result-object v0
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "Failed to covert logging to UTF-8 byte array"

    invoke-direct {v1, v2, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
