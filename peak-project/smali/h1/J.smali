.class public abstract Lh1/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lh1/N0;


# static fields
.field public static final a:[Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const-class v5, Landroid/util/Size;

    const-class v6, Landroid/util/SizeF;

    const-class v0, Ljava/io/Serializable;

    const-class v1, Landroid/os/Parcelable;

    const-class v2, Ljava/lang/String;

    const-class v3, Landroid/util/SparseArray;

    const-class v4, Landroid/os/Binder;

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lh1/J;->a:[Ljava/lang/Class;

    return-void
.end method

.method public static final a(Lo1/o;)Z
    .locals 1

    invoke-virtual {p0}, Lo1/o;->k()Lo1/j;

    move-result-object p0

    sget-object v0, Lo1/t;->i:Lo1/w;

    iget-object p0, p0, Lo1/j;->I:LO/L;

    invoke-virtual {p0, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static final b(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq p0, v1, :cond_5

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getNextFocusForwardId()I

    move-result p0

    if-ne p0, v2, :cond_1

    goto :goto_4

    :cond_1
    new-instance v1, LM0/l;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, LM0/l;-><init>(II)V

    move-object p0, v0

    :goto_0
    invoke-static {p1, v1, p0}, Lh1/J;->i(Landroid/view/View;LK4/c;Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_4

    if-ne p1, p2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    if-eqz p0, :cond_a

    instance-of v2, p0, Landroid/view/View;

    if-nez v2, :cond_3

    goto :goto_4

    :cond_3
    check-cast p0, Landroid/view/View;

    move-object v3, p1

    move-object p1, p0

    move-object p0, v3

    goto :goto_0

    :cond_4
    :goto_1
    move-object v0, p0

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    if-ne p0, v2, :cond_6

    goto :goto_4

    :cond_6
    new-instance p0, LG1/d;

    const/16 v1, 0xe

    invoke-direct {p0, p2, v1, p1}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object v1, v0

    :goto_2
    invoke-static {p1, p0, v1}, Lh1/J;->i(Landroid/view/View;LK4/c;Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_9

    if-ne p1, p2, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_a

    instance-of v2, v1, Landroid/view/View;

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    check-cast v1, Landroid/view/View;

    move-object v3, v1

    move-object v1, p1

    move-object p1, v3

    goto :goto_2

    :cond_9
    :goto_3
    move-object v0, v1

    :cond_a
    :goto_4
    return-object v0
.end method

.method public static final c(Lo1/o;)Z
    .locals 1

    iget-object p0, p0, Lo1/o;->c:Lg1/I;

    iget-object p0, p0, Lg1/I;->g0:LD1/m;

    sget-object v0, LD1/m;->J:LD1/m;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final d(Lo1/o;Landroid/content/res/Resources;)Z
    .locals 3

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->a:Lo1/w;

    invoke-static {v0, v1}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-static {v0}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    invoke-static {p0}, Lh1/J;->l(Lo1/o;)Lr1/g;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {p0, p1}, Lh1/J;->k(Lo1/o;Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {p0}, Lh1/J;->j(Lo1/o;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move p1, v2

    goto :goto_2

    :cond_2
    :goto_1
    move p1, v1

    :goto_2
    invoke-static {p0}, Lo1/r;->e(Lo1/o;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    iget-boolean v0, v0, Lo1/j;->L:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lo1/o;->o()Z

    move-result p0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    move v1, v2

    :cond_4
    :goto_3
    return v1
.end method

.method public static final e(LW1/e;Lo1/o;)V
    .locals 4

    iget-object v0, p1, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->w:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Lo1/g;

    invoke-static {p1}, Lh1/J;->a(Lo1/o;)Z

    move-result v2

    if-eqz v2, :cond_9

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget v0, v0, Lo1/g;->a:I

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lo1/g;->a(II)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_9

    sget-object v0, Lo1/i;->x:Lo1/w;

    iget-object p1, p1, Lo1/o;->d:Lo1/j;

    iget-object p1, p1, Lo1/j;->I:LO/L;

    invoke-virtual {p1, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    move-object v0, v1

    :cond_2
    check-cast v0, Lo1/a;

    if-eqz v0, :cond_3

    new-instance v2, LW1/d;

    const v3, 0x1020046

    iget-object v0, v0, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v2, v1, v3, v0, v1}, LW1/d;-><init>(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {p0, v2}, LW1/e;->a(LW1/d;)V

    :cond_3
    sget-object v0, Lo1/i;->z:Lo1/w;

    invoke-virtual {p1, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    move-object v0, v1

    :cond_4
    check-cast v0, Lo1/a;

    if-eqz v0, :cond_5

    new-instance v2, LW1/d;

    const v3, 0x1020047

    iget-object v0, v0, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v2, v1, v3, v0, v1}, LW1/d;-><init>(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {p0, v2}, LW1/e;->a(LW1/d;)V

    :cond_5
    sget-object v0, Lo1/i;->y:Lo1/w;

    invoke-virtual {p1, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    check-cast v0, Lo1/a;

    if-eqz v0, :cond_7

    new-instance v2, LW1/d;

    const v3, 0x1020048

    iget-object v0, v0, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v2, v1, v3, v0, v1}, LW1/d;-><init>(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {p0, v2}, LW1/e;->a(LW1/d;)V

    :cond_7
    sget-object v0, Lo1/i;->A:Lo1/w;

    invoke-virtual {p1, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_8

    move-object p1, v1

    :cond_8
    check-cast p1, Lo1/a;

    if-eqz p1, :cond_9

    new-instance v0, LW1/d;

    const v2, 0x1020049

    iget-object p1, p1, Lo1/a;->a:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p1, v1}, LW1/d;-><init>(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, LW1/e;->a(LW1/d;)V

    :cond_9
    return-void
.end method

.method public static final f(Ljava/lang/Object;)Z
    .locals 5

    instance-of v0, p0, LF0/r;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    check-cast p0, LF0/r;

    invoke-interface {p0}, LF0/r;->d()Lv0/K0;

    move-result-object v0

    sget-object v3, Lv0/U;->K:Lv0/U;

    if-eq v0, v3, :cond_1

    invoke-interface {p0}, LF0/r;->d()Lv0/K0;

    move-result-object v0

    sget-object v3, Lv0/U;->N:Lv0/U;

    if-eq v0, v3, :cond_1

    invoke-interface {p0}, LF0/r;->d()Lv0/K0;

    move-result-object v0

    sget-object v3, Lv0/U;->L:Lv0/U;

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    :goto_0
    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lh1/J;->f(Ljava/lang/Object;)Z

    move-result v1

    :goto_1
    return v1

    :cond_3
    instance-of v0, p0, Lx4/c;

    if-eqz v0, :cond_4

    instance-of v0, p0, Ljava/io/Serializable;

    if-eqz v0, :cond_4

    return v2

    :cond_4
    sget-object v0, Lh1/J;->a:[Ljava/lang/Class;

    move v3, v2

    :goto_2
    const/4 v4, 0x7

    if-ge v3, v4, :cond_6

    aget-object v4, v0, v3

    invoke-virtual {v4, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    return v1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_6
    return v2
.end method

.method public static final g(F)I
    .locals 2

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_0

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    :goto_0
    double-to-float p0, v0

    goto :goto_1

    :cond_0
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    goto :goto_0

    :goto_1
    float-to-int p0, p0

    mul-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public static final h([FI[FI)F
    .locals 3

    const/4 v0, 0x4

    mul-int/2addr p1, v0

    aget v1, p0, p1

    aget v2, p2, p3

    mul-float/2addr v1, v2

    add-int/lit8 v2, p1, 0x1

    aget v2, p0, v2

    add-int/2addr v0, p3

    aget v0, p2, v0

    mul-float/2addr v2, v0

    add-float/2addr v2, v1

    add-int/lit8 v0, p1, 0x2

    aget v0, p0, v0

    const/16 v1, 0x8

    add-int/2addr v1, p3

    aget v1, p2, v1

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget p0, p0, p1

    const/16 p1, 0xc

    add-int/2addr p1, p3

    aget p1, p2, p1

    mul-float/2addr p0, p1

    add-float/2addr p0, v0

    return p0
.end method

.method public static final i(Landroid/view/View;LK4/c;Landroid/view/View;)Landroid/view/View;
    .locals 3

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eq v2, p2, :cond_1

    invoke-static {v2, p1, p2}, Lh1/J;->i(Landroid/view/View;LK4/c;Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final j(Lo1/o;)Z
    .locals 6

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->H:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Lq1/a;

    sget-object v2, Lo1/t;->w:Lo1/w;

    iget-object p0, p0, Lo1/o;->d:Lo1/j;

    iget-object p0, p0, Lo1/j;->I:LO/L;

    invoke-virtual {p0, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v2, v1

    :cond_1
    check-cast v2, Lo1/g;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v4

    :goto_0
    sget-object v5, Lo1/t;->G:Lo1/w;

    invoke-virtual {p0, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, p0

    :goto_1
    check-cast v1, Ljava/lang/Boolean;

    if-eqz v1, :cond_6

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    iget p0, v2, Lo1/g;->a:I

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lo1/g;->a(II)Z

    move-result v4

    :goto_2
    if-nez v4, :cond_5

    goto :goto_3

    :cond_5
    move v3, v0

    :goto_3
    move v0, v3

    :cond_6
    return v0
.end method

.method public static final k(Lo1/o;Landroid/content/res/Resources;)Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->b:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    sget-object v2, Lo1/t;->H:Lo1/w;

    iget-object v3, p0, Lo1/o;->d:Lo1/j;

    iget-object v4, v3, Lo1/j;->I:LO/L;

    invoke-virtual {v4, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v2, v1

    :cond_1
    check-cast v2, Lq1/a;

    sget-object v5, Lo1/t;->w:Lo1/w;

    invoke-virtual {v4, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    move-object v5, v1

    :cond_2
    check-cast v5, Lo1/g;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v8, 0x2

    if-eqz v2, :cond_6

    if-eq v2, v6, :cond_4

    if-ne v2, v8, :cond_3

    if-nez v0, :cond_8

    const v0, 0x7f0e003f

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_4
    if-nez v5, :cond_5

    move v2, v7

    goto :goto_0

    :cond_5
    iget v2, v5, Lo1/g;->a:I

    invoke-static {v2, v8}, Lo1/g;->a(II)Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_8

    if-nez v0, :cond_8

    const v0, 0x7f0e0081

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    if-nez v5, :cond_7

    move v2, v7

    goto :goto_1

    :cond_7
    iget v2, v5, Lo1/g;->a:I

    invoke-static {v2, v8}, Lo1/g;->a(II)Z

    move-result v2

    :goto_1
    if-eqz v2, :cond_8

    if-nez v0, :cond_8

    const v0, 0x7f0e0082

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_8
    :goto_2
    sget-object v2, Lo1/t;->G:Lo1/w;

    invoke-virtual {v4, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_9

    move-object v2, v1

    :cond_9
    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v5, :cond_a

    move v5, v7

    goto :goto_3

    :cond_a
    iget v5, v5, Lo1/g;->a:I

    const/4 v8, 0x4

    invoke-static {v5, v8}, Lo1/g;->a(II)Z

    move-result v5

    :goto_3
    if-nez v5, :cond_c

    if-nez v0, :cond_c

    if-eqz v2, :cond_b

    const v0, 0x7f0e007e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_b
    const v0, 0x7f0e007a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_c
    :goto_4
    sget-object v2, Lo1/t;->c:Lo1/w;

    invoke-virtual {v4, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_d

    move-object v2, v1

    :cond_d
    check-cast v2, Lo1/f;

    if-eqz v2, :cond_17

    sget-object v5, Lo1/f;->d:Lo1/f;

    if-eq v2, v5, :cond_16

    if-nez v0, :cond_17

    iget-object v0, v2, Lo1/f;->b:LP4/a;

    iget v5, v0, LP4/a;->J:F

    iget v0, v0, LP4/a;->I:F

    sub-float v8, v5, v0

    const/4 v9, 0x0

    cmpg-float v8, v8, v9

    if-nez v8, :cond_e

    move v8, v6

    goto :goto_5

    :cond_e
    move v8, v7

    :goto_5
    if-eqz v8, :cond_f

    move v2, v9

    goto :goto_6

    :cond_f
    iget v2, v2, Lo1/f;->a:F

    sub-float/2addr v2, v0

    sub-float/2addr v5, v0

    div-float/2addr v2, v5

    :goto_6
    cmpg-float v0, v2, v9

    if-gez v0, :cond_10

    move v2, v9

    :cond_10
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v5, v2, v0

    if-lez v5, :cond_11

    move v2, v0

    :cond_11
    cmpg-float v5, v2, v9

    if-nez v5, :cond_12

    move v5, v6

    goto :goto_7

    :cond_12
    move v5, v7

    :goto_7
    if-eqz v5, :cond_13

    goto :goto_8

    :cond_13
    cmpg-float v0, v2, v0

    if-nez v0, :cond_14

    move v7, v6

    :cond_14
    const/16 v0, 0x64

    if-eqz v7, :cond_15

    move v7, v0

    goto :goto_8

    :cond_15
    int-to-float v0, v0

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/16 v2, 0x63

    invoke-static {v0, v6, v2}, LO3/y3;->e(III)I

    move-result v7

    :goto_8
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v2, 0x7f0e0086

    invoke-virtual {p1, v2, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_16
    if-nez v0, :cond_17

    const v0, 0x7f0e003e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :cond_17
    :goto_9
    sget-object v2, Lo1/t;->D:Lo1/w;

    invoke-virtual {v4, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    new-instance v0, Lo1/o;

    iget-object v4, p0, Lo1/o;->a:LH0/p;

    iget-object p0, p0, Lo1/o;->c:Lg1/I;

    invoke-direct {v0, v4, v6, p0, v3}, Lo1/o;-><init>(LH0/p;ZLg1/I;Lo1/j;)V

    invoke-virtual {v0}, Lo1/o;->k()Lo1/j;

    move-result-object p0

    sget-object v0, Lo1/t;->a:Lo1/w;

    iget-object p0, p0, Lo1/j;->I:LO/L;

    invoke-virtual {p0, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_18

    move-object v0, v1

    :cond_18
    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_19

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_19
    sget-object v0, Lo1/t;->z:Lo1/w;

    invoke-virtual {p0, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1a

    move-object v0, v1

    :cond_1a
    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_1b
    invoke-virtual {p0, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1c

    move-object p0, v1

    :cond_1c
    check-cast p0, Ljava/lang/CharSequence;

    if-eqz p0, :cond_1d

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    if-nez p0, :cond_1e

    :cond_1d
    const p0, 0x7f0e0080

    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    :cond_1e
    move-object v0, v1

    :cond_1f
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public static final l(Lo1/o;)Lr1/g;
    .locals 2

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    sget-object v1, Lo1/t;->a:Lo1/w;

    sget-object v1, Lo1/t;->D:Lo1/w;

    invoke-static {v0, v1}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/g;

    sget-object v1, Lo1/t;->z:Lo1/w;

    iget-object p0, p0, Lo1/o;->d:Lo1/j;

    invoke-static {p0, v1}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_0

    invoke-static {p0}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lr1/g;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez v0, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0
.end method

.method public static m()Z
    .locals 5

    :try_start_0
    sget-object v0, Lh1/v;->p1:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lh1/v;->p1:Ljava/lang/Class;

    :cond_0
    sget-object v0, Lh1/v;->q1:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-nez v0, :cond_2

    sget-object v0, Lh1/v;->p1:Ljava/lang/Class;

    if-eqz v0, :cond_1

    const-string v2, "getBoolean"

    const-class v3, Ljava/lang/String;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    sput-object v0, Lh1/v;->q1:Ljava/lang/reflect/Method;

    :cond_2
    sget-object v0, Lh1/v;->q1:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_3

    const-string v2, "debug.layout"

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-object v0, v1

    :goto_1
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_4

    move-object v1, v0

    check-cast v1, Ljava/lang/Boolean;

    :cond_4
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const/4 v0, 0x0

    :goto_2
    return v0
.end method

.method public static final n(Lo1/j;)Lr1/J;
    .locals 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lo1/i;->a:Lo1/w;

    iget-object p0, p0, Lo1/j;->I:LO/L;

    invoke-virtual {p0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    move-object p0, v1

    :cond_0
    check-cast p0, Lo1/a;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lo1/a;->b:Lx4/c;

    check-cast p0, LK4/c;

    if-eqz p0, :cond_1

    invoke-interface {p0, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lr1/J;

    :cond_1
    return-object v1
.end method

.method public static final o([F[F)Z
    .locals 47

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    array-length v2, v0

    const/4 v3, 0x0

    const/16 v4, 0x10

    if-lt v2, v4, :cond_0

    array-length v2, v1

    if-ge v2, v4, :cond_1

    :cond_0
    move v0, v3

    goto/16 :goto_2

    :cond_1
    aget v2, v0, v3

    const/4 v4, 0x1

    aget v5, v0, v4

    const/4 v6, 0x2

    aget v7, v0, v6

    const/4 v8, 0x3

    aget v9, v0, v8

    const/4 v10, 0x4

    aget v11, v0, v10

    const/4 v12, 0x5

    aget v13, v0, v12

    const/4 v14, 0x6

    aget v15, v0, v14

    const/16 v16, 0x7

    aget v17, v0, v16

    const/16 v18, 0x8

    aget v14, v0, v18

    const/16 v19, 0x9

    aget v12, v0, v19

    const/16 v21, 0xa

    aget v22, v0, v21

    const/16 v23, 0xb

    aget v24, v0, v23

    const/16 v25, 0xc

    aget v10, v0, v25

    const/16 v26, 0xd

    aget v27, v0, v26

    const/16 v28, 0xe

    aget v29, v0, v28

    const/16 v30, 0xf

    aget v0, v0, v30

    mul-float v31, v2, v13

    mul-float v32, v5, v11

    sub-float v31, v31, v32

    mul-float v32, v2, v15

    mul-float v33, v7, v11

    sub-float v32, v32, v33

    mul-float v33, v2, v17

    mul-float v34, v9, v11

    sub-float v33, v33, v34

    mul-float v34, v5, v15

    mul-float v35, v7, v13

    sub-float v34, v34, v35

    mul-float v35, v5, v17

    mul-float v36, v9, v13

    sub-float v35, v35, v36

    mul-float v36, v7, v17

    mul-float v37, v9, v15

    sub-float v36, v36, v37

    mul-float v37, v14, v27

    mul-float v38, v12, v10

    sub-float v37, v37, v38

    mul-float v38, v14, v29

    mul-float v39, v22, v10

    sub-float v38, v38, v39

    mul-float v39, v14, v0

    mul-float v40, v24, v10

    sub-float v39, v39, v40

    mul-float v40, v12, v29

    mul-float v41, v22, v27

    sub-float v40, v40, v41

    mul-float v41, v12, v0

    mul-float v42, v24, v27

    sub-float v41, v41, v42

    mul-float v42, v22, v0

    mul-float v43, v24, v29

    sub-float v42, v42, v43

    mul-float v43, v31, v42

    mul-float v44, v32, v41

    sub-float v43, v43, v44

    mul-float v44, v33, v40

    add-float v44, v44, v43

    mul-float v43, v34, v39

    add-float v43, v43, v44

    mul-float v44, v35, v38

    sub-float v43, v43, v44

    mul-float v44, v36, v37

    add-float v44, v44, v43

    const/16 v43, 0x0

    cmpg-float v43, v44, v43

    if-nez v43, :cond_2

    goto/16 :goto_0

    :cond_2
    const/high16 v45, 0x3f800000    # 1.0f

    div-float v45, v45, v44

    mul-float v44, v13, v42

    mul-float v46, v15, v41

    sub-float v44, v44, v46

    mul-float v46, v17, v40

    add-float v46, v46, v44

    mul-float v46, v46, v45

    aput v46, v1, v3

    neg-float v3, v5

    mul-float v3, v3, v42

    mul-float v46, v7, v41

    add-float v46, v46, v3

    mul-float v3, v9, v40

    sub-float v46, v46, v3

    mul-float v46, v46, v45

    aput v46, v1, v4

    mul-float v3, v27, v36

    mul-float v46, v29, v35

    sub-float v3, v3, v46

    mul-float v46, v0, v34

    add-float v46, v46, v3

    mul-float v46, v46, v45

    aput v46, v1, v6

    neg-float v3, v12

    mul-float v3, v3, v36

    mul-float v6, v22, v35

    add-float/2addr v6, v3

    mul-float v3, v24, v34

    sub-float/2addr v6, v3

    mul-float v6, v6, v45

    aput v6, v1, v8

    neg-float v3, v11

    mul-float v6, v3, v42

    mul-float v8, v15, v39

    add-float/2addr v8, v6

    mul-float v6, v17, v38

    sub-float/2addr v8, v6

    mul-float v8, v8, v45

    const/4 v6, 0x4

    aput v8, v1, v6

    mul-float v42, v42, v2

    mul-float v6, v7, v39

    sub-float v42, v42, v6

    mul-float v6, v9, v38

    add-float v6, v6, v42

    mul-float v6, v6, v45

    const/4 v8, 0x5

    aput v6, v1, v8

    neg-float v6, v10

    mul-float v8, v6, v36

    mul-float v20, v29, v33

    add-float v20, v20, v8

    mul-float v8, v0, v32

    sub-float v20, v20, v8

    mul-float v20, v20, v45

    const/4 v8, 0x6

    aput v20, v1, v8

    mul-float v36, v36, v14

    mul-float v8, v22, v33

    sub-float v36, v36, v8

    mul-float v8, v24, v32

    add-float v8, v8, v36

    mul-float v8, v8, v45

    aput v8, v1, v16

    mul-float v11, v11, v41

    mul-float v8, v13, v39

    sub-float/2addr v11, v8

    mul-float v17, v17, v37

    add-float v17, v17, v11

    mul-float v17, v17, v45

    aput v17, v1, v18

    neg-float v8, v2

    mul-float v8, v8, v41

    mul-float v39, v39, v5

    add-float v39, v39, v8

    mul-float v9, v9, v37

    sub-float v39, v39, v9

    mul-float v39, v39, v45

    aput v39, v1, v19

    mul-float v10, v10, v35

    mul-float v8, v27, v33

    sub-float/2addr v10, v8

    mul-float v0, v0, v31

    add-float/2addr v0, v10

    mul-float v0, v0, v45

    aput v0, v1, v21

    neg-float v0, v14

    mul-float v0, v0, v35

    mul-float v33, v33, v12

    add-float v33, v33, v0

    mul-float v24, v24, v31

    sub-float v33, v33, v24

    mul-float v33, v33, v45

    aput v33, v1, v23

    mul-float v3, v3, v40

    mul-float v13, v13, v38

    add-float/2addr v13, v3

    mul-float v15, v15, v37

    sub-float/2addr v13, v15

    mul-float v13, v13, v45

    aput v13, v1, v25

    mul-float v2, v2, v40

    mul-float v5, v5, v38

    sub-float/2addr v2, v5

    mul-float v7, v7, v37

    add-float/2addr v7, v2

    mul-float v7, v7, v45

    aput v7, v1, v26

    mul-float v6, v6, v34

    mul-float v27, v27, v32

    add-float v27, v27, v6

    mul-float v29, v29, v31

    sub-float v27, v27, v29

    mul-float v27, v27, v45

    aput v27, v1, v28

    mul-float v14, v14, v34

    mul-float v12, v12, v32

    sub-float/2addr v14, v12

    mul-float v22, v22, v31

    add-float v22, v22, v14

    mul-float v22, v22, v45

    aput v22, v1, v30

    :goto_0
    if-nez v43, :cond_3

    move v3, v4

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    xor-int/lit8 v0, v3, 0x1

    :goto_2
    return v0
.end method

.method public static final p(LO0/j;FFLO0/j;LO0/j;)Z
    .locals 4

    new-instance v0, LN0/c;

    const v1, 0x3ba3d70a    # 0.005f

    sub-float v2, p1, v1

    sub-float v3, p2, v1

    add-float/2addr p1, v1

    add-float/2addr p2, v1

    invoke-direct {v0, v2, v3, p1, p2}, LN0/c;-><init>(FFFF)V

    if-nez p3, :cond_0

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object p3

    :cond_0
    invoke-static {p3, v0}, LO0/j;->a(LO0/j;LN0/c;)V

    if-nez p4, :cond_1

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object p4

    :cond_1
    const/4 p1, 0x1

    invoke-virtual {p4, p0, p3, p1}, LO0/j;->f(LO0/j;LO0/j;I)Z

    iget-object p0, p4, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {p0}, Landroid/graphics/Path;->isEmpty()Z

    move-result p0

    invoke-virtual {p4}, LO0/j;->g()V

    invoke-virtual {p3}, LO0/j;->g()V

    xor-int/2addr p0, p1

    return p0
.end method

.method public static final q(FFFFJ)Z
    .locals 2

    sub-float/2addr p0, p2

    sub-float/2addr p1, p3

    const/16 p2, 0x20

    shr-long p2, p4, p2

    long-to-int p2, p2

    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    const-wide v0, 0xffffffffL

    and-long p3, p4, v0

    long-to-int p3, p3

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    mul-float/2addr p0, p0

    mul-float/2addr p2, p2

    div-float/2addr p0, p2

    mul-float/2addr p1, p1

    mul-float/2addr p3, p3

    div-float/2addr p1, p3

    add-float/2addr p1, p0

    const/high16 p0, 0x3f800000    # 1.0f

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final r([F[F)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Lh1/J;->h([FI[FI)F

    move-result v3

    const/4 v4, 0x1

    invoke-static {v1, v2, v0, v4}, Lh1/J;->h([FI[FI)F

    move-result v5

    const/4 v6, 0x2

    invoke-static {v1, v2, v0, v6}, Lh1/J;->h([FI[FI)F

    move-result v7

    const/4 v8, 0x3

    invoke-static {v1, v2, v0, v8}, Lh1/J;->h([FI[FI)F

    move-result v9

    invoke-static {v1, v4, v0, v2}, Lh1/J;->h([FI[FI)F

    move-result v10

    invoke-static {v1, v4, v0, v4}, Lh1/J;->h([FI[FI)F

    move-result v11

    invoke-static {v1, v4, v0, v6}, Lh1/J;->h([FI[FI)F

    move-result v12

    invoke-static {v1, v4, v0, v8}, Lh1/J;->h([FI[FI)F

    move-result v13

    invoke-static {v1, v6, v0, v2}, Lh1/J;->h([FI[FI)F

    move-result v14

    invoke-static {v1, v6, v0, v4}, Lh1/J;->h([FI[FI)F

    move-result v15

    invoke-static {v1, v6, v0, v6}, Lh1/J;->h([FI[FI)F

    move-result v16

    invoke-static {v1, v6, v0, v8}, Lh1/J;->h([FI[FI)F

    move-result v17

    invoke-static {v1, v8, v0, v2}, Lh1/J;->h([FI[FI)F

    move-result v18

    invoke-static {v1, v8, v0, v4}, Lh1/J;->h([FI[FI)F

    move-result v19

    invoke-static {v1, v8, v0, v6}, Lh1/J;->h([FI[FI)F

    move-result v20

    invoke-static {v1, v8, v0, v8}, Lh1/J;->h([FI[FI)F

    move-result v1

    aput v3, v0, v2

    aput v5, v0, v4

    aput v7, v0, v6

    aput v9, v0, v8

    const/4 v2, 0x4

    aput v10, v0, v2

    const/4 v2, 0x5

    aput v11, v0, v2

    const/4 v2, 0x6

    aput v12, v0, v2

    const/4 v2, 0x7

    aput v13, v0, v2

    const/16 v2, 0x8

    aput v14, v0, v2

    const/16 v2, 0x9

    aput v15, v0, v2

    const/16 v2, 0xa

    aput v16, v0, v2

    const/16 v2, 0xb

    aput v17, v0, v2

    const/16 v2, 0xc

    aput v18, v0, v2

    const/16 v2, 0xd

    aput v19, v0, v2

    const/16 v2, 0xe

    aput v20, v0, v2

    const/16 v2, 0xf

    aput v1, v0, v2

    return-void
.end method

.method public static final s(Lh1/b0;I)LG1/n;
    .locals 3

    invoke-virtual {p0}, Lh1/b0;->getLayoutNodeToHolder()Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg1/I;

    iget v2, v2, Lg1/I;->J:I

    if-ne v2, p1, :cond_0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    check-cast v0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, LG1/n;

    :cond_2
    return-object v1
.end method

.method public static final t(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isAnonymousClass()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x40

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%07x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final u(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lo1/g;->a(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "android.widget.Button"

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lo1/g;->a(II)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "android.widget.CheckBox"

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    invoke-static {p0, v0}, Lo1/g;->a(II)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "android.widget.RadioButton"

    goto :goto_0

    :cond_2
    const/4 v0, 0x5

    invoke-static {p0, v0}, Lo1/g;->a(II)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "android.widget.ImageView"

    goto :goto_0

    :cond_3
    const/4 v0, 0x6

    invoke-static {p0, v0}, Lo1/g;->a(II)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "android.widget.Spinner"

    goto :goto_0

    :cond_4
    const/4 v0, 0x7

    invoke-static {p0, v0}, Lo1/g;->a(II)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "android.widget.NumberPicker"

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
