.class public final Lh1/B;
.super LV1/b;
.source "SourceFile"


# static fields
.field public static final Q:LO/x;


# instance fields
.field public A:Z

.field public B:LY/C;

.field public C:LO/y;

.field public final D:LO/z;

.field public final E:LO/w;

.field public final F:LO/w;

.field public final G:Ljava/lang/String;

.field public final H:Ljava/lang/String;

.field public final I:Lz1/l;

.field public final J:LO/y;

.field public K:Lh1/I0;

.field public L:Z

.field public final M:LO/w;

.field public final N:LG1/a;

.field public final O:Ljava/util/ArrayList;

.field public final P:Lh1/A;

.field public final d:Lh1/v;

.field public e:I

.field public final f:Lh1/A;

.field public final g:Landroid/view/accessibility/AccessibilityManager;

.field public h:J

.field public final i:Lh1/w;

.field public final j:Lh1/x;

.field public k:Ljava/util/List;

.field public final l:Landroid/os/Handler;

.field public final m:Lh1/y;

.field public n:I

.field public o:I

.field public p:LW1/e;

.field public q:LW1/e;

.field public r:Z

.field public final s:LO/y;

.field public final t:LO/y;

.field public final u:LO/W;

.field public final v:LO/W;

.field public w:I

.field public x:Ljava/lang/Integer;

.field public final y:LO/g;

.field public final z:LW4/c;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/16 v0, 0x20

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sget-object v2, LO/l;->a:LO/x;

    new-instance v2, LO/x;

    invoke-direct {v2, v0}, LO/x;-><init>(I)V

    iget v3, v2, LO/x;->b:I

    if-ltz v3, :cond_2

    add-int/lit8 v4, v3, 0x20

    iget-object v5, v2, LO/x;->a:[I

    array-length v6, v5

    if-ge v6, v4, :cond_0

    array-length v6, v5

    mul-int/lit8 v6, v6, 0x3

    div-int/lit8 v6, v6, 0x2

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    const-string v6, "copyOf(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v5, v2, LO/x;->a:[I

    :cond_0
    iget-object v5, v2, LO/x;->a:[I

    iget v6, v2, LO/x;->b:I

    if-eq v3, v6, :cond_1

    invoke-static {v4, v3, v6, v5, v5}, Ly4/k;->e(III[I[I)V

    :cond_1
    const/16 v4, 0xc

    const/4 v6, 0x0

    invoke-static {v3, v6, v4, v1, v5}, Ly4/k;->i(III[I[I)V

    iget v1, v2, LO/x;->b:I

    add-int/2addr v1, v0

    iput v1, v2, LO/x;->b:I

    sput-object v2, Lh1/B;->Q:LO/x;

    return-void

    :cond_2
    const-string v0, ""

    invoke-static {v0}, LP/a;->d(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    nop

    :array_0
    .array-data 4
        0x7f090007
        0x7f090008
        0x7f090013
        0x7f09001e
        0x7f090021
        0x7f090022
        0x7f090023
        0x7f090024
        0x7f090025
        0x7f090026
        0x7f090009
        0x7f09000a
        0x7f09000b
        0x7f09000c
        0x7f09000d
        0x7f09000e
        0x7f09000f
        0x7f090010
        0x7f090011
        0x7f090012
        0x7f090014
        0x7f090015
        0x7f090016
        0x7f090017
        0x7f090018
        0x7f090019
        0x7f09001a
        0x7f09001b
        0x7f09001c
        0x7f09001d
        0x7f09001f
        0x7f090020
    .end array-data
.end method

.method public constructor <init>(Lh1/v;)V
    .locals 6

    const/4 v0, 0x1

    invoke-direct {p0}, LV1/b;-><init>()V

    iput-object p1, p0, Lh1/B;->d:Lh1/v;

    const/high16 v1, -0x80000000

    iput v1, p0, Lh1/B;->e:I

    new-instance v2, Lh1/A;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lh1/A;-><init>(Lh1/B;I)V

    iput-object v2, p0, Lh1/B;->f:Lh1/A;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "accessibility"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v4, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/accessibility/AccessibilityManager;

    iput-object v2, p0, Lh1/B;->g:Landroid/view/accessibility/AccessibilityManager;

    const-wide/16 v4, 0x64

    iput-wide v4, p0, Lh1/B;->h:J

    new-instance v4, Lh1/w;

    invoke-direct {v4, p0}, Lh1/w;-><init>(Lh1/B;)V

    iput-object v4, p0, Lh1/B;->i:Lh1/w;

    new-instance v4, Lh1/x;

    invoke-direct {v4, p0}, Lh1/x;-><init>(Lh1/B;)V

    iput-object v4, p0, Lh1/B;->j:Lh1/x;

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/view/accessibility/AccessibilityManager;->getEnabledAccessibilityServiceList(I)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lh1/B;->k:Ljava/util/List;

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lh1/B;->l:Landroid/os/Handler;

    new-instance v2, Lh1/y;

    invoke-direct {v2, p0}, Lh1/y;-><init>(Lh1/B;)V

    iput-object v2, p0, Lh1/B;->m:Lh1/y;

    iput v1, p0, Lh1/B;->n:I

    iput v1, p0, Lh1/B;->o:I

    new-instance v1, LO/y;

    invoke-direct {v1}, LO/y;-><init>()V

    iput-object v1, p0, Lh1/B;->s:LO/y;

    new-instance v1, LO/y;

    invoke-direct {v1}, LO/y;-><init>()V

    iput-object v1, p0, Lh1/B;->t:LO/y;

    new-instance v1, LO/W;

    invoke-direct {v1, v3}, LO/W;-><init>(I)V

    iput-object v1, p0, Lh1/B;->u:LO/W;

    new-instance v1, LO/W;

    invoke-direct {v1, v3}, LO/W;-><init>(I)V

    iput-object v1, p0, Lh1/B;->v:LO/W;

    iput v4, p0, Lh1/B;->w:I

    new-instance v1, LO/g;

    invoke-direct {v1, v3}, LO/g;-><init>(I)V

    iput-object v1, p0, Lh1/B;->y:LO/g;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v1

    iput-object v1, p0, Lh1/B;->z:LW4/c;

    iput-boolean v0, p0, Lh1/B;->A:Z

    sget-object v1, LO/n;->a:LO/y;

    const-string v2, "null cannot be cast to non-null type androidx.collection.IntObjectMap<V of androidx.collection.IntObjectMapKt.intObjectMapOf>"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lh1/B;->C:LO/y;

    new-instance v3, LO/z;

    invoke-direct {v3}, LO/z;-><init>()V

    iput-object v3, p0, Lh1/B;->D:LO/z;

    new-instance v3, LO/w;

    invoke-direct {v3}, LO/w;-><init>()V

    iput-object v3, p0, Lh1/B;->E:LO/w;

    new-instance v3, LO/w;

    invoke-direct {v3}, LO/w;-><init>()V

    iput-object v3, p0, Lh1/B;->F:LO/w;

    const-string v3, "android.view.accessibility.extra.EXTRA_DATA_TEST_TRAVERSALBEFORE_VAL"

    iput-object v3, p0, Lh1/B;->G:Ljava/lang/String;

    const-string v3, "android.view.accessibility.extra.EXTRA_DATA_TEST_TRAVERSALAFTER_VAL"

    iput-object v3, p0, Lh1/B;->H:Ljava/lang/String;

    new-instance v3, Lz1/l;

    invoke-direct {v3}, Lz1/l;-><init>()V

    iput-object v3, p0, Lh1/B;->I:Lz1/l;

    new-instance v3, LO/y;

    invoke-direct {v3}, LO/y;-><init>()V

    iput-object v3, p0, Lh1/B;->J:LO/y;

    new-instance v3, Lh1/I0;

    invoke-virtual {p1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v4

    invoke-virtual {v4}, Lo1/q;->a()Lo1/o;

    move-result-object v4

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v3, v4, v1}, Lh1/I0;-><init>(Lo1/o;LO/m;)V

    iput-object v3, p0, Lh1/B;->K:Lh1/I0;

    sget v1, LO/j;->a:I

    new-instance v1, LO/w;

    invoke-direct {v1}, LO/w;-><init>()V

    iput-object v1, p0, Lh1/B;->M:LO/w;

    new-instance v1, LO0/e;

    invoke-direct {v1, v0, p0}, LO0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance p1, LG1/a;

    const/16 v1, 0x12

    invoke-direct {p1, v1, p0}, LG1/a;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lh1/B;->N:LG1/a;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lh1/B;->O:Ljava/util/ArrayList;

    new-instance p1, Lh1/A;

    invoke-direct {p1, p0, v0}, Lh1/A;-><init>(Lh1/B;I)V

    iput-object p1, p0, Lh1/B;->P:Lh1/A;

    return-void
.end method

.method public static synthetic A(Lh1/B;IILjava/lang/Integer;I)V
    .locals 1

    and-int/lit8 p4, p4, 0x4

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    move-object p3, v0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lh1/B;->z(IILjava/lang/Integer;Ljava/util/List;)Z

    return-void
.end method

.method public static H(LO0/q;)Landroid/graphics/Rect;
    .locals 4

    instance-of v0, p0, LO0/I;

    if-nez v0, :cond_1

    instance-of v0, p0, LO0/J;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0}, LO0/q;->w()LN0/c;

    move-result-object p0

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, LN0/c;->a:F

    float-to-int v1, v1

    iget v2, p0, LN0/c;->b:F

    float-to-int v2, v2

    iget v3, p0, LN0/c;->c:F

    float-to-int v3, v3

    iget p0, p0, LN0/c;->d:F

    float-to-int p0, p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p0, v0

    :goto_1
    return-object p0
.end method

.method public static I(LO0/q;)[F
    .locals 11

    instance-of v0, p0, LO0/J;

    if-eqz v0, :cond_0

    check-cast p0, LO0/J;

    iget-object v0, p0, LO0/J;->e:LN0/d;

    iget-wide v0, v0, LN0/d;->e:J

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iget-object p0, p0, LO0/J;->e:LN0/d;

    iget-wide v3, p0, LN0/d;->e:J

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v1, v3

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    iget-wide v3, p0, LN0/d;->f:J

    shr-long/2addr v3, v2

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    iget-wide v7, p0, LN0/d;->f:J

    and-long/2addr v7, v5

    long-to-int v4, v7

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    iget-wide v7, p0, LN0/d;->g:J

    shr-long/2addr v7, v2

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    iget-wide v8, p0, LN0/d;->g:J

    and-long/2addr v8, v5

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iget-wide v9, p0, LN0/d;->h:J

    shr-long/2addr v9, v2

    long-to-int v2, v9

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget-wide v9, p0, LN0/d;->h:J

    and-long/2addr v5, v9

    long-to-int p0, v5

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    const/16 v5, 0x8

    new-array v5, v5, [F

    const/4 v6, 0x0

    aput v0, v5, v6

    const/4 v0, 0x1

    aput v1, v5, v0

    const/4 v0, 0x2

    aput v3, v5, v0

    const/4 v0, 0x3

    aput v4, v5, v0

    const/4 v0, 0x4

    aput v7, v5, v0

    const/4 v0, 0x5

    aput v8, v5, v0

    const/4 v0, 0x6

    aput v2, v5, v0

    const/4 v0, 0x7

    aput p0, v5, v0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    return-object v5
.end method

.method public static J(LO0/q;)Landroid/graphics/Region;
    .locals 6

    instance-of v0, p0, LO0/H;

    if-eqz v0, :cond_1

    new-instance v0, Landroid/graphics/Region;

    check-cast p0, LO0/H;

    iget-object v1, p0, LO0/H;->e:LO0/j;

    invoke-virtual {v1}, LO0/j;->c()LN0/c;

    move-result-object v1

    new-instance v2, Landroid/graphics/Rect;

    iget v3, v1, LN0/c;->a:F

    float-to-int v3, v3

    iget v4, v1, LN0/c;->b:F

    float-to-int v4, v4

    iget v5, v1, LN0/c;->c:F

    float-to-int v5, v5

    iget v1, v1, LN0/c;->d:F

    float-to-int v1, v1

    invoke-direct {v2, v3, v4, v5, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v0, v2}, Landroid/graphics/Region;-><init>(Landroid/graphics/Rect;)V

    new-instance v1, Landroid/graphics/Region;

    invoke-direct {v1}, Landroid/graphics/Region;-><init>()V

    iget-object p0, p0, LO0/H;->e:LO0/j;

    if-eqz p0, :cond_0

    iget-object p0, p0, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {v1, p0, v0}, Landroid/graphics/Region;->setPath(Landroid/graphics/Path;Landroid/graphics/Region;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Unable to obtain android.graphics.Path"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public static K(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .locals 3

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const v1, 0x186a0

    if-gt v0, v1, :cond_1

    :goto_0
    return-object p0

    :cond_1
    const v0, 0x1869f

    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v2

    if-eqz v2, :cond_2

    move v1, v0

    :cond_2
    const/4 v0, 0x0

    invoke-interface {p0, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type T of androidx.compose.ui.platform.AndroidComposeViewAccessibilityDelegateCompat.trimToSize"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static p(Lo1/o;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lo1/t;->a:Lo1/w;

    iget-object p0, p0, Lo1/o;->d:Lo1/j;

    iget-object v2, p0, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p0, v1}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v1, ","

    const/4 v2, 0x0

    const/16 v5, 0x3e

    invoke-static/range {v0 .. v5}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    sget-object p0, Lo1/t;->D:Lo1/w;

    invoke-virtual {v2, p0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v2, p0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    move-object p0, v0

    :cond_2
    check-cast p0, Lr1/g;

    if-eqz p0, :cond_3

    iget-object v0, p0, Lr1/g;->J:Ljava/lang/String;

    :cond_3
    return-object v0

    :cond_4
    sget-object p0, Lo1/t;->z:Lo1/w;

    invoke-virtual {v2, p0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_5

    move-object p0, v0

    :cond_5
    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_6

    invoke-static {p0}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr1/g;

    if-eqz p0, :cond_6

    iget-object v0, p0, Lr1/g;->J:Ljava/lang/String;

    :cond_6
    return-object v0
.end method

.method public static final t(Lo1/h;F)Z
    .locals 3

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    iget-object v2, p0, Lo1/h;->a:LK4/a;

    if-gez v1, :cond_0

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v0

    if-gtz v1, :cond_1

    :cond_0
    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object p0, p0, Lo1/h;->b:LK4/a;

    invoke-interface {p0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final u(Lo1/h;)Z
    .locals 3

    iget-object v0, p0, Lo1/h;->a:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    iget-boolean v2, p0, Lo1/h;->c:Z

    if-lez v1, :cond_0

    if-eqz v2, :cond_1

    :cond_0
    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Lo1/h;->b:LK4/a;

    invoke-interface {p0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    cmpg-float p0, v0, p0

    if-gez p0, :cond_2

    if-eqz v2, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final v(Lo1/h;)Z
    .locals 3

    iget-object v0, p0, Lo1/h;->a:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-object v2, p0, Lo1/h;->b:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    cmpg-float v1, v1, v2

    iget-boolean p0, p0, Lo1/h;->c:Z

    if-gez v1, :cond_0

    if-eqz p0, :cond_1

    :cond_0
    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public final B(IILjava/lang/String;)V
    .locals 1

    invoke-virtual {p0, p1}, Lh1/B;->w(I)I

    move-result p1

    const/16 v0, 0x20

    invoke-virtual {p0, p1, v0}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityEvent;->setContentChangeTypes(I)V

    if-eqz p3, :cond_0

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-virtual {p0, p1}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    return-void
.end method

.method public final C(I)V
    .locals 6

    iget-object v0, p0, Lh1/B;->B:LY/C;

    if-eqz v0, :cond_1

    iget-object v1, v0, LY/C;->f:Ljava/lang/Object;

    check-cast v1, Lo1/o;

    iget v2, v1, Lo1/o;->g:I

    if-eq p1, v2, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, LY/C;->e:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    cmp-long p1, v2, v4

    if-gtz p1, :cond_1

    iget p1, v1, Lo1/o;->g:I

    invoke-virtual {p0, p1}, Lh1/B;->w(I)I

    move-result p1

    const/high16 v2, 0x20000

    invoke-virtual {p0, p1, v2}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    iget v2, v0, LY/C;->c:I

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    iget v2, v0, LY/C;->d:I

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    iget v2, v0, LY/C;->a:I

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityEvent;->setAction(I)V

    iget v0, v0, LY/C;->b:I

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setMovementGranularity(I)V

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-static {v1}, Lh1/B;->p(Lo1/o;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p1}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lh1/B;->B:LY/C;

    return-void
.end method

.method public final D(LO/m;)V
    .locals 55

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    new-instance v8, Ljava/util/ArrayList;

    iget-object v9, v6, Lh1/B;->O:Ljava/util/ArrayList;

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    iget-object v10, v7, LO/m;->b:[I

    iget-object v11, v7, LO/m;->a:[J

    array-length v0, v11

    const/4 v12, 0x2

    add-int/lit8 v13, v0, -0x2

    if-ltz v13, :cond_54

    const/4 v15, 0x0

    :goto_0
    aget-wide v0, v11, v15

    not-long v2, v0

    const/16 v16, 0x7

    shl-long v2, v2, v16

    and-long/2addr v2, v0

    const-wide v17, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v2, v2, v17

    cmp-long v2, v2, v17

    if-eqz v2, :cond_53

    sub-int v2, v15, v13

    not-int v2, v2

    ushr-int/lit8 v2, v2, 0x1f

    const/16 v5, 0x8

    rsub-int/lit8 v4, v2, 0x8

    move-wide/from16 v19, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v4, :cond_52

    const-wide/16 v21, 0xff

    and-long v0, v19, v21

    const-wide/16 v23, 0x80

    cmp-long v0, v0, v23

    if-gez v0, :cond_50

    shl-int/lit8 v0, v15, 0x3

    add-int/2addr v0, v3

    aget v2, v10, v0

    iget-object v0, v6, Lh1/B;->J:LO/y;

    invoke-virtual {v0, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/I0;

    if-nez v0, :cond_0

    goto/16 :goto_29

    :cond_0
    invoke-virtual {v7, v2}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/p;

    const/16 v25, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v1, Lo1/p;->a:Lo1/o;

    goto :goto_2

    :cond_1
    move-object/from16 v1, v25

    :goto_2
    if-eqz v1, :cond_4f

    iget-object v14, v1, Lo1/o;->d:Lo1/j;

    iget-object v5, v14, Lo1/j;->I:LO/L;

    iget-object v12, v5, LO/L;->b:[Ljava/lang/Object;

    iget-object v7, v5, LO/L;->c:[Ljava/lang/Object;

    move-object/from16 v28, v10

    iget-object v10, v5, LO/L;->a:[J

    move/from16 v29, v3

    array-length v3, v10

    const/16 v27, 0x2

    add-int/lit8 v3, v3, -0x2

    iget-object v0, v0, Lh1/I0;->a:Lo1/j;

    move-object/from16 v30, v11

    if-ltz v3, :cond_4a

    move/from16 v34, v13

    move-object/from16 v35, v14

    const/4 v11, 0x0

    const/16 v33, 0x0

    :goto_3
    aget-wide v13, v10, v11

    move/from16 v36, v4

    move-object/from16 v37, v5

    not-long v4, v13

    shl-long v4, v4, v16

    and-long/2addr v4, v13

    and-long v4, v4, v17

    cmp-long v4, v4, v17

    if-eqz v4, :cond_49

    sub-int v4, v11, v3

    not-int v4, v4

    ushr-int/lit8 v4, v4, 0x1f

    const/16 v5, 0x8

    rsub-int/lit8 v4, v4, 0x8

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v4, :cond_48

    and-long v38, v13, v21

    cmp-long v38, v38, v23

    if-gez v38, :cond_46

    shl-int/lit8 v38, v11, 0x3

    add-int v38, v38, v5

    aget-object v39, v12, v38

    move/from16 v40, v3

    aget-object v3, v7, v38

    move/from16 v38, v4

    move-object/from16 v4, v39

    check-cast v4, Lo1/w;

    move/from16 v39, v5

    sget-object v5, Lo1/t;->s:Lo1/w;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v41

    if-nez v41, :cond_3

    move-object/from16 v41, v7

    sget-object v7, Lo1/t;->t:Lo1/w;

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_5

    :cond_2
    move-object/from16 v42, v10

    const/4 v10, 0x0

    goto :goto_9

    :cond_3
    move-object/from16 v41, v7

    :goto_5
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v7

    move-object/from16 v42, v10

    const/4 v10, 0x0

    :goto_6
    if-ge v10, v7, :cond_5

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v43

    move/from16 v44, v7

    move-object/from16 v7, v43

    check-cast v7, Lh1/H0;

    iget v7, v7, Lh1/H0;->I:I

    if-ne v7, v2, :cond_4

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lh1/H0;

    goto :goto_7

    :cond_4
    add-int/lit8 v10, v10, 0x1

    move/from16 v7, v44

    goto :goto_6

    :cond_5
    move-object/from16 v7, v25

    :goto_7
    if-eqz v7, :cond_6

    const/4 v10, 0x0

    goto :goto_8

    :cond_6
    new-instance v7, Lh1/H0;

    invoke-direct {v7, v2, v9}, Lh1/H0;-><init>(ILjava/util/ArrayList;)V

    const/4 v10, 0x1

    :goto_8
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_9
    iget-object v7, v0, Lo1/j;->I:LO/L;

    if-nez v10, :cond_8

    invoke-virtual {v7, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_7

    move-object/from16 v10, v25

    :cond_7
    invoke-static {v3, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    goto :goto_a

    :cond_8
    sget-object v10, Lo1/t;->d:Lo1/w;

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v43

    if-eqz v43, :cond_a

    const-string v4, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v7, v10}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    const/16 v4, 0x8

    invoke-virtual {v6, v2, v4, v3}, Lh1/B;->B(IILjava/lang/String;)V

    :cond_9
    :goto_a
    move-object/from16 v45, v0

    move-object/from16 v46, v8

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move-object/from16 v10, v35

    move-object/from16 v8, v37

    move/from16 v14, v38

    move/from16 v26, v39

    const/16 v12, 0x8

    const/16 v32, 0x1

    :goto_b
    move-object v15, v1

    move v11, v2

    goto/16 :goto_25

    :cond_a
    sget-object v10, Lo1/t;->b:Lo1/w;

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    const/16 v43, 0x40

    if-nez v10, :cond_b

    sget-object v10, Lo1/t;->H:Lo1/w;

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    :cond_b
    move-object/from16 v45, v0

    move-object/from16 v46, v8

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move-object/from16 v10, v35

    move-object/from16 v8, v37

    move/from16 v14, v38

    move/from16 v26, v39

    const/16 v12, 0x8

    const/16 v32, 0x1

    move-object v15, v1

    move v11, v2

    goto/16 :goto_24

    :cond_c
    sget-object v10, Lo1/t;->c:Lo1/w;

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v3

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x8

    const/16 v7, 0x800

    invoke-static {v6, v3, v7, v4, v5}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6, v3, v7, v10, v5}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    move-object/from16 v45, v0

    move-object/from16 v46, v8

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move-object/from16 v10, v35

    move-object/from16 v8, v37

    move/from16 v14, v38

    move/from16 v26, v39

    const/16 v32, 0x1

    move-object v15, v1

    move v11, v2

    move v12, v5

    goto/16 :goto_25

    :cond_d
    sget-object v10, Lo1/t;->G:Lo1/w;

    invoke-static {v4, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v44

    move-object/from16 v45, v0

    iget-object v0, v1, Lo1/o;->c:Lg1/I;

    move-object/from16 v46, v8

    const/4 v8, 0x4

    if-eqz v44, :cond_19

    sget-object v3, Lo1/t;->w:Lo1/w;

    move-object/from16 v4, v37

    invoke-virtual {v4, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_e

    move-object/from16 v3, v25

    :cond_e
    check-cast v3, Lo1/g;

    if-nez v3, :cond_f

    const/4 v3, 0x0

    goto :goto_c

    :cond_f
    iget v3, v3, Lo1/g;->a:I

    invoke-static {v3, v8}, Lo1/g;->a(II)Z

    move-result v3

    :goto_c
    if-eqz v3, :cond_18

    invoke-virtual {v4, v10}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_10

    move-object/from16 v3, v25

    :cond_10
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v3

    invoke-virtual {v6, v3, v8}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v3

    new-instance v5, Lo1/o;

    iget-object v7, v1, Lo1/o;->a:LH0/p;

    move-object/from16 v10, v35

    const/4 v8, 0x1

    invoke-direct {v5, v7, v8, v0, v10}, Lo1/o;-><init>(LH0/p;ZLg1/I;Lo1/j;)V

    invoke-virtual {v5}, Lo1/o;->k()Lo1/j;

    move-result-object v0

    sget-object v7, Lo1/t;->a:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_11

    move-object/from16 v0, v25

    :cond_11
    move-object/from16 v47, v0

    check-cast v47, Ljava/util/List;

    if-eqz v47, :cond_12

    const/16 v50, 0x0

    const/16 v51, 0x0

    const-string v48, ","

    const/16 v49, 0x0

    const/16 v52, 0x3e

    invoke-static/range {v47 .. v52}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_12
    move-object/from16 v0, v25

    :goto_d
    invoke-virtual {v5}, Lo1/o;->k()Lo1/j;

    move-result-object v5

    sget-object v7, Lo1/t;->z:Lo1/w;

    iget-object v5, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v5, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_13

    move-object/from16 v5, v25

    :cond_13
    move-object/from16 v47, v5

    check-cast v47, Ljava/util/List;

    if-eqz v47, :cond_14

    const/16 v50, 0x0

    const/16 v51, 0x0

    const-string v48, ","

    const/16 v49, 0x0

    const/16 v52, 0x3e

    invoke-static/range {v47 .. v52}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_e

    :cond_14
    move-object/from16 v5, v25

    :goto_e
    if-eqz v0, :cond_15

    invoke-virtual {v3, v0}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_15
    if-eqz v5, :cond_16

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_16
    invoke-virtual {v6, v3}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    const/16 v7, 0x8

    const/16 v8, 0x800

    goto :goto_f

    :cond_17
    move-object/from16 v10, v35

    const/4 v8, 0x1

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v0

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v7, 0x8

    const/16 v8, 0x800

    invoke-static {v6, v0, v8, v5, v7}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto :goto_f

    :cond_18
    move-object/from16 v10, v35

    const/4 v3, 0x0

    const/16 v7, 0x8

    const/16 v8, 0x800

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v0

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v6, v0, v8, v5, v7}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v6, v0, v8, v5, v7}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    :goto_f
    move-object v8, v4

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move/from16 v14, v38

    move/from16 v26, v39

    const/16 v32, 0x1

    move-object v15, v1

    move v11, v2

    move v12, v7

    goto/16 :goto_25

    :cond_19
    move/from16 v31, v8

    move-object/from16 v10, v35

    move-object/from16 v53, v37

    const/16 v26, 0x8

    const/16 v32, 0x1

    sget-object v8, Lo1/t;->a:Lo1/w;

    invoke-static {v4, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1a

    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v0

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type kotlin.collections.List<kotlin.String>"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/util/List;

    const/16 v5, 0x800

    invoke-virtual {v6, v0, v5, v4, v3}, Lh1/B;->z(IILjava/lang/Integer;Ljava/util/List;)Z

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move/from16 v12, v26

    move/from16 v14, v38

    move/from16 v26, v39

    move-object/from16 v8, v53

    goto/16 :goto_b

    :cond_1a
    sget-object v8, Lo1/t;->D:Lo1/w;

    invoke-static {v4, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v35

    const-wide v43, 0xffffffffL

    const/16 v37, 0x20

    const-string v47, ""

    if-eqz v35, :cond_2b

    sget-object v0, Lo1/i;->j:Lo1/w;

    move-object/from16 v5, v53

    invoke-virtual {v5, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {v7, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1b

    move-object/from16 v0, v25

    :cond_1b
    check-cast v0, Lr1/g;

    if-eqz v0, :cond_1c

    goto :goto_10

    :cond_1c
    move-object/from16 v0, v47

    :goto_10
    invoke-virtual {v5, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1d

    move-object/from16 v3, v25

    :cond_1d
    check-cast v3, Lr1/g;

    if-eqz v3, :cond_1e

    goto :goto_11

    :cond_1e
    move-object/from16 v3, v47

    :goto_11
    invoke-static {v3}, Lh1/B;->K(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    move-object/from16 v35, v1

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v1

    move-object/from16 v48, v12

    if-le v4, v1, :cond_1f

    move v12, v1

    goto :goto_12

    :cond_1f
    move v12, v4

    :goto_12
    move/from16 v49, v15

    const/4 v15, 0x0

    :goto_13
    move/from16 v50, v11

    if-ge v15, v12, :cond_21

    invoke-interface {v0, v15}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    move-wide/from16 v51, v13

    invoke-interface {v3, v15}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-eq v11, v13, :cond_20

    goto :goto_14

    :cond_20
    add-int/lit8 v15, v15, 0x1

    move/from16 v11, v50

    move-wide/from16 v13, v51

    goto :goto_13

    :cond_21
    move-wide/from16 v51, v13

    :goto_14
    const/4 v11, 0x0

    :goto_15
    sub-int v13, v12, v15

    if-ge v11, v13, :cond_23

    add-int/lit8 v13, v4, -0x1

    sub-int/2addr v13, v11

    invoke-interface {v0, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    add-int/lit8 v14, v1, -0x1

    sub-int/2addr v14, v11

    invoke-interface {v3, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    if-eq v13, v14, :cond_22

    goto :goto_16

    :cond_22
    add-int/lit8 v11, v11, 0x1

    goto :goto_15

    :cond_23
    :goto_16
    sub-int/2addr v4, v11

    sub-int/2addr v4, v15

    sub-int v3, v1, v11

    sub-int/2addr v3, v15

    sget-object v11, Lo1/t;->I:Lo1/w;

    invoke-virtual {v7, v11}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v5, v11}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v11

    sget-object v13, Lo1/t;->D:Lo1/w;

    invoke-virtual {v7, v13}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_24

    if-nez v12, :cond_24

    if-eqz v11, :cond_24

    move/from16 v13, v32

    goto :goto_17

    :cond_24
    const/4 v13, 0x0

    :goto_17
    if-eqz v7, :cond_25

    if-eqz v12, :cond_25

    if-nez v11, :cond_25

    move/from16 v7, v32

    goto :goto_18

    :cond_25
    const/4 v7, 0x0

    :goto_18
    if-nez v13, :cond_27

    if-eqz v7, :cond_26

    goto :goto_19

    :cond_26
    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v1

    const/16 v11, 0x10

    invoke-virtual {v6, v1, v11}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v1

    invoke-virtual {v1, v15}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    invoke-virtual {v1, v4}, Landroid/view/accessibility/AccessibilityRecord;->setRemovedCount(I)V

    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityRecord;->setAddedCount(I)V

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setBeforeText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v11, v2

    move-object/from16 v54, v5

    move/from16 v12, v26

    move-object/from16 v15, v35

    move/from16 v14, v38

    move/from16 v26, v39

    goto :goto_1a

    :cond_27
    :goto_19
    invoke-virtual {v6, v2}, Lh1/B;->w(I)I

    move-result v3

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move-object/from16 v14, v45

    move-object/from16 v0, p0

    move-object/from16 v15, v35

    move v1, v3

    move v3, v2

    move-object v2, v4

    move v4, v3

    move/from16 v14, v40

    move-object v3, v11

    move v11, v4

    move/from16 v14, v38

    move-object v4, v12

    move-object/from16 v54, v5

    move/from16 v12, v26

    move/from16 v26, v39

    move-object v5, v8

    invoke-virtual/range {v0 .. v5}, Lh1/B;->l(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/CharSequence;)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v1

    :goto_1a
    const-string v0, "android.widget.EditText"

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    invoke-virtual {v6, v1}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    if-nez v13, :cond_28

    if-eqz v7, :cond_29

    :cond_28
    sget-object v0, Lo1/t;->E:Lo1/w;

    invoke-virtual {v10, v0}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/M;

    iget-wide v2, v0, Lr1/M;->a:J

    shr-long v4, v2, v37

    long-to-int v0, v4

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    and-long v2, v2, v43

    long-to-int v0, v2

    invoke-virtual {v1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    invoke-virtual {v6, v1}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_29
    :goto_1b
    move-object/from16 v8, v54

    goto/16 :goto_25

    :cond_2a
    move-object/from16 v54, v5

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move/from16 v12, v26

    move/from16 v14, v38

    move/from16 v26, v39

    move-object v15, v1

    move v11, v2

    invoke-virtual {v6, v11}, Lh1/B;->w(I)I

    move-result v0

    const/4 v13, 0x2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x800

    invoke-static {v6, v0, v2, v1, v12}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto :goto_1b

    :cond_2b
    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move/from16 v12, v26

    move/from16 v14, v38

    move/from16 v26, v39

    move-object/from16 v54, v53

    const/4 v13, 0x2

    move-object v15, v1

    move v11, v2

    sget-object v1, Lo1/t;->E:Lo1/w;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget v13, v15, Lo1/o;->g:I

    if-eqz v2, :cond_2f

    move-object/from16 v2, v54

    invoke-virtual {v2, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2c

    move-object/from16 v0, v25

    :cond_2c
    check-cast v0, Lr1/g;

    if-eqz v0, :cond_2e

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    if-nez v0, :cond_2d

    goto :goto_1c

    :cond_2d
    move-object/from16 v47, v0

    :cond_2e
    :goto_1c
    invoke-virtual {v10, v1}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/M;

    invoke-virtual {v6, v11}, Lh1/B;->w(I)I

    move-result v1

    iget-wide v3, v0, Lr1/M;->a:J

    shr-long v7, v3, v37

    long-to-int v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    and-long v3, v3, v43

    long-to-int v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual/range {v47 .. v47}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v47 .. v47}, Lh1/B;->K(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    move-object/from16 v0, p0

    move-object v8, v2

    move-object v2, v5

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Lh1/B;->l(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/CharSequence;)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v0

    invoke-virtual {v6, v0}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    invoke-virtual {v6, v13}, Lh1/B;->C(I)V

    goto/16 :goto_25

    :cond_2f
    move-object/from16 v8, v54

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_40

    sget-object v1, Lo1/t;->t:Lo1/w;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto/16 :goto_21

    :cond_30
    sget-object v0, Lo1/t;->k:Lo1/w;

    invoke-static {v4, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-virtual {v6, v13}, Lh1/B;->w(I)I

    move-result v0

    invoke-virtual {v6, v0, v12}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v0

    invoke-virtual {v6, v0}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    :cond_31
    invoke-virtual {v6, v13}, Lh1/B;->w(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v1, 0x800

    invoke-static {v6, v0, v1, v2, v12}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto/16 :goto_25

    :cond_32
    sget-object v0, Lo1/i;->w:Lo1/w;

    invoke-static {v4, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-virtual {v10, v0}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {v7, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_33

    move-object/from16 v0, v25

    :cond_33
    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_38

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    if-gtz v3, :cond_37

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v3

    if-gtz v3, :cond_36

    invoke-interface {v2, v1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {v1, v2}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_34

    goto :goto_1d

    :cond_34
    const/4 v0, 0x0

    goto :goto_1e

    :cond_35
    :goto_1d
    move/from16 v0, v32

    :goto_1e
    move/from16 v33, v0

    goto/16 :goto_25

    :cond_36
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_37
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_38
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_47

    move/from16 v33, v32

    goto/16 :goto_25

    :cond_39
    instance-of v0, v3, Lo1/a;

    if-eqz v0, :cond_35

    check-cast v3, Lo1/a;

    invoke-virtual {v7, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3a

    move-object/from16 v0, v25

    :cond_3a
    if-ne v3, v0, :cond_3c

    :cond_3b
    move/from16 v0, v32

    goto :goto_20

    :cond_3c
    instance-of v1, v0, Lo1/a;

    if-nez v1, :cond_3d

    :goto_1f
    const/4 v0, 0x0

    goto :goto_20

    :cond_3d
    iget-object v1, v3, Lo1/a;->a:Ljava/lang/String;

    check-cast v0, Lo1/a;

    iget-object v2, v0, Lo1/a;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    goto :goto_1f

    :cond_3e
    iget-object v0, v0, Lo1/a;->b:Lx4/c;

    iget-object v1, v3, Lo1/a;->b:Lx4/c;

    if-nez v1, :cond_3f

    if-eqz v0, :cond_3f

    goto :goto_1f

    :cond_3f
    if-eqz v1, :cond_3b

    if-nez v0, :cond_3b

    goto :goto_1f

    :goto_20
    if-nez v0, :cond_34

    goto :goto_1d

    :cond_40
    :goto_21
    invoke-virtual {v6, v0}, Lh1/B;->s(Lg1/I;)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_22
    if-ge v1, v0, :cond_42

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh1/H0;

    iget v2, v2, Lh1/H0;->I:I

    if-ne v2, v11, :cond_41

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/H0;

    goto :goto_23

    :cond_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_42
    move-object/from16 v0, v25

    :goto_23
    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v8, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_43

    move-object/from16 v1, v25

    :cond_43
    check-cast v1, Lo1/h;

    iput-object v1, v0, Lh1/H0;->M:Lo1/h;

    sget-object v1, Lo1/t;->t:Lo1/w;

    invoke-virtual {v8, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_44

    move-object/from16 v1, v25

    :cond_44
    check-cast v1, Lo1/h;

    iput-object v1, v0, Lh1/H0;->N:Lo1/h;

    iget-object v1, v0, Lh1/H0;->J:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    goto :goto_25

    :cond_45
    iget-object v1, v6, Lh1/B;->d:Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v1

    new-instance v2, LL0/c;

    const/4 v3, 0x7

    invoke-direct {v2, v0, v3, v6}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v3, v6, Lh1/B;->P:Lh1/A;

    invoke-virtual {v1, v0, v3, v2}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    goto :goto_25

    :goto_24
    invoke-virtual {v6, v11}, Lh1/B;->w(I)I

    move-result v0

    invoke-static/range {v43 .. v43}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x800

    invoke-static {v6, v0, v2, v1, v12}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    invoke-virtual {v6, v11}, Lh1/B;->w(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v6, v0, v2, v3, v12}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto :goto_25

    :cond_46
    move-object/from16 v45, v0

    move/from16 v40, v3

    move/from16 v26, v5

    move-object/from16 v41, v7

    move-object/from16 v46, v8

    move-object/from16 v42, v10

    move/from16 v50, v11

    move-object/from16 v48, v12

    move-wide/from16 v51, v13

    move/from16 v49, v15

    move-object/from16 v10, v35

    move-object/from16 v8, v37

    const/16 v12, 0x8

    const/16 v32, 0x1

    move-object v15, v1

    move v11, v2

    move v14, v4

    :cond_47
    :goto_25
    shr-long v0, v51, v12

    add-int/lit8 v5, v26, 0x1

    move-object/from16 v37, v8

    move-object/from16 v35, v10

    move v2, v11

    move v4, v14

    move/from16 v3, v40

    move-object/from16 v7, v41

    move-object/from16 v10, v42

    move-object/from16 v8, v46

    move-object/from16 v12, v48

    move/from16 v11, v50

    move-wide v13, v0

    move-object v1, v15

    move-object/from16 v0, v45

    move/from16 v15, v49

    goto/16 :goto_4

    :cond_48
    move-object/from16 v45, v0

    move/from16 v40, v3

    move v14, v4

    move-object/from16 v41, v7

    move-object/from16 v46, v8

    move-object/from16 v42, v10

    move/from16 v50, v11

    move-object/from16 v48, v12

    move/from16 v49, v15

    move-object/from16 v10, v35

    move-object/from16 v8, v37

    const/16 v12, 0x8

    const/16 v32, 0x1

    move-object v15, v1

    move v11, v2

    if-ne v14, v12, :cond_4b

    move/from16 v3, v40

    :goto_26
    move/from16 v0, v50

    goto :goto_27

    :cond_49
    move-object/from16 v45, v0

    move-object/from16 v41, v7

    move-object/from16 v46, v8

    move-object/from16 v42, v10

    move/from16 v50, v11

    move-object/from16 v48, v12

    move/from16 v49, v15

    move-object/from16 v10, v35

    move-object/from16 v8, v37

    const/16 v12, 0x8

    const/16 v32, 0x1

    move-object v15, v1

    move v11, v2

    goto :goto_26

    :goto_27
    if-eq v0, v3, :cond_4b

    add-int/lit8 v0, v0, 0x1

    move-object v5, v8

    move-object/from16 v35, v10

    move v2, v11

    move-object v1, v15

    move/from16 v4, v36

    move-object/from16 v7, v41

    move-object/from16 v10, v42

    move-object/from16 v8, v46

    move-object/from16 v12, v48

    move/from16 v15, v49

    move v11, v0

    move-object/from16 v0, v45

    goto/16 :goto_3

    :cond_4a
    move-object/from16 v45, v0

    move v11, v2

    move/from16 v36, v4

    move-object/from16 v46, v8

    move/from16 v34, v13

    move/from16 v49, v15

    const/16 v12, 0x8

    const/16 v32, 0x1

    move-object v15, v1

    const/16 v33, 0x0

    :cond_4b
    if-nez v33, :cond_4e

    invoke-virtual/range {v45 .. v45}, Lo1/j;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-virtual {v15}, Lo1/o;->k()Lo1/j;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/w;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4c

    goto :goto_28

    :cond_4d
    const/16 v32, 0x0

    :goto_28
    move/from16 v33, v32

    :cond_4e
    if-eqz v33, :cond_51

    invoke-virtual {v6, v11}, Lh1/B;->w(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x800

    invoke-static {v6, v0, v3, v2, v12}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    goto :goto_2a

    :cond_4f
    const-string v0, "no value for specified key"

    invoke-static {v0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v0

    throw v0

    :cond_50
    :goto_29
    move/from16 v29, v3

    move/from16 v36, v4

    move v12, v5

    move-object/from16 v46, v8

    move-object/from16 v28, v10

    move-object/from16 v30, v11

    move/from16 v34, v13

    move/from16 v49, v15

    :cond_51
    const/4 v1, 0x0

    :goto_2a
    shr-long v19, v19, v12

    add-int/lit8 v3, v29, 0x1

    move-object/from16 v7, p1

    move v5, v12

    move-object/from16 v10, v28

    move-object/from16 v11, v30

    move/from16 v13, v34

    move/from16 v4, v36

    move-object/from16 v8, v46

    move/from16 v15, v49

    const/4 v12, 0x2

    goto/16 :goto_1

    :cond_52
    move v12, v5

    move-object/from16 v46, v8

    move-object/from16 v28, v10

    move-object/from16 v30, v11

    move/from16 v34, v13

    move/from16 v49, v15

    const/4 v1, 0x0

    move v5, v4

    if-ne v5, v12, :cond_54

    move/from16 v0, v34

    move/from16 v14, v49

    goto :goto_2b

    :cond_53
    move-object/from16 v46, v8

    move-object/from16 v28, v10

    move-object/from16 v30, v11

    const/4 v1, 0x0

    move v0, v13

    move v14, v15

    :goto_2b
    if-eq v14, v0, :cond_54

    add-int/lit8 v15, v14, 0x1

    move-object/from16 v7, p1

    move v13, v0

    move-object/from16 v10, v28

    move-object/from16 v11, v30

    move-object/from16 v8, v46

    const/4 v12, 0x2

    goto/16 :goto_0

    :cond_54
    return-void
.end method

.method public final E(Lg1/I;LO/z;)V
    .locals 5

    invoke-virtual {p1}, Lg1/I;->H()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v0

    invoke-virtual {v0}, Lh1/b0;->getLayoutNodeToHolder()Ljava/util/HashMap;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p1, Lg1/I;->m0:Lg1/f0;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lg1/f0;->d(I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_4

    iget-object v0, p1, Lg1/I;->m0:Lg1/f0;

    invoke-virtual {v0, v1}, Lg1/f0;->d(I)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object p1

    goto :goto_0

    :cond_4
    move-object p1, v2

    :goto_1
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lg1/I;->w()Lo1/j;

    move-result-object v0

    if-nez v0, :cond_5

    goto :goto_4

    :cond_5
    iget-boolean v0, v0, Lo1/j;->L:Z

    const/4 v3, 0x1

    if-nez v0, :cond_8

    invoke-virtual {p1}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    :goto_2
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lg1/I;->w()Lo1/j;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-boolean v4, v4, Lo1/j;->L:Z

    if-ne v4, v3, :cond_6

    move-object v2, v0

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    goto :goto_2

    :cond_7
    :goto_3
    if-eqz v2, :cond_8

    move-object p1, v2

    :cond_8
    iget p1, p1, Lg1/I;->J:I

    invoke-virtual {p2, p1}, LO/z;->a(I)Z

    move-result p2

    if-nez p2, :cond_9

    return-void

    :cond_9
    invoke-virtual {p0, p1}, Lh1/B;->w(I)I

    move-result p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/16 v0, 0x800

    invoke-static {p0, p1, v0, p2, v1}, Lh1/B;->A(Lh1/B;IILjava/lang/Integer;I)V

    :cond_a
    :goto_4
    return-void
.end method

.method public final F(Lg1/I;)V
    .locals 3

    invoke-virtual {p1}, Lg1/I;->H()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getAndroidViewsHandler$ui_release()Lh1/b0;

    move-result-object v0

    invoke-virtual {v0}, Lh1/b0;->getLayoutNodeToHolder()Ljava/util/HashMap;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget p1, p1, Lg1/I;->J:I

    iget-object v0, p0, Lh1/B;->s:LO/y;

    invoke-virtual {v0, p1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo1/h;

    iget-object v1, p0, Lh1/B;->t:LO/y;

    invoke-virtual {v1, p1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/h;

    if-nez v0, :cond_2

    if-nez v1, :cond_2

    return-void

    :cond_2
    const/16 v2, 0x1000

    invoke-virtual {p0, p1, v2}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    if-eqz v0, :cond_3

    iget-object v2, v0, Lo1/h;->a:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityRecord;->setScrollX(I)V

    iget-object v0, v0, Lo1/h;->b:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollX(I)V

    :cond_3
    if-eqz v1, :cond_4

    iget-object v0, v1, Lo1/h;->a:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setScrollY(I)V

    iget-object v0, v1, Lo1/h;->b:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setMaxScrollY(I)V

    :cond_4
    invoke-virtual {p0, p1}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    return-void
.end method

.method public final G(Lo1/o;IIZ)Z
    .locals 9

    iget-object v0, p1, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/i;->i:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lh1/J;->a(Lo1/o;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p1, Lo1/o;->d:Lo1/j;

    invoke-virtual {p1, v1}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo1/a;

    iget-object p1, p1, Lo1/a;->b:Lx4/c;

    check-cast p1, LK4/f;

    if-eqz p1, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-interface {p1, p2, p3, p4}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    :cond_0
    return v2

    :cond_1
    if-ne p2, p3, :cond_2

    iget p4, p0, Lh1/B;->w:I

    if-ne p3, p4, :cond_2

    return v2

    :cond_2
    invoke-static {p1}, Lh1/B;->p(Lo1/o;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_3

    return v2

    :cond_3
    if-ltz p2, :cond_4

    if-ne p2, p3, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result p4

    if-gt p3, p4, :cond_4

    goto :goto_0

    :cond_4
    const/4 p2, -0x1

    :goto_0
    iput p2, p0, Lh1/B;->w:I

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, 0x1

    if-lez p2, :cond_5

    move v2, p3

    :cond_5
    iget p1, p1, Lo1/o;->g:I

    invoke-virtual {p0, p1}, Lh1/B;->w(I)I

    move-result v4

    const/4 p2, 0x0

    if-eqz v2, :cond_6

    iget p4, p0, Lh1/B;->w:I

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    move-object v5, p4

    goto :goto_1

    :cond_6
    move-object v5, p2

    :goto_1
    if-eqz v2, :cond_7

    iget p4, p0, Lh1/B;->w:I

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    move-object v6, p4

    goto :goto_2

    :cond_7
    move-object v6, p2

    :goto_2
    if-eqz v2, :cond_8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_8
    move-object v7, p2

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lh1/B;->l(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/CharSequence;)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p2

    invoke-virtual {p0, p2}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    invoke-virtual {p0, p1}, Lh1/B;->C(I)V

    return p3
.end method

.method public final L()V
    .locals 29

    move-object/from16 v0, p0

    new-instance v1, LO/z;

    invoke-direct {v1}, LO/z;-><init>()V

    iget-object v2, v0, Lh1/B;->D:LO/z;

    iget-object v3, v2, LO/z;->b:[I

    iget-object v4, v2, LO/z;->a:[J

    array-length v5, v4

    add-int/lit8 v5, v5, -0x2

    iget-object v6, v0, Lh1/B;->J:LO/y;

    const/4 v12, 0x7

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v15, 0x8

    if-ltz v5, :cond_7

    const/4 v7, 0x0

    :goto_0
    aget-wide v8, v4, v7

    not-long v10, v8

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    and-long/2addr v10, v13

    cmp-long v10, v10, v13

    if-eqz v10, :cond_6

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    rsub-int/lit8 v10, v10, 0x8

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_5

    const-wide/16 v18, 0xff

    and-long v20, v8, v18

    const-wide/16 v16, 0x80

    cmp-long v20, v20, v16

    if-gez v20, :cond_4

    shl-int/lit8 v20, v7, 0x3

    add-int v20, v20, v11

    aget v13, v3, v20

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v14

    invoke-virtual {v14, v13}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lo1/p;

    const/16 v20, 0x0

    if-eqz v14, :cond_0

    iget-object v14, v14, Lo1/p;->a:Lo1/o;

    goto :goto_2

    :cond_0
    move-object/from16 v14, v20

    :goto_2
    if-eqz v14, :cond_1

    sget-object v12, Lo1/t;->d:Lo1/w;

    iget-object v14, v14, Lo1/o;->d:Lo1/j;

    iget-object v14, v14, Lo1/j;->I:LO/L;

    invoke-virtual {v14, v12}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    :cond_1
    invoke-virtual {v1, v13}, LO/z;->a(I)Z

    invoke-virtual {v6, v13}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lh1/I0;

    if-eqz v12, :cond_3

    iget-object v12, v12, Lh1/I0;->a:Lo1/j;

    sget-object v14, Lo1/t;->d:Lo1/w;

    iget-object v12, v12, Lo1/j;->I:LO/L;

    invoke-virtual {v12, v14}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_2

    goto :goto_3

    :cond_2
    move-object/from16 v20, v12

    :goto_3
    check-cast v20, Ljava/lang/String;

    :cond_3
    move-object/from16 v12, v20

    const/16 v14, 0x20

    invoke-virtual {v0, v13, v14, v12}, Lh1/B;->B(IILjava/lang/String;)V

    :cond_4
    shr-long/2addr v8, v15

    add-int/lit8 v11, v11, 0x1

    const/4 v12, 0x7

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_1

    :cond_5
    if-ne v10, v15, :cond_7

    :cond_6
    if-eq v7, v5, :cond_7

    add-int/lit8 v7, v7, 0x1

    const/4 v12, 0x7

    const-wide v13, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_0

    :cond_7
    iget-object v3, v1, LO/z;->b:[I

    iget-object v1, v1, LO/z;->a:[J

    array-length v4, v1

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_f

    const/4 v5, 0x0

    :goto_4
    aget-wide v7, v1, v5

    not-long v9, v7

    const/4 v11, 0x7

    shl-long/2addr v9, v11

    and-long/2addr v9, v7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v9, v11

    cmp-long v9, v9, v11

    if-eqz v9, :cond_e

    sub-int v9, v5, v4

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    rsub-int/lit8 v9, v9, 0x8

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v9, :cond_d

    const-wide/16 v11, 0xff

    and-long v13, v7, v11

    const-wide/16 v11, 0x80

    cmp-long v13, v13, v11

    if-gez v13, :cond_c

    shl-int/lit8 v11, v5, 0x3

    add-int/2addr v11, v10

    aget v11, v3, v11

    invoke-static {v11}, Ljava/lang/Integer;->hashCode(I)I

    move-result v12

    const v13, -0x3361d2af    # -8.293031E7f

    mul-int/2addr v12, v13

    shl-int/lit8 v13, v12, 0x10

    xor-int/2addr v12, v13

    and-int/lit8 v13, v12, 0x7f

    iget v14, v2, LO/z;->c:I

    const/16 v20, 0x7

    ushr-int/lit8 v12, v12, 0x7

    and-int/2addr v12, v14

    const/16 v20, 0x0

    :goto_6
    iget-object v15, v2, LO/z;->a:[J

    shr-int/lit8 v23, v12, 0x3

    and-int/lit8 v24, v12, 0x7

    move-object/from16 v25, v1

    shl-int/lit8 v1, v24, 0x3

    aget-wide v26, v15, v23

    ushr-long v26, v26, v1

    add-int/lit8 v23, v23, 0x1

    aget-wide v23, v15, v23

    rsub-int/lit8 v15, v1, 0x40

    shl-long v23, v23, v15

    int-to-long v0, v1

    neg-long v0, v0

    const/16 v15, 0x3f

    shr-long/2addr v0, v15

    and-long v0, v23, v0

    or-long v0, v26, v0

    move-object v15, v3

    move/from16 v23, v4

    int-to-long v3, v13

    const-wide v26, 0x101010101010101L

    mul-long v3, v3, v26

    xor-long/2addr v3, v0

    sub-long v26, v3, v26

    not-long v3, v3

    and-long v3, v26, v3

    const-wide v21, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v3, v3, v21

    :goto_7
    const-wide/16 v26, 0x0

    cmp-long v24, v3, v26

    if-eqz v24, :cond_9

    invoke-static {v3, v4}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v24

    shr-int/lit8 v24, v24, 0x3

    add-int v24, v12, v24

    and-int v24, v24, v14

    move/from16 v28, v13

    iget-object v13, v2, LO/z;->b:[I

    aget v13, v13, v24

    if-ne v13, v11, :cond_8

    :goto_8
    move/from16 v0, v24

    goto :goto_9

    :cond_8
    const-wide/16 v26, 0x1

    sub-long v26, v3, v26

    and-long v3, v3, v26

    move/from16 v13, v28

    goto :goto_7

    :cond_9
    move/from16 v28, v13

    not-long v3, v0

    const/4 v13, 0x6

    shl-long/2addr v3, v13

    and-long/2addr v0, v3

    const-wide v3, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v0, v3

    cmp-long v0, v0, v26

    if-eqz v0, :cond_b

    const/16 v24, -0x1

    goto :goto_8

    :goto_9
    if-ltz v0, :cond_a

    invoke-virtual {v2, v0}, LO/z;->f(I)V

    :cond_a
    const/16 v0, 0x8

    goto :goto_a

    :cond_b
    const/16 v0, 0x8

    add-int/lit8 v20, v20, 0x8

    add-int v12, v12, v20

    and-int/2addr v12, v14

    move-object/from16 v0, p0

    move-object v3, v15

    move/from16 v4, v23

    move-object/from16 v1, v25

    move/from16 v13, v28

    goto/16 :goto_6

    :cond_c
    move-object/from16 v25, v1

    move/from16 v23, v4

    move v0, v15

    move-object v15, v3

    :goto_a
    shr-long/2addr v7, v0

    add-int/lit8 v10, v10, 0x1

    move-object v3, v15

    move/from16 v4, v23

    move-object/from16 v1, v25

    move v15, v0

    move-object/from16 v0, p0

    goto/16 :goto_5

    :cond_d
    move-object/from16 v25, v1

    move/from16 v23, v4

    move v0, v15

    move-object v15, v3

    if-ne v9, v0, :cond_f

    move/from16 v4, v23

    goto :goto_b

    :cond_e
    move-object/from16 v25, v1

    move-object v15, v3

    :goto_b
    if-eq v5, v4, :cond_f

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    move-object v3, v15

    move-object/from16 v1, v25

    const/16 v15, 0x8

    goto/16 :goto_4

    :cond_f
    invoke-virtual {v6}, LO/y;->c()V

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v0

    iget-object v1, v0, LO/m;->b:[I

    iget-object v3, v0, LO/m;->c:[Ljava/lang/Object;

    iget-object v0, v0, LO/m;->a:[J

    array-length v4, v0

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_14

    const/4 v5, 0x0

    :goto_c
    aget-wide v7, v0, v5

    not-long v9, v7

    const/4 v11, 0x7

    shl-long/2addr v9, v11

    and-long/2addr v9, v7

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v9, v12

    cmp-long v9, v9, v12

    if-eqz v9, :cond_13

    sub-int v9, v5, v4

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v15, v9, 0x8

    const/4 v9, 0x0

    :goto_d
    if-ge v9, v15, :cond_12

    const-wide/16 v18, 0xff

    and-long v20, v7, v18

    const-wide/16 v16, 0x80

    cmp-long v10, v20, v16

    if-gez v10, :cond_11

    shl-int/lit8 v10, v5, 0x3

    add-int/2addr v10, v9

    aget v14, v1, v10

    aget-object v10, v3, v10

    check-cast v10, Lo1/p;

    iget-object v11, v10, Lo1/p;->a:Lo1/o;

    iget-object v11, v11, Lo1/o;->d:Lo1/j;

    sget-object v12, Lo1/t;->d:Lo1/w;

    iget-object v11, v11, Lo1/j;->I:LO/L;

    invoke-virtual {v11, v12}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v11

    iget-object v10, v10, Lo1/p;->a:Lo1/o;

    if-eqz v11, :cond_10

    invoke-virtual {v2, v14}, LO/z;->a(I)Z

    move-result v11

    if-eqz v11, :cond_10

    iget-object v11, v10, Lo1/o;->d:Lo1/j;

    invoke-virtual {v11, v12}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const/16 v12, 0x10

    move-object/from16 v13, p0

    invoke-virtual {v13, v14, v12, v11}, Lh1/B;->B(IILjava/lang/String;)V

    goto :goto_e

    :cond_10
    move-object/from16 v13, p0

    :goto_e
    new-instance v11, Lh1/I0;

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v12

    invoke-direct {v11, v10, v12}, Lh1/I0;-><init>(Lo1/o;LO/m;)V

    invoke-virtual {v6, v14, v11}, LO/y;->h(ILjava/lang/Object;)V

    :goto_f
    const/16 v10, 0x8

    goto :goto_10

    :cond_11
    move-object/from16 v13, p0

    goto :goto_f

    :goto_10
    shr-long/2addr v7, v10

    add-int/lit8 v9, v9, 0x1

    const/4 v11, 0x7

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    goto :goto_d

    :cond_12
    const/16 v10, 0x8

    const-wide/16 v16, 0x80

    const-wide/16 v18, 0xff

    move-object/from16 v13, p0

    if-ne v15, v10, :cond_15

    goto :goto_11

    :cond_13
    const/16 v10, 0x8

    const-wide/16 v16, 0x80

    const-wide/16 v18, 0xff

    move-object/from16 v13, p0

    :goto_11
    if-eq v5, v4, :cond_15

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_c

    :cond_14
    move-object/from16 v13, p0

    :cond_15
    new-instance v0, Lh1/I0;

    iget-object v1, v13, Lh1/B;->d:Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v1

    invoke-virtual {v1}, Lo1/q;->a()Lo1/o;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lh1/I0;-><init>(Lo1/o;LO/m;)V

    iput-object v0, v13, Lh1/B;->K:Lh1/I0;

    return-void
.end method

.method public final a(Landroid/view/View;)Lh4/c;
    .locals 0

    iget-object p1, p0, Lh1/B;->m:Lh1/y;

    return-object p1
.end method

.method public final e(ILW1/e;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v4

    invoke-virtual {v4, v1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo1/p;

    if-eqz v4, :cond_0

    iget-object v4, v4, Lo1/p;->a:Lo1/o;

    if-nez v4, :cond_1

    :cond_0
    move-object v11, v0

    goto/16 :goto_f

    :cond_1
    invoke-static {v4}, Lh1/B;->p(Lo1/o;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lh1/B;->G:Ljava/lang/String;

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    move-object/from16 v7, p2

    iget-object v7, v7, LW1/e;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    const/4 v8, -0x1

    if-eqz v6, :cond_3

    iget-object v3, v0, Lh1/B;->E:LO/w;

    invoke-virtual {v3, v1}, LO/w;->d(I)I

    move-result v1

    if-eq v1, v8, :cond_2

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_2
    :goto_0
    move-object v11, v0

    goto/16 :goto_f

    :cond_3
    iget-object v6, v0, Lh1/B;->H:Ljava/lang/String;

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v3, v0, Lh1/B;->F:LO/w;

    invoke-virtual {v3, v1}, LO/w;->d(I)I

    move-result v1

    if-eq v1, v8, :cond_2

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    :cond_4
    sget-object v1, Lo1/i;->a:Lo1/w;

    iget-object v6, v4, Lo1/o;->d:Lo1/j;

    iget-object v9, v6, Lo1/j;->I:LO/L;

    invoke-virtual {v9, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    const/4 v10, 0x0

    if-eqz v1, :cond_10

    if-eqz v3, :cond_10

    const-string v1, "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_KEY"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_ARG_START_INDEX"

    invoke-virtual {v3, v1, v8}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v9, "android.view.accessibility.extra.DATA_TEXT_CHARACTER_LOCATION_ARG_LENGTH"

    invoke-virtual {v3, v9, v8}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_f

    if-ltz v1, :cond_f

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    goto :goto_1

    :cond_5
    const v5, 0x7fffffff

    :goto_1
    if-lt v1, v5, :cond_6

    goto/16 :goto_8

    :cond_6
    invoke-static {v6}, Lh1/J;->n(Lo1/j;)Lr1/J;

    move-result-object v5

    if-nez v5, :cond_7

    return-void

    :cond_7
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v3, :cond_d

    add-int v9, v1, v8

    iget-object v12, v5, Lr1/J;->a:Lr1/I;

    iget-object v12, v12, Lr1/I;->a:Lr1/g;

    iget-object v12, v12, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lt v9, v12, :cond_8

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 p4, v1

    goto/16 :goto_6

    :cond_8
    invoke-virtual {v5, v9}, Lr1/J;->b(I)LN0/c;

    move-result-object v9

    invoke-virtual {v4}, Lo1/o;->d()Lg1/j0;

    move-result-object v12

    const-wide/16 v13, 0x0

    if-eqz v12, :cond_a

    invoke-virtual {v12}, Lg1/j0;->t1()LH0/p;

    move-result-object v15

    iget-boolean v15, v15, LH0/p;->V:Z

    if-eqz v15, :cond_9

    goto :goto_3

    :cond_9
    move-object v12, v10

    :goto_3
    if-eqz v12, :cond_a

    invoke-virtual {v12, v13, v14}, Lg1/j0;->j0(J)J

    move-result-wide v13

    :cond_a
    invoke-virtual {v9, v13, v14}, LN0/c;->i(J)LN0/c;

    move-result-object v9

    invoke-virtual {v4}, Lo1/o;->g()LN0/c;

    move-result-object v12

    invoke-virtual {v9, v12}, LN0/c;->g(LN0/c;)Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-virtual {v9, v12}, LN0/c;->e(LN0/c;)LN0/c;

    move-result-object v9

    goto :goto_4

    :cond_b
    move-object v9, v10

    :goto_4
    if-eqz v9, :cond_c

    iget v12, v9, LN0/c;->a:F

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v12, v12

    iget v14, v9, LN0/c;->b:F

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v14

    int-to-long v14, v14

    const/16 v16, 0x20

    shl-long v12, v12, v16

    const-wide v17, 0xffffffffL

    and-long v14, v14, v17

    or-long/2addr v12, v14

    iget-object v14, v0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v14, v12, v13}, Lh1/v;->r(J)J

    move-result-wide v12

    iget v15, v9, LN0/c;->c:F

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v15

    int-to-long v10, v15

    iget v9, v9, LN0/c;->d:F

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    move v15, v1

    int-to-long v0, v9

    shl-long v9, v10, v16

    and-long v0, v0, v17

    or-long/2addr v0, v9

    invoke-virtual {v14, v0, v1}, Lh1/v;->r(J)J

    move-result-wide v0

    new-instance v9, Landroid/graphics/RectF;

    shr-long v10, v12, v16

    long-to-int v10, v10

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    move/from16 p4, v15

    shr-long v14, v0, v16

    long-to-int v14, v14

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v15

    invoke-static {v11, v15}, Ljava/lang/Math;->min(FF)F

    move-result v11

    and-long v12, v12, v17

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    and-long v0, v0, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v13, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    invoke-static {v10, v13}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-direct {v9, v11, v1, v10, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_5

    :cond_c
    move/from16 p4, v1

    const/4 v9, 0x0

    :goto_5
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p4

    const/4 v10, 0x0

    goto/16 :goto_2

    :cond_d
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Landroid/graphics/RectF;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/os/Parcelable;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArray(Ljava/lang/String;[Landroid/os/Parcelable;)V

    :cond_e
    :goto_7
    move-object/from16 v11, p0

    goto/16 :goto_f

    :cond_f
    :goto_8
    const-string v0, "AccessibilityDelegate"

    const-string v1, "Invalid arguments for accessibility character locations"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_10
    sget-object v0, Lo1/t;->x:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    if-eqz v3, :cond_12

    const-string v1, "androidx.compose.ui.semantics.testTag"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_11

    const/4 v10, 0x0

    goto :goto_9

    :cond_11
    move-object v10, v0

    :goto_9
    check-cast v10, Ljava/lang/String;

    if-eqz v10, :cond_e

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {v0, v2, v10}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    goto :goto_7

    :cond_12
    const-string v0, "androidx.compose.ui.semantics.id"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    iget v1, v4, Lo1/o;->g:I

    invoke-virtual {v0, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_7

    :cond_13
    const-string v0, "androidx.compose.ui.semantics.shapeType"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x2

    const-string v5, "androidx.compose.ui.semantics.shapeRegion"

    const-string v8, "androidx.compose.ui.semantics.shapeCorners"

    const-string v10, "androidx.compose.ui.semantics.shapeRect"

    if-eqz v1, :cond_18

    sget-object v1, Lo1/t;->N:Lo1/w;

    invoke-virtual {v9, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_14

    const/4 v1, 0x0

    :cond_14
    check-cast v1, LO0/P;

    if-eqz v1, :cond_e

    move-object/from16 v11, p0

    invoke-virtual {v11, v1, v4}, Lh1/B;->k(LO0/P;Lo1/o;)LO0/q;

    move-result-object v1

    instance-of v2, v1, LO0/I;

    if-eqz v2, :cond_15

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const/4 v12, 0x0

    invoke-virtual {v2, v0, v12}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v1}, Lh1/B;->H(LO0/q;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v10, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto/16 :goto_f

    :cond_15
    instance-of v2, v1, LO0/J;

    if-eqz v2, :cond_16

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v1}, Lh1/B;->H(LO0/q;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0, v10, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v1}, Lh1/B;->I(LO0/q;)[F

    move-result-object v1

    invoke-virtual {v0, v8, v1}, Landroid/os/Bundle;->putFloatArray(Ljava/lang/String;[F)V

    goto/16 :goto_f

    :cond_16
    instance-of v2, v1, LO0/H;

    if-eqz v2, :cond_17

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v2, v0, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v1}, Lh1/B;->J(LO0/q;)Landroid/graphics/Region;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto/16 :goto_f

    :cond_17
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_18
    move-object/from16 v11, p0

    const/4 v12, 0x0

    invoke-static {v2, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    sget-object v0, Lo1/t;->N:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_19

    const/4 v0, 0x0

    :cond_19
    check-cast v0, LO0/P;

    if-eqz v0, :cond_25

    invoke-virtual {v11, v0, v4}, Lh1/B;->k(LO0/P;Lo1/o;)LO0/q;

    move-result-object v0

    invoke-static {v0}, Lh1/B;->H(LO0/q;)Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v10, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto/16 :goto_f

    :cond_1a
    invoke-static {v2, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Lo1/t;->N:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1b

    const/4 v10, 0x0

    goto :goto_a

    :cond_1b
    move-object v10, v0

    :goto_a
    check-cast v10, LO0/P;

    if-eqz v10, :cond_25

    invoke-virtual {v11, v10, v4}, Lh1/B;->k(LO0/P;Lo1/o;)LO0/q;

    move-result-object v0

    invoke-static {v0}, Lh1/B;->I(LO0/q;)[F

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v8, v0}, Landroid/os/Bundle;->putFloatArray(Ljava/lang/String;[F)V

    goto/16 :goto_f

    :cond_1c
    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    sget-object v0, Lo1/t;->N:Lo1/w;

    invoke-virtual {v9, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1d

    const/4 v10, 0x0

    goto :goto_b

    :cond_1d
    move-object v10, v0

    :goto_b
    check-cast v10, LO0/P;

    if-eqz v10, :cond_25

    invoke-virtual {v11, v10, v4}, Lh1/B;->k(LO0/P;Lo1/o;)LO0/q;

    move-result-object v0

    invoke-static {v0}, Lh1/B;->J(LO0/q;)Landroid/graphics/Region;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v1, v5, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto/16 :goto_f

    :cond_1e
    iget-object v0, v6, Lo1/j;->K:LO/M;

    if-eqz v0, :cond_25

    iget-object v1, v0, LO/M;->b:[Ljava/lang/Object;

    iget-object v0, v0, LO/M;->a:[J

    array-length v4, v0

    sub-int/2addr v4, v3

    if-ltz v4, :cond_25

    move v3, v12

    :goto_c
    aget-wide v5, v0, v3

    not-long v13, v5

    const/4 v8, 0x7

    shl-long/2addr v13, v8

    and-long/2addr v13, v5

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v8, v13, v15

    if-eqz v8, :cond_24

    sub-int v8, v3, v4

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v8, v8, 0x8

    move-wide v13, v5

    move v5, v12

    :goto_d
    if-ge v5, v8, :cond_23

    const-wide/16 v15, 0xff

    and-long/2addr v15, v13

    const-wide/16 v17, 0x80

    cmp-long v6, v15, v17

    if-gez v6, :cond_22

    shl-int/lit8 v6, v3, 0x3

    add-int/2addr v6, v5

    aget-object v6, v1, v6

    check-cast v6, Lo1/w;

    iget-object v15, v6, Lo1/w;->d:Ljava/lang/String;

    invoke-static {v15, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_22

    invoke-virtual {v9, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_1f

    const/4 v6, 0x0

    :cond_1f
    instance-of v12, v6, Ljava/io/Serializable;

    if-eqz v12, :cond_20

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v12

    check-cast v6, Ljava/io/Serializable;

    invoke-virtual {v12, v15, v6}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    goto :goto_e

    :cond_20
    instance-of v12, v6, Landroid/os/Parcelable;

    if-eqz v12, :cond_21

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v12

    check-cast v6, Landroid/os/Parcelable;

    invoke-virtual {v12, v15, v6}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto :goto_e

    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Accessibility extra values must be either Serializable or Parcelable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_22
    :goto_e
    shr-long/2addr v13, v10

    add-int/lit8 v5, v5, 0x1

    const/4 v12, 0x0

    goto :goto_d

    :cond_23
    if-ne v8, v10, :cond_25

    :cond_24
    if-eq v3, v4, :cond_25

    add-int/lit8 v3, v3, 0x1

    const/4 v12, 0x0

    goto :goto_c

    :cond_25
    :goto_f
    return-void
.end method

.method public final f(Lo1/p;)Landroid/graphics/Rect;
    .locals 11

    iget-object p1, p1, Lo1/p;->b:LD1/k;

    iget v0, p1, LD1/k;->a:I

    int-to-float v0, v0

    iget v1, p1, LD1/k;->b:I

    int-to-float v1, v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v2, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    const-wide v5, 0xffffffffL

    and-long/2addr v0, v5

    or-long/2addr v0, v2

    iget-object v2, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v2, v0, v1}, Lh1/v;->r(J)J

    move-result-wide v0

    iget v3, p1, LD1/k;->c:I

    int-to-float v3, v3

    iget p1, p1, LD1/k;->d:I

    int-to-float p1, p1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v7, v3

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v9, p1

    shl-long/2addr v7, v4

    and-long/2addr v9, v5

    or-long/2addr v7, v9

    invoke-virtual {v2, v7, v8}, Lh1/v;->r(J)J

    move-result-wide v2

    new-instance p1, Landroid/graphics/Rect;

    shr-long v7, v0, v4

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    shr-long v9, v2, v4

    long-to-int v4, v9

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-float v8, v8

    float-to-int v8, v8

    and-long/2addr v0, v5

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    and-long/2addr v2, v5

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-float v1, v5

    float-to-int v1, v1

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-float v3, v3

    float-to-int v3, v3

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v0, v4

    float-to-int v0, v0

    invoke-direct {p1, v8, v1, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method

.method public final g(LD4/c;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    instance-of v2, v0, Lh1/z;

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Lh1/z;

    iget v3, v2, Lh1/z;->P:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lh1/z;->P:I

    goto :goto_0

    :cond_0
    new-instance v2, Lh1/z;

    invoke-direct {v2, v1, v0}, Lh1/z;-><init>(Lh1/B;LD4/c;)V

    :goto_0
    iget-object v0, v2, Lh1/z;->N:Ljava/lang/Object;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v2, Lh1/z;->P:I

    const/4 v5, 0x1

    const/4 v6, 0x2

    iget-object v7, v1, Lh1/B;->y:LO/g;

    if-eqz v4, :cond_3

    if-eq v4, v5, :cond_2

    if-ne v4, v6, :cond_1

    iget-object v4, v2, Lh1/z;->M:LW4/b;

    iget-object v8, v2, Lh1/z;->L:LO/z;

    :try_start_0
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v6

    move-object v9, v7

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    move-object v9, v7

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v4, v2, Lh1/z;->M:LW4/b;

    iget-object v8, v2, Lh1/z;->L:LO/z;

    :try_start_1
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :cond_3
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_2
    new-instance v0, LO/z;

    invoke-direct {v0}, LO/z;-><init>()V

    iget-object v4, v1, Lh1/B;->z:LW4/c;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, LW4/b;

    invoke-direct {v8, v4}, LW4/b;-><init>(LW4/c;)V

    :goto_1
    iput-object v0, v2, Lh1/z;->L:LO/z;

    iput-object v8, v2, Lh1/z;->M:LW4/b;

    iput v5, v2, Lh1/z;->P:I

    invoke-virtual {v8, v2}, LW4/b;->a(LD4/c;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_4

    return-object v3

    :cond_4
    move-object v15, v8

    move-object v8, v0

    move-object v0, v4

    move-object v4, v15

    :goto_2
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v4}, LW4/b;->c()Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Lh1/B;->q()Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, v7, LO/g;->K:I

    const/4 v9, 0x0

    move v10, v9

    :goto_3
    if-ge v10, v0, :cond_5

    iget-object v11, v7, LO/g;->J:[Ljava/lang/Object;

    aget-object v11, v11, v10

    check-cast v11, Lg1/I;

    invoke-virtual {v1, v11, v8}, Lh1/B;->E(Lg1/I;LO/z;)V

    invoke-virtual {v1, v11}, Lh1/B;->F(Lg1/I;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_5
    iput v9, v8, LO/z;->d:I

    iget-object v0, v8, LO/z;->a:[J

    sget-object v9, LO/T;->a:[J

    if-eq v0, v9, :cond_6

    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    invoke-static {v0, v9, v10}, Ly4/k;->m([JJ)V

    iget-object v0, v8, LO/z;->a:[J

    iget v9, v8, LO/z;->c:I

    shr-int/lit8 v10, v9, 0x3

    and-int/lit8 v9, v9, 0x7

    shl-int/lit8 v9, v9, 0x3

    aget-wide v11, v0, v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-wide/16 v13, 0xff

    shl-long/2addr v13, v9

    move-object v9, v7

    not-long v6, v13

    and-long/2addr v6, v11

    or-long/2addr v6, v13

    :try_start_3
    aput-wide v6, v0, v10

    goto :goto_4

    :cond_6
    move-object v9, v7

    :goto_4
    iget v0, v8, LO/z;->c:I

    invoke-static {v0}, LO/T;->a(I)I

    move-result v0

    iget v6, v8, LO/z;->d:I

    sub-int/2addr v0, v6

    iput v0, v8, LO/z;->e:I

    iget-boolean v0, v1, Lh1/B;->L:Z

    if-nez v0, :cond_8

    iput-boolean v5, v1, Lh1/B;->L:Z

    iget-object v0, v1, Lh1/B;->l:Landroid/os/Handler;

    iget-object v6, v1, Lh1/B;->N:LG1/a;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_7

    :cond_7
    move-object v9, v7

    :cond_8
    :goto_5
    invoke-virtual {v9}, LO/g;->clear()V

    iget-object v0, v1, Lh1/B;->s:LO/y;

    invoke-virtual {v0}, LO/y;->c()V

    iget-object v0, v1, Lh1/B;->t:LO/y;

    invoke-virtual {v0}, LO/y;->c()V

    iget-wide v6, v1, Lh1/B;->h:J

    iput-object v8, v2, Lh1/z;->L:LO/z;

    iput-object v4, v2, Lh1/z;->M:LW4/b;

    const/4 v0, 0x2

    iput v0, v2, Lh1/z;->P:I

    invoke-static {v6, v7, v2}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne v6, v3, :cond_9

    return-object v3

    :cond_9
    :goto_6
    move v6, v0

    move-object v0, v8

    move-object v7, v9

    move-object v8, v4

    goto/16 :goto_1

    :cond_a
    move-object v9, v7

    invoke-virtual {v9}, LO/g;->clear()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_7
    invoke-virtual {v9}, LO/g;->clear()V

    throw v0
.end method

.method public final h(ZIJ)Z
    .locals 25

    move/from16 v0, p1

    move/from16 v1, p2

    move-wide/from16 v2, p3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    return v5

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v4

    const-wide v6, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-static {v2, v3, v6, v7}, LN0/b;->c(JJ)Z

    move-result v6

    if-nez v6, :cond_13

    const-wide v6, 0x7fffffff7fffffffL

    and-long/2addr v6, v2

    const-wide v8, 0x7fffff007fffffL

    add-long/2addr v6, v8

    const-wide v8, -0x7fffffff80000000L    # -1.0609978955E-314

    and-long/2addr v6, v8

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_13

    const/4 v6, 0x1

    if-ne v0, v6, :cond_1

    sget-object v0, Lo1/t;->t:Lo1/w;

    goto :goto_0

    :cond_1
    if-nez v0, :cond_12

    sget-object v0, Lo1/t;->s:Lo1/w;

    :goto_0
    iget-object v7, v4, LO/m;->c:[Ljava/lang/Object;

    iget-object v4, v4, LO/m;->a:[J

    array-length v8, v4

    add-int/lit8 v8, v8, -0x2

    if-ltz v8, :cond_13

    move v9, v5

    move v10, v9

    :goto_1
    aget-wide v11, v4, v9

    not-long v13, v11

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v13, v13, v15

    if-eqz v13, :cond_10

    sub-int v13, v9, v8

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    move v15, v5

    :goto_2
    if-ge v15, v13, :cond_e

    const-wide/16 v16, 0xff

    and-long v16, v11, v16

    const-wide/16 v18, 0x80

    cmp-long v16, v16, v18

    if-gez v16, :cond_d

    shl-int/lit8 v16, v9, 0x3

    add-int v16, v16, v15

    aget-object v16, v7, v16

    move-object/from16 v5, v16

    check-cast v5, Lo1/p;

    iget-object v6, v5, Lo1/p;->b:LD1/k;

    iget v14, v6, LD1/k;->a:I

    int-to-float v14, v14

    move-object/from16 v18, v4

    iget v4, v6, LD1/k;->b:I

    int-to-float v4, v4

    move-object/from16 v19, v7

    iget v7, v6, LD1/k;->c:I

    int-to-float v7, v7

    iget v6, v6, LD1/k;->d:I

    int-to-float v6, v6

    const/16 v20, 0x20

    move/from16 v21, v8

    move/from16 v22, v9

    shr-long v8, v2, v20

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    const-wide v23, 0xffffffffL

    move/from16 v20, v10

    and-long v9, v2, v23

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    cmpl-float v10, v8, v14

    if-ltz v10, :cond_2

    const/4 v10, 0x1

    goto :goto_3

    :cond_2
    const/4 v10, 0x0

    :goto_3
    cmpg-float v7, v8, v7

    if-gez v7, :cond_3

    const/4 v7, 0x1

    goto :goto_4

    :cond_3
    const/4 v7, 0x0

    :goto_4
    and-int/2addr v7, v10

    cmpl-float v4, v9, v4

    if-ltz v4, :cond_4

    const/4 v4, 0x1

    goto :goto_5

    :cond_4
    const/4 v4, 0x0

    :goto_5
    and-int/2addr v4, v7

    cmpg-float v6, v9, v6

    if-gez v6, :cond_5

    const/4 v6, 0x1

    goto :goto_6

    :cond_5
    const/4 v6, 0x0

    :goto_6
    and-int/2addr v4, v6

    if-nez v4, :cond_6

    goto :goto_9

    :cond_6
    iget-object v4, v5, Lo1/p;->a:Lo1/o;

    iget-object v4, v4, Lo1/o;->d:Lo1/j;

    iget-object v4, v4, Lo1/j;->I:LO/L;

    invoke-virtual {v4, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_7

    const/4 v4, 0x0

    :cond_7
    check-cast v4, Lo1/h;

    if-nez v4, :cond_8

    goto :goto_9

    :cond_8
    iget-boolean v5, v4, Lo1/h;->c:Z

    if-eqz v5, :cond_9

    neg-int v6, v1

    goto :goto_7

    :cond_9
    move v6, v1

    :goto_7
    if-nez v1, :cond_a

    if-eqz v5, :cond_a

    const/4 v6, -0x1

    :cond_a
    iget-object v5, v4, Lo1/h;->a:LK4/a;

    if-gez v6, :cond_b

    invoke-interface {v5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_c

    :goto_8
    const/4 v10, 0x1

    goto :goto_a

    :cond_b
    invoke-interface {v5}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    iget-object v4, v4, Lo1/h;->b:LK4/a;

    invoke-interface {v4}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    cmpg-float v4, v5, v4

    if-gez v4, :cond_c

    goto :goto_8

    :cond_c
    :goto_9
    move/from16 v10, v20

    :goto_a
    const/16 v4, 0x8

    goto :goto_b

    :cond_d
    move-object/from16 v18, v4

    move-object/from16 v19, v7

    move/from16 v21, v8

    move/from16 v22, v9

    move/from16 v20, v10

    move v4, v14

    :goto_b
    shr-long/2addr v11, v4

    add-int/lit8 v15, v15, 0x1

    move v14, v4

    move-object/from16 v4, v18

    move-object/from16 v7, v19

    move/from16 v8, v21

    move/from16 v9, v22

    const/4 v5, 0x0

    const/4 v6, 0x1

    goto/16 :goto_2

    :cond_e
    move-object/from16 v18, v4

    move-object/from16 v19, v7

    move/from16 v21, v8

    move/from16 v22, v9

    move/from16 v20, v10

    move v4, v14

    if-ne v13, v4, :cond_f

    move/from16 v10, v20

    move/from16 v8, v21

    move/from16 v5, v22

    goto :goto_c

    :cond_f
    move/from16 v5, v20

    goto :goto_d

    :cond_10
    move-object/from16 v18, v4

    move-object/from16 v19, v7

    move v5, v9

    :goto_c
    if-eq v5, v8, :cond_11

    add-int/lit8 v9, v5, 0x1

    move-object/from16 v4, v18

    move-object/from16 v7, v19

    const/4 v5, 0x0

    const/4 v6, 0x1

    goto/16 :goto_1

    :cond_11
    move v5, v10

    goto :goto_d

    :cond_12
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_13
    const/4 v5, 0x0

    :goto_d
    return v5
.end method

.method public final i()V
    .locals 2

    const-string v0, "sendAccessibilitySemanticsStructureChangeEvents"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Lh1/B;->q()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v0

    invoke-virtual {v0}, Lo1/q;->a()Lo1/o;

    move-result-object v0

    iget-object v1, p0, Lh1/B;->K:Lh1/I0;

    invoke-virtual {p0, v0, v1}, Lh1/B;->x(Lo1/o;Lh1/I0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const-string v0, "sendSemanticsPropertyChangeEvents"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_1
    invoke-virtual {p0}, Lh1/B;->o()LO/m;

    move-result-object v0

    invoke-virtual {p0, v0}, Lh1/B;->D(LO/m;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    invoke-static {}, Landroid/os/Trace;->endSection()V

    const-string v0, "updateSemanticsNodesCopyAndPanes"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_2
    invoke-virtual {p0}, Lh1/B;->L()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :catchall_2
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
.end method

.method public final j(II)Landroid/view/accessibility/AccessibilityEvent;
    .locals 2

    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityRecord;->setEnabled(Z)V

    const-string v0, "android.view.View"

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    invoke-virtual {p2, v0, p1}, Landroid/view/accessibility/AccessibilityRecord;->setSource(Landroid/view/View;I)V

    invoke-virtual {p0}, Lh1/B;->q()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lh1/B;->o()LO/m;

    move-result-object v0

    invoke-virtual {v0, p1}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo1/p;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lo1/p;->a:Lo1/o;

    iget-object v0, p1, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->I:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityRecord;->setPassword(Z)V

    iget-object p1, p1, Lo1/o;->d:Lo1/j;

    sget-object v0, Lo1/t;->m:Lo1/w;

    iget-object p1, p1, Lo1/j;->I:LO/L;

    invoke-virtual {p1, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_1

    invoke-static {p2, p1}, LV1/l;->i(Landroid/view/accessibility/AccessibilityEvent;Z)V

    :cond_1
    return-object p2
.end method

.method public final k(LO0/P;Lo1/o;)LO0/q;
    .locals 3

    invoke-virtual {p2}, Lo1/o;->d()Lg1/j0;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-wide v0, v0, Le1/X;->K:J

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    invoke-static {v0, v1}, LO3/C;->a(J)J

    move-result-wide v0

    iget-object p2, p2, Lo1/o;->c:Lg1/I;

    iget-object p2, p2, Lg1/I;->g0:LD1/m;

    iget-object v2, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v2}, Lh1/v;->getDensity()LD1/c;

    move-result-object v2

    invoke-interface {p1, v0, v1, p2, v2}, LO0/P;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object p1

    return-object p1
.end method

.method public final l(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/CharSequence;)Landroid/view/accessibility/AccessibilityEvent;
    .locals 1

    const/16 v0, 0x2000

    invoke-virtual {p0, p1, v0}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    :cond_1
    if-eqz p4, :cond_2

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    :cond_2
    if-eqz p5, :cond_3

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object p1
.end method

.method public final m(Lo1/o;)I
    .locals 4

    iget-object v0, p1, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->a:Lo1/w;

    sget-object v1, Lo1/t;->a:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lo1/t;->E:Lo1/w;

    iget-object p1, p1, Lo1/o;->d:Lo1/j;

    iget-object v1, p1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr1/M;

    const-wide v0, 0xffffffffL

    iget-wide v2, p1, Lr1/M;->a:J

    and-long/2addr v0, v2

    long-to-int p1, v0

    return p1

    :cond_0
    iget p1, p0, Lh1/B;->w:I

    return p1
.end method

.method public final n(Lo1/o;)I
    .locals 3

    iget-object v0, p1, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->a:Lo1/w;

    sget-object v1, Lo1/t;->a:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lo1/t;->E:Lo1/w;

    iget-object p1, p1, Lo1/o;->d:Lo1/j;

    iget-object v1, p1, Lo1/j;->I:LO/L;

    invoke-virtual {v1, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Lo1/j;->c(Lo1/w;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr1/M;

    const/16 v0, 0x20

    iget-wide v1, p1, Lr1/M;->a:J

    shr-long v0, v1, v0

    long-to-int p1, v0

    return p1

    :cond_0
    iget p1, p0, Lh1/B;->w:I

    return p1
.end method

.method public final o()LO/m;
    .locals 7

    iget-boolean v0, p0, Lh1/B;->A:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lh1/B;->A:Z

    iget-object v0, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v1

    invoke-static {v1}, Lo1/r;->b(Lo1/q;)LO/y;

    move-result-object v1

    iput-object v1, p0, Lh1/B;->C:LO/y;

    invoke-virtual {p0}, Lh1/B;->q()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lh1/B;->C:LO/y;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lh1/B;->E:LO/w;

    invoke-virtual {v2}, LO/w;->a()V

    iget-object v3, p0, Lh1/B;->F:LO/w;

    invoke-virtual {v3}, LO/w;->a()V

    const/4 v4, -0x1

    invoke-virtual {v1, v4}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo1/p;

    if-eqz v4, :cond_0

    iget-object v4, v4, Lo1/p;->a:Lo1/o;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    new-instance v5, LG1/e;

    const/16 v6, 0x12

    invoke-direct {v5, v6, v1}, LG1/e;-><init>(ILjava/lang/Object;)V

    new-instance v1, LG1/e;

    const/16 v6, 0x13

    invoke-direct {v1, v6, v0}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v4}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v4, v5, v1, v0}, Lo1/x;->b(Lo1/o;LG1/e;LG1/e;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->c(Ljava/util/List;)I

    move-result v1

    const/4 v4, 0x1

    if-gt v4, v1, :cond_1

    :goto_1
    add-int/lit8 v5, v4, -0x1

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/o;

    iget v5, v5, Lo1/o;->g:I

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo1/o;

    iget v6, v6, Lo1/o;->g:I

    invoke-virtual {v2, v5, v6}, LO/w;->f(II)V

    invoke-virtual {v3, v6, v5}, LO/w;->f(II)V

    if-eq v4, v1, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lh1/B;->C:LO/y;

    return-object v0
.end method

.method public final q()Z
    .locals 1

    iget-object v0, p0, Lh1/B;->g:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lh1/B;->k:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final r()Z
    .locals 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    return v2

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lh1/B;->g:Landroid/view/accessibility/AccessibilityManager;

    invoke-static {v0}, LV1/l;->h(Landroid/view/accessibility/AccessibilityManager;)Z

    move-result v2

    :cond_2
    return v2
.end method

.method public final s(Lg1/I;)V
    .locals 1

    iget-object v0, p0, Lh1/B;->y:LO/g;

    invoke-virtual {v0, p1}, LO/g;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lx4/n;->a:Lx4/n;

    iget-object v0, p0, Lh1/B;->z:LW4/c;

    invoke-interface {v0, p1}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final w(I)I
    .locals 1

    iget-object v0, p0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v0

    invoke-virtual {v0}, Lo1/q;->a()Lo1/o;

    move-result-object v0

    iget v0, v0, Lo1/o;->g:I

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    :cond_0
    return p1
.end method

.method public final x(Lo1/o;Lh1/I0;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x1

    sget-object v4, LO/o;->a:[I

    new-instance v4, LO/z;

    invoke-direct {v4}, LO/z;-><init>()V

    const/4 v5, 0x4

    invoke-static {v1, v3, v5}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v7

    const/4 v9, 0x0

    :goto_0
    iget-object v10, v1, Lo1/o;->c:Lg1/I;

    if-ge v9, v7, :cond_2

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lo1/o;

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v12

    iget v13, v11, Lo1/o;->g:I

    invoke-virtual {v12, v13}, LO/m;->a(I)Z

    move-result v12

    if-eqz v12, :cond_1

    iget-object v12, v2, Lh1/I0;->b:LO/z;

    iget v11, v11, Lo1/o;->g:I

    invoke-virtual {v12, v11}, LO/z;->b(I)Z

    move-result v12

    if-nez v12, :cond_0

    invoke-virtual {v0, v10}, Lh1/B;->s(Lg1/I;)V

    return-void

    :cond_0
    invoke-virtual {v4, v11}, LO/z;->a(I)Z

    :cond_1
    add-int/2addr v9, v3

    goto :goto_0

    :cond_2
    iget-object v2, v2, Lh1/I0;->b:LO/z;

    iget-object v6, v2, LO/z;->b:[I

    iget-object v2, v2, LO/z;->a:[J

    array-length v7, v2

    add-int/lit8 v7, v7, -0x2

    if-ltz v7, :cond_6

    const/4 v9, 0x0

    :goto_1
    aget-wide v11, v2, v9

    not-long v13, v11

    const/4 v15, 0x7

    shl-long/2addr v13, v15

    and-long/2addr v13, v11

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v13, v15

    cmp-long v13, v13, v15

    if-eqz v13, :cond_5

    sub-int v13, v9, v7

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v13, :cond_4

    const-wide/16 v16, 0xff

    and-long v16, v11, v16

    const-wide/16 v18, 0x80

    cmp-long v16, v16, v18

    if-gez v16, :cond_3

    shl-int/lit8 v16, v9, 0x3

    add-int v16, v16, v15

    aget v8, v6, v16

    invoke-virtual {v4, v8}, LO/z;->b(I)Z

    move-result v8

    if-nez v8, :cond_3

    invoke-virtual {v0, v10}, Lh1/B;->s(Lg1/I;)V

    return-void

    :cond_3
    shr-long/2addr v11, v14

    add-int/2addr v15, v3

    goto :goto_2

    :cond_4
    if-ne v13, v14, :cond_6

    :cond_5
    if-eq v9, v7, :cond_6

    add-int/2addr v9, v3

    goto :goto_1

    :cond_6
    invoke-static {v1, v3, v5}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v2, :cond_8

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo1/o;

    iget v5, v4, Lo1/o;->g:I

    iget-object v6, v0, Lh1/B;->J:LO/y;

    invoke-virtual {v6, v5}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh1/I0;

    if-eqz v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Lh1/B;->o()LO/m;

    move-result-object v6

    iget v7, v4, Lo1/o;->g:I

    invoke-virtual {v6, v7}, LO/m;->a(I)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v0, v4, v5}, Lh1/B;->x(Lo1/o;Lh1/I0;)V

    :cond_7
    add-int/2addr v8, v3

    goto :goto_3

    :cond_8
    return-void
.end method

.method public final y(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 3

    invoke-virtual {p0}, Lh1/B;->q()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/16 v2, 0x800

    if-eq v0, v2, :cond_1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const v2, 0x8000

    if-ne v0, v2, :cond_2

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lh1/B;->r:Z

    :cond_2
    :try_start_0
    iget-object v0, p0, Lh1/B;->f:Lh1/A;

    invoke-virtual {v0, p1}, Lh1/A;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-boolean v1, p0, Lh1/B;->r:Z

    return p1

    :catchall_0
    move-exception p1

    iput-boolean v1, p0, Lh1/B;->r:Z

    throw p1
.end method

.method public final z(IILjava/lang/Integer;Ljava/util/List;)Z
    .locals 6

    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_3

    invoke-virtual {p0}, Lh1/B;->q()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lh1/B;->j(II)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object p1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityEvent;->setContentChangeTypes(I)V

    :cond_1
    if-eqz p4, :cond_2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v1, ","

    const/4 v2, 0x0

    const/16 v5, 0x3e

    move-object v0, p4

    invoke-static/range {v0 .. v5}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityRecord;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_2
    invoke-virtual {p0, p1}, Lh1/B;->y(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
