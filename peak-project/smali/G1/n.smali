.class public abstract LG1/n;
.super Landroid/view/ViewGroup;
.source "SourceFile"

# interfaces
.implements LV1/f;
.implements Lv0/j;
.implements Lg1/t0;
.implements LV1/h;


# instance fields
.field public final I:LZ0/d;

.field public final J:Landroid/view/View;

.field public final K:Lg1/s0;

.field public L:LK4/a;

.field public M:Z

.field public N:LK4/a;

.field public O:LK4/a;

.field public P:LH0/q;

.field public Q:LK4/c;

.field public R:LD1/c;

.field public S:LK4/c;

.field public T:Landroidx/lifecycle/u;

.field public U:LA2/f;

.field public final V:[I

.field public W:J

.field public a0:LV1/V;

.field public final b0:LG1/m;

.field public final c0:LG1/m;

.field public d0:LK4/c;

.field public final e0:[I

.field public f0:I

.field public g0:I

.field public final h0:LV1/g;

.field public i0:Z

.field public final j0:Lg1/I;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lv0/u;ILZ0/d;Landroid/view/View;Lg1/s0;)V
    .locals 3

    const/4 p3, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, LG1/n;->I:LZ0/d;

    iput-object p5, p0, LG1/n;->J:Landroid/view/View;

    iput-object p6, p0, LG1/n;->K:Lg1/s0;

    if-eqz p2, :cond_0

    sget-object p1, Lh1/b1;->a:Ljava/util/LinkedHashMap;

    const p1, 0x7f09003f

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {p0, v1}, Landroid/view/View;->setSaveFromParentEnabled(Z)V

    invoke-virtual {p0, p5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p1, LG1/b;

    move-object p2, p0

    check-cast p2, LG1/w;

    invoke-direct {p1, p2, v1}, LG1/b;-><init>(Landroid/view/ViewGroup;I)V

    invoke-static {p0, p1}, LV1/x;->f(Landroid/view/View;LV1/z;)V

    invoke-static {p0, p0}, LV1/r;->g(Landroid/view/View;LV1/h;)V

    sget-object p1, LG1/l;->L:LG1/l;

    iput-object p1, p0, LG1/n;->L:LK4/a;

    sget-object p1, LG1/l;->K:LG1/l;

    iput-object p1, p0, LG1/n;->N:LK4/a;

    sget-object p1, LG1/l;->J:LG1/l;

    iput-object p1, p0, LG1/n;->O:LK4/a;

    sget-object p1, LH0/n;->a:LH0/n;

    iput-object p1, p0, LG1/n;->P:LH0/q;

    invoke-static {}, LO3/y;->a()LD1/d;

    move-result-object p1

    iput-object p1, p0, LG1/n;->R:LD1/c;

    new-array p1, p3, [I

    iput-object p1, p0, LG1/n;->V:[I

    const-wide/16 p5, 0x0

    iput-wide p5, p0, LG1/n;->W:J

    new-instance p1, LG1/m;

    invoke-direct {p1, p2, v0}, LG1/m;-><init>(LG1/w;I)V

    iput-object p1, p0, LG1/n;->b0:LG1/m;

    new-instance p1, LG1/m;

    invoke-direct {p1, p2, v1}, LG1/m;-><init>(LG1/w;I)V

    iput-object p1, p0, LG1/n;->c0:LG1/m;

    new-array p1, p3, [I

    iput-object p1, p0, LG1/n;->e0:[I

    const/high16 p1, -0x80000000

    iput p1, p0, LG1/n;->f0:I

    iput p1, p0, LG1/n;->g0:I

    new-instance p1, LV1/g;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LG1/n;->h0:LV1/g;

    new-instance p1, Lg1/I;

    const/4 p5, 0x3

    invoke-direct {p1, p5, v1, v1}, Lg1/I;-><init>(IIZ)V

    iput-object p2, p1, Lg1/I;->V:LG1/w;

    invoke-static {p4}, Landroidx/compose/ui/input/nestedscroll/a;->a(LZ0/d;)LH0/q;

    move-result-object p4

    sget-object p5, LG1/c;->L:LG1/c;

    new-instance p6, Landroidx/compose/ui/semantics/AppendedSemanticsElement;

    invoke-direct {p6, p5, v0}, Landroidx/compose/ui/semantics/AppendedSemanticsElement;-><init>(LK4/c;Z)V

    invoke-interface {p4, p6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p4

    new-instance p5, La1/x;

    invoke-direct {p5}, La1/x;-><init>()V

    new-instance p6, LG1/g;

    invoke-direct {p6, p2, v0}, LG1/g;-><init>(LG1/w;I)V

    iput-object p6, p5, La1/x;->a:LG1/g;

    new-instance p6, LV2/w0;

    invoke-direct {p6}, LV2/w0;-><init>()V

    iget-object v0, p5, La1/x;->b:LV2/w0;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    iput-object v2, v0, LV2/w0;->J:Ljava/lang/Object;

    :cond_1
    iput-object p6, p5, La1/x;->b:LV2/w0;

    iput-object p5, p6, LV2/w0;->J:Ljava/lang/Object;

    invoke-virtual {p0, p6}, LG1/n;->setOnRequestDisallowInterceptTouchEvent$ui_release(LK4/c;)V

    invoke-interface {p4, p5}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p4

    new-instance p5, LG1/i;

    invoke-direct {p5, p2, p1, p2}, LG1/i;-><init>(LG1/w;Lg1/I;LG1/w;)V

    invoke-static {p4, p5}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object p4

    new-instance p5, LG1/f;

    invoke-direct {p5, p2, p1, p3}, LG1/f;-><init>(LG1/w;Lg1/I;I)V

    invoke-static {p4, p5}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object p3

    iget-object p4, p0, LG1/n;->P:LH0/q;

    invoke-interface {p4, p3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p4

    invoke-virtual {p1, p4}, Lg1/I;->f0(LH0/q;)V

    new-instance p4, LG1/d;

    invoke-direct {p4, p1, v1, p3}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iput-object p4, p0, LG1/n;->Q:LK4/c;

    iget-object p3, p0, LG1/n;->R:LD1/c;

    invoke-virtual {p1, p3}, Lg1/I;->b0(LD1/c;)V

    new-instance p3, LG1/e;

    invoke-direct {p3, v1, p1}, LG1/e;-><init>(ILjava/lang/Object;)V

    iput-object p3, p0, LG1/n;->S:LK4/c;

    new-instance p3, LG1/f;

    invoke-direct {p3, p2, p1, v1}, LG1/f;-><init>(LG1/w;Lg1/I;I)V

    iput-object p3, p1, Lg1/I;->t0:LG1/f;

    new-instance p3, LG1/g;

    invoke-direct {p3, p2, v1}, LG1/g;-><init>(LG1/w;I)V

    iput-object p3, p1, Lg1/I;->u0:LG1/g;

    new-instance p3, LG1/h;

    invoke-direct {p3, p2, p1}, LG1/h;-><init>(LG1/w;Lg1/I;)V

    invoke-virtual {p1, p3}, Lg1/I;->e0(Le1/L;)V

    iput-object p1, p0, LG1/n;->j0:Lg1/I;

    return-void
.end method

.method private final getSnapshotObserver()Lg1/u0;
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Expected AndroidViewHolder to be attached when observing reads."

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LG1/n;->K:Lg1/s0;

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic j(LG1/w;)Lg1/u0;
    .locals 0

    invoke-direct {p0}, LG1/n;->getSnapshotObserver()Lg1/u0;

    move-result-object p0

    return-object p0
.end method

.method public static final k(LG1/w;III)I
    .locals 1

    const/high16 p0, 0x40000000    # 2.0f

    if-gez p3, :cond_3

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x2

    const v0, 0x7fffffff

    if-ne p3, p1, :cond_1

    if-eq p2, v0, :cond_1

    const/high16 p0, -0x80000000

    invoke-static {p2, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    if-ne p3, p1, :cond_2

    if-eq p2, v0, :cond_2

    invoke-static {p2, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    invoke-static {p0, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    goto :goto_1

    :cond_3
    :goto_0
    invoke-static {p3, p1, p2}, LO3/y3;->e(III)I

    move-result p1

    invoke-static {p1, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    :goto_1
    return p0
.end method

.method public static l(LN1/b;IIII)LN1/b;
    .locals 2

    iget v0, p0, LN1/b;->a:I

    sub-int/2addr v0, p1

    const/4 p1, 0x0

    if-gez v0, :cond_0

    move v0, p1

    :cond_0
    iget v1, p0, LN1/b;->b:I

    sub-int/2addr v1, p2

    if-gez v1, :cond_1

    move v1, p1

    :cond_1
    iget p2, p0, LN1/b;->c:I

    sub-int/2addr p2, p3

    if-gez p2, :cond_2

    move p2, p1

    :cond_2
    iget p0, p0, LN1/b;->d:I

    sub-int/2addr p0, p4

    if-gez p0, :cond_3

    goto :goto_0

    :cond_3
    move p1, p0

    :goto_0
    invoke-static {v0, v1, p2, p1}, LN1/b;->b(IIII)LN1/b;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/view/View;Landroid/view/View;II)V
    .locals 0

    const/4 p1, 0x1

    iget-object p2, p0, LG1/n;->h0:LV1/g;

    if-ne p4, p1, :cond_0

    iput p3, p2, LV1/g;->b:I

    goto :goto_0

    :cond_0
    iput p3, p2, LV1/g;->a:I

    :goto_0
    return-void
.end method

.method public final b(Landroid/view/View;I)V
    .locals 2

    iget-object p1, p0, LG1/n;->h0:LV1/g;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    iput v1, p1, LV1/g;->b:I

    goto :goto_0

    :cond_0
    iput v1, p1, LV1/g;->a:I

    :goto_0
    return-void
.end method

.method public final c()V
    .locals 1

    iget-object v0, p0, LG1/n;->N:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    return-void
.end method

.method public final d(Landroidx/core/widget/NestedScrollView;IIIII[I)V
    .locals 13

    move-object v0, p0

    iget-object v1, v0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isNestedScrollingEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    move v1, p2

    int-to-float v1, v1

    const/4 v2, -0x1

    int-to-float v2, v2

    mul-float/2addr v1, v2

    move/from16 v3, p3

    int-to-float v3, v3

    mul-float/2addr v3, v2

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

    move/from16 v5, p4

    int-to-float v5, v5

    mul-float/2addr v5, v2

    move/from16 v6, p5

    int-to-float v6, v6

    mul-float/2addr v6, v2

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v10, v2

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    shl-long/2addr v10, v1

    and-long/2addr v5, v8

    or-long/2addr v5, v10

    const/4 v2, 0x1

    if-nez p6, :cond_1

    move v7, v2

    goto :goto_0

    :cond_1
    const/4 v7, 0x2

    :goto_0
    iget-object v10, v0, LG1/n;->I:LZ0/d;

    iget-object v10, v10, LZ0/d;->a:LZ0/g;

    const/4 v11, 0x0

    if-eqz v10, :cond_2

    iget-boolean v12, v10, LH0/p;->V:Z

    if-eqz v12, :cond_2

    invoke-static {v10}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v10

    move-object v11, v10

    check-cast v11, LZ0/g;

    :cond_2
    if-eqz v11, :cond_3

    move-object p1, v11

    move-wide p2, v3

    move-wide/from16 p4, v5

    move/from16 p6, v7

    invoke-virtual/range {p1 .. p6}, LZ0/g;->j0(JJI)J

    move-result-wide v3

    goto :goto_1

    :cond_3
    const-wide/16 v3, 0x0

    :goto_1
    shr-long v5, v3, v1

    long-to-int v1, v5

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Lh1/J;->g(F)I

    move-result v1

    const/4 v5, 0x0

    aput v1, p7, v5

    and-long/2addr v3, v8

    long-to-int v1, v3

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Lh1/J;->g(F)I

    move-result v1

    aput v1, p7, v2

    return-void
.end method

.method public final e(Landroid/view/View;LV1/V;)LV1/V;
    .locals 0

    new-instance p1, LV1/V;

    invoke-direct {p1, p2}, LV1/V;-><init>(LV1/V;)V

    iput-object p1, p0, LG1/n;->a0:LV1/V;

    invoke-virtual {p0, p2}, LG1/n;->m(LV1/V;)LV1/V;

    move-result-object p1

    return-object p1
.end method

.method public final f(II[II)V
    .locals 7

    iget-object v0, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isNestedScrollingEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    int-to-float p1, p1

    const/4 v0, -0x1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    int-to-float p2, p2

    mul-float/2addr p2, v0

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v0, p1

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    const-wide v3, 0xffffffffL

    and-long/2addr p1, v3

    or-long/2addr p1, v0

    const/4 v0, 0x1

    if-nez p4, :cond_1

    move p4, v0

    goto :goto_0

    :cond_1
    const/4 p4, 0x2

    :goto_0
    iget-object v1, p0, LG1/n;->I:LZ0/d;

    iget-object v1, v1, LZ0/d;->a:LZ0/g;

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    iget-boolean v6, v1, LH0/p;->V:Z

    if-eqz v6, :cond_2

    invoke-static {v1}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v1

    move-object v5, v1

    check-cast v5, LZ0/g;

    :cond_2
    if-eqz v5, :cond_3

    invoke-virtual {v5, p4, p1, p2}, LZ0/g;->F0(IJ)J

    move-result-wide p1

    goto :goto_1

    :cond_3
    const-wide/16 p1, 0x0

    :goto_1
    shr-long v1, p1, v2

    long-to-int p4, v1

    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    invoke-static {p4}, Lh1/J;->g(F)I

    move-result p4

    const/4 v1, 0x0

    aput p4, p3, v1

    and-long/2addr p1, v3

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-static {p1}, Lh1/J;->g(F)I

    move-result p1

    aput p1, p3, v0

    return-void
.end method

.method public final g(Landroidx/core/widget/NestedScrollView;IIIII)V
    .locals 12

    move-object v0, p0

    iget-object v1, v0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isNestedScrollingEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    move v1, p2

    int-to-float v1, v1

    const/4 v2, -0x1

    int-to-float v2, v2

    mul-float/2addr v1, v2

    move v3, p3

    int-to-float v3, v3

    mul-float/2addr v3, v2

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

    move/from16 v5, p4

    int-to-float v5, v5

    mul-float/2addr v5, v2

    move/from16 v6, p5

    int-to-float v6, v6

    mul-float/2addr v6, v2

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v10, v2

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    shl-long v1, v10, v1

    and-long/2addr v5, v8

    or-long/2addr v1, v5

    if-nez p6, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x2

    :goto_0
    iget-object v6, v0, LG1/n;->I:LZ0/d;

    iget-object v6, v6, LZ0/d;->a:LZ0/g;

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    iget-boolean v8, v6, LH0/p;->V:Z

    if-eqz v8, :cond_2

    invoke-static {v6}, Lg1/f;->j(Lg1/G0;)Lg1/G0;

    move-result-object v6

    move-object v7, v6

    check-cast v7, LZ0/g;

    :cond_2
    if-eqz v7, :cond_3

    move-object p1, v7

    move-wide p2, v3

    move-wide/from16 p4, v1

    move/from16 p6, v5

    invoke-virtual/range {p1 .. p6}, LZ0/g;->j0(JJI)J

    :cond_3
    return-void
.end method

.method public final gatherTransparentRegion(Landroid/graphics/Region;)Z
    .locals 9

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, LG1/n;->e0:[I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v2, 0x0

    aget v4, v1, v2

    aget v5, v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int v6, v2, v4

    aget v1, v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int v7, v2, v1

    sget-object v8, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Region;->op(IIIILandroid/graphics/Region$Op;)Z

    return v0
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getDensity()LD1/c;
    .locals 1

    iget-object v0, p0, LG1/n;->R:LD1/c;

    return-object v0
.end method

.method public final getInteropView()Landroid/view/View;
    .locals 1

    iget-object v0, p0, LG1/n;->J:Landroid/view/View;

    return-object v0
.end method

.method public final getLayoutNode()Lg1/I;
    .locals 1

    iget-object v0, p0, LG1/n;->j0:Lg1/I;

    return-object v0
.end method

.method public getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    iget-object v0, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    :cond_0
    return-object v0
.end method

.method public final getLifecycleOwner()Landroidx/lifecycle/u;
    .locals 1

    iget-object v0, p0, LG1/n;->T:Landroidx/lifecycle/u;

    return-object v0
.end method

.method public final getModifier()LH0/q;
    .locals 1

    iget-object v0, p0, LG1/n;->P:LH0/q;

    return-object v0
.end method

.method public getNestedScrollAxes()I
    .locals 2

    iget-object v0, p0, LG1/n;->h0:LV1/g;

    iget v1, v0, LV1/g;->a:I

    iget v0, v0, LV1/g;->b:I

    or-int/2addr v0, v1

    return v0
.end method

.method public final getOnDensityChanged$ui_release()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, LG1/n;->S:LK4/c;

    return-object v0
.end method

.method public final getOnModifierChanged$ui_release()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, LG1/n;->Q:LK4/c;

    return-object v0
.end method

.method public final getOnRequestDisallowInterceptTouchEvent$ui_release()LK4/c;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/c;"
        }
    .end annotation

    iget-object v0, p0, LG1/n;->d0:LK4/c;

    return-object v0
.end method

.method public final getRelease()LK4/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/a;"
        }
    .end annotation

    iget-object v0, p0, LG1/n;->O:LK4/a;

    return-object v0
.end method

.method public final getReset()LK4/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/a;"
        }
    .end annotation

    iget-object v0, p0, LG1/n;->N:LK4/a;

    return-object v0
.end method

.method public final getSavedStateRegistryOwner()LA2/f;
    .locals 1

    iget-object v0, p0, LG1/n;->U:LA2/f;

    return-object v0
.end method

.method public final getUpdate()LK4/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "LK4/a;"
        }
    .end annotation

    iget-object v0, p0, LG1/n;->L:LK4/a;

    return-object v0
.end method

.method public final getView()Landroid/view/View;
    .locals 1

    iget-object v0, p0, LG1/n;->J:Landroid/view/View;

    return-object v0
.end method

.method public final h()V
    .locals 1

    iget-object v0, p0, LG1/n;->O:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final i(Landroid/view/View;Landroid/view/View;II)Z
    .locals 0

    and-int/lit8 p1, p3, 0x2

    const/4 p2, 0x1

    if-nez p1, :cond_1

    and-int/lit8 p1, p3, 0x1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :cond_1
    :goto_0
    return p2
.end method

.method public final invalidateChildInParent([ILandroid/graphics/Rect;)Landroid/view/ViewParent;
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->invalidateChildInParent([ILandroid/graphics/Rect;)Landroid/view/ViewParent;

    iget-boolean p1, p0, LG1/n;->i0:Z

    if-eqz p1, :cond_0

    new-instance p1, LG1/a;

    iget-object p2, p0, LG1/n;->c0:LG1/m;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2}, LG1/a;-><init>(ILjava/lang/Object;)V

    iget-object p2, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, LG1/n;->j0:Lg1/I;

    invoke-virtual {p1}, Lg1/I;->B()V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final isNestedScrollingEnabled()Z
    .locals 1

    iget-object v0, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isNestedScrollingEnabled()Z

    move-result v0

    return v0
.end method

.method public final m(LV1/V;)LV1/V;
    .locals 14

    iget-object v0, p1, LV1/V;->a:LV1/S;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, LV1/S;->g(I)LN1/b;

    move-result-object v1

    sget-object v2, LN1/b;->e:LN1/b;

    invoke-virtual {v1, v2}, LN1/b;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, -0x9

    invoke-virtual {v0, v1}, LV1/S;->h(I)LN1/b;

    move-result-object v1

    invoke-virtual {v1, v2}, LN1/b;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, LV1/S;->f()LV1/d;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-object p1

    :cond_1
    :goto_0
    iget-object v0, p0, LG1/n;->j0:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    iget-object v1, v0, Lg1/u;->x0:Lg1/D0;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lg1/j0;->j0(J)J

    move-result-wide v1

    invoke-static {v1, v2}, LO3/A;->a(J)J

    move-result-wide v1

    const/16 v3, 0x20

    shr-long v4, v1, v3

    long-to-int v4, v4

    const/4 v5, 0x0

    if-gez v4, :cond_3

    move v4, v5

    :cond_3
    const-wide v6, 0xffffffffL

    and-long/2addr v1, v6

    long-to-int v1, v1

    if-gez v1, :cond_4

    move v1, v5

    :cond_4
    invoke-static {v0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v2

    invoke-interface {v2}, Le1/v;->e0()J

    move-result-wide v8

    shr-long v10, v8, v3

    long-to-int v2, v10

    and-long/2addr v8, v6

    long-to-int v8, v8

    iget-wide v9, v0, Le1/X;->K:J

    shr-long v11, v9, v3

    long-to-int v11, v11

    and-long/2addr v9, v6

    long-to-int v9, v9

    int-to-float v10, v11

    int-to-float v9, v9

    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v12, v9

    shl-long v9, v10, v3

    and-long v11, v12, v6

    or-long/2addr v9, v11

    invoke-virtual {v0, v9, v10}, Lg1/j0;->j0(J)J

    move-result-wide v9

    invoke-static {v9, v10}, LO3/A;->a(J)J

    move-result-wide v9

    shr-long v11, v9, v3

    long-to-int v0, v11

    sub-int/2addr v2, v0

    if-gez v2, :cond_5

    move v2, v5

    :cond_5
    and-long/2addr v6, v9

    long-to-int v0, v6

    sub-int/2addr v8, v0

    if-gez v8, :cond_6

    goto :goto_1

    :cond_6
    move v5, v8

    :goto_1
    if-nez v4, :cond_7

    if-nez v1, :cond_7

    if-nez v2, :cond_7

    if-nez v5, :cond_7

    goto :goto_2

    :cond_7
    iget-object p1, p1, LV1/V;->a:LV1/S;

    invoke-virtual {p1, v4, v1, v2, v5}, LV1/S;->n(IIII)LV1/V;

    move-result-object p1

    :goto_2
    return-object p1
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    iget-object v0, p0, LG1/n;->b0:LG1/m;

    invoke-virtual {v0}, LG1/m;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onDescendantInvalidated(Landroid/view/View;Landroid/view/View;)V

    iget-boolean p1, p0, LG1/n;->i0:Z

    if-eqz p1, :cond_0

    new-instance p1, LG1/a;

    iget-object p2, p0, LG1/n;->c0:LG1/m;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2}, LG1/a;-><init>(ILjava/lang/Object;)V

    iget-object p2, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, LG1/n;->j0:Lg1/I;

    invoke-virtual {p1}, Lg1/I;->B()V

    :goto_0
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/ViewGroup;->onDetachedFromWindow()V

    invoke-direct {p0}, LG1/n;->getSnapshotObserver()Lg1/u0;

    move-result-object v0

    iget-object v0, v0, Lg1/u0;->a:LF0/z;

    invoke-virtual {v0, p0}, LF0/z;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    iget-object p1, p0, LG1/n;->J:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p4, p5}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 3

    iget-object v0, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p0, :cond_0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void

    :cond_1
    invoke-virtual {v0, p1, p2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setMeasuredDimension(II)V

    iput p1, p0, LG1/n;->f0:I

    iput p2, p0, LG1/n;->g0:I

    return-void
.end method

.method public final onNestedFling(Landroid/view/View;FFZ)Z
    .locals 7

    iget-object p1, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isNestedScrollingEnabled()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/high16 p1, -0x40800000    # -1.0f

    mul-float/2addr p2, p1

    mul-float/2addr p3, p1

    invoke-static {p2, p3}, LO3/E;->a(FF)J

    move-result-wide v4

    iget-object p1, p0, LG1/n;->I:LZ0/d;

    invoke-virtual {p1}, LZ0/d;->c()LU4/w;

    move-result-object p1

    new-instance p2, LG1/j;

    const/4 v6, 0x0

    move-object v1, p2

    move v2, p4

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, LG1/j;-><init>(ZLG1/n;JLB4/d;)V

    const/4 p3, 0x3

    const/4 p4, 0x0

    invoke-static {p1, p4, p4, p2, p3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return v0
.end method

.method public final onNestedPreFling(Landroid/view/View;FF)Z
    .locals 3

    iget-object p1, p0, LG1/n;->J:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isNestedScrollingEnabled()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/high16 p1, -0x40800000    # -1.0f

    mul-float/2addr p2, p1

    mul-float/2addr p3, p1

    invoke-static {p2, p3}, LO3/E;->a(FF)J

    move-result-wide p1

    iget-object p3, p0, LG1/n;->I:LZ0/d;

    invoke-virtual {p3}, LZ0/d;->c()LU4/w;

    move-result-object p3

    new-instance v1, LG1/k;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, LG1/k;-><init>(LG1/n;JLB4/d;)V

    const/4 p1, 0x3

    invoke-static {p3, v2, v2, v1, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return v0
.end method

.method public final onWindowVisibilityChanged(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    return-void
.end method

.method public final r0()Z
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    return v0
.end method

.method public final requestDisallowInterceptTouchEvent(Z)V
    .locals 2

    iget-object v0, p0, LG1/n;->d0:LK4/c;

    if-eqz v0, :cond_0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V

    return-void
.end method

.method public final setDensity(LD1/c;)V
    .locals 1

    iget-object v0, p0, LG1/n;->R:LD1/c;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, LG1/n;->R:LD1/c;

    iget-object v0, p0, LG1/n;->S:LK4/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setLifecycleOwner(Landroidx/lifecycle/u;)V
    .locals 1

    iget-object v0, p0, LG1/n;->T:Landroidx/lifecycle/u;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, LG1/n;->T:Landroidx/lifecycle/u;

    invoke-static {p0, p1}, Landroidx/lifecycle/Q;->h(Landroid/view/View;Landroidx/lifecycle/u;)V

    :cond_0
    return-void
.end method

.method public final setModifier(LH0/q;)V
    .locals 1

    iget-object v0, p0, LG1/n;->P:LH0/q;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, LG1/n;->P:LH0/q;

    iget-object v0, p0, LG1/n;->Q:LK4/c;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setOnDensityChanged$ui_release(LK4/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/n;->S:LK4/c;

    return-void
.end method

.method public final setOnModifierChanged$ui_release(LK4/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/n;->Q:LK4/c;

    return-void
.end method

.method public final setOnRequestDisallowInterceptTouchEvent$ui_release(LK4/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/n;->d0:LK4/c;

    return-void
.end method

.method public final setRelease(LK4/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/n;->O:LK4/a;

    return-void
.end method

.method public final setReset(LK4/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/n;->N:LK4/a;

    return-void
.end method

.method public final setSavedStateRegistryOwner(LA2/f;)V
    .locals 1

    iget-object v0, p0, LG1/n;->U:LA2/f;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, LG1/n;->U:LA2/f;

    const v0, 0x7f0900ca

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setUpdate(LK4/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LK4/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, LG1/n;->L:LK4/a;

    const/4 p1, 0x1

    iput-boolean p1, p0, LG1/n;->M:Z

    iget-object p1, p0, LG1/n;->b0:LG1/m;

    invoke-virtual {p1}, LG1/m;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
