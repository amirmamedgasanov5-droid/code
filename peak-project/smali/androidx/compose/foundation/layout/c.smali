.class public abstract Landroidx/compose/foundation/layout/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroidx/compose/foundation/layout/FillElement;

.field public static final b:Landroidx/compose/foundation/layout/FillElement;

.field public static final c:Landroidx/compose/foundation/layout/FillElement;

.field public static final d:Landroidx/compose/foundation/layout/WrapContentElement;

.field public static final e:Landroidx/compose/foundation/layout/WrapContentElement;

.field public static final f:Landroidx/compose/foundation/layout/WrapContentElement;

.field public static final g:Landroidx/compose/foundation/layout/WrapContentElement;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroidx/compose/foundation/layout/FillElement;

    sget-object v1, LY/x;->J:LY/x;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroidx/compose/foundation/layout/FillElement;-><init>(LY/x;F)V

    sput-object v0, Landroidx/compose/foundation/layout/c;->a:Landroidx/compose/foundation/layout/FillElement;

    new-instance v0, Landroidx/compose/foundation/layout/FillElement;

    sget-object v3, LY/x;->I:LY/x;

    invoke-direct {v0, v3, v2}, Landroidx/compose/foundation/layout/FillElement;-><init>(LY/x;F)V

    sput-object v0, Landroidx/compose/foundation/layout/c;->b:Landroidx/compose/foundation/layout/FillElement;

    new-instance v0, Landroidx/compose/foundation/layout/FillElement;

    sget-object v3, LY/x;->K:LY/x;

    invoke-direct {v0, v3, v2}, Landroidx/compose/foundation/layout/FillElement;-><init>(LY/x;F)V

    sput-object v0, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object v0, LH0/c;->V:LH0/f;

    new-instance v2, Landroidx/compose/foundation/layout/WrapContentElement;

    new-instance v4, LE0/a;

    const/4 v5, 0x7

    invoke-direct {v4, v5, v0}, LE0/a;-><init>(ILjava/lang/Object;)V

    const/4 v5, 0x0

    invoke-direct {v2, v1, v5, v4, v0}, Landroidx/compose/foundation/layout/WrapContentElement;-><init>(LY/x;ZLK4/e;Ljava/lang/Object;)V

    sput-object v2, Landroidx/compose/foundation/layout/c;->d:Landroidx/compose/foundation/layout/WrapContentElement;

    sget-object v0, LH0/c;->U:LH0/f;

    new-instance v2, Landroidx/compose/foundation/layout/WrapContentElement;

    new-instance v4, LE0/a;

    const/4 v6, 0x7

    invoke-direct {v4, v6, v0}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v2, v1, v5, v4, v0}, Landroidx/compose/foundation/layout/WrapContentElement;-><init>(LY/x;ZLK4/e;Ljava/lang/Object;)V

    sput-object v2, Landroidx/compose/foundation/layout/c;->e:Landroidx/compose/foundation/layout/WrapContentElement;

    sget-object v0, LH0/c;->M:LH0/h;

    new-instance v1, Landroidx/compose/foundation/layout/WrapContentElement;

    new-instance v2, LE0/a;

    const/16 v4, 0x8

    invoke-direct {v2, v4, v0}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v1, v3, v5, v2, v0}, Landroidx/compose/foundation/layout/WrapContentElement;-><init>(LY/x;ZLK4/e;Ljava/lang/Object;)V

    sput-object v1, Landroidx/compose/foundation/layout/c;->f:Landroidx/compose/foundation/layout/WrapContentElement;

    sget-object v0, LH0/c;->I:LH0/h;

    new-instance v1, Landroidx/compose/foundation/layout/WrapContentElement;

    new-instance v2, LE0/a;

    const/16 v4, 0x8

    invoke-direct {v2, v4, v0}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v1, v3, v5, v2, v0}, Landroidx/compose/foundation/layout/WrapContentElement;-><init>(LY/x;ZLK4/e;Ljava/lang/Object;)V

    sput-object v1, Landroidx/compose/foundation/layout/c;->g:Landroidx/compose/foundation/layout/WrapContentElement;

    return-void
.end method

.method public static final a(FF)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/foundation/layout/UnspecifiedConstraintsElement;

    invoke-direct {v0, p0, p1}, Landroidx/compose/foundation/layout/UnspecifiedConstraintsElement;-><init>(FF)V

    return-object v0
.end method

.method public static final b(LH0/q;F)LH0/q;
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    if-nez v0, :cond_0

    sget-object p1, Landroidx/compose/foundation/layout/c;->b:Landroidx/compose/foundation/layout/FillElement;

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/compose/foundation/layout/FillElement;

    sget-object v1, LY/x;->I:LY/x;

    invoke-direct {v0, v1, p1}, Landroidx/compose/foundation/layout/FillElement;-><init>(LY/x;F)V

    move-object p1, v0

    :goto_0
    invoke-interface {p0, p1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static c(LH0/q;)LH0/q;
    .locals 1

    sget-object v0, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final d(LH0/q;F)LH0/q;
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, p1, v0

    if-nez v0, :cond_0

    sget-object p1, Landroidx/compose/foundation/layout/c;->a:Landroidx/compose/foundation/layout/FillElement;

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/compose/foundation/layout/FillElement;

    sget-object v1, LY/x;->J:LY/x;

    invoke-direct {v0, v1, p1}, Landroidx/compose/foundation/layout/FillElement;-><init>(LY/x;F)V

    move-object p1, v0

    :goto_0
    invoke-interface {p0, p1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final e(LH0/q;F)LH0/q;
    .locals 8

    new-instance v7, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v6, 0x5

    move-object v0, v7

    move v2, p1

    move v4, p1

    invoke-direct/range {v0 .. v6}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZI)V

    invoke-interface {p0, v7}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final f(LH0/q;FF)LH0/q;
    .locals 8

    new-instance v7, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v6, 0x5

    move-object v0, v7

    move v2, p1

    move v4, p2

    invoke-direct/range {v0 .. v6}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZI)V

    invoke-interface {p0, v7}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic g(FFILH0/q;)LH0/q;
    .locals 2

    and-int/lit8 v0, p2, 0x1

    const/high16 v1, 0x7fc00000    # Float.NaN

    if-eqz v0, :cond_0

    move p0, v1

    :cond_0
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_1

    move p1, v1

    :cond_1
    invoke-static {p3, p0, p1}, Landroidx/compose/foundation/layout/c;->f(LH0/q;FF)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final h(LH0/q;F)LH0/q;
    .locals 7

    new-instance v6, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p1

    move v2, p1

    move v3, p1

    move v4, p1

    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZ)V

    invoke-interface {p0, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final i(LH0/q;FF)LH0/q;
    .locals 7

    new-instance v6, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v5, 0x0

    move-object v0, v6

    move v1, p1

    move v2, p2

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZ)V

    invoke-interface {p0, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static j(LH0/q;FFFFI)LH0/q;
    .locals 8

    and-int/lit8 v0, p5, 0x2

    const/high16 v1, 0x7fc00000    # Float.NaN

    if-eqz v0, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, p2

    :goto_0
    and-int/lit8 p2, p5, 0x4

    if-eqz p2, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, p3

    :goto_1
    and-int/lit8 p2, p5, 0x8

    if-eqz p2, :cond_2

    move v6, v1

    goto :goto_2

    :cond_2
    move v6, p4

    :goto_2
    new-instance p2, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v7, 0x0

    move-object v2, p2

    move v3, p1

    invoke-direct/range {v2 .. v7}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZ)V

    invoke-interface {p0, p2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final k()LH0/q;
    .locals 8

    new-instance v7, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v3, 0x438b0000    # 278.0f

    const/4 v2, 0x0

    const/16 v6, 0xa

    move-object v0, v7

    move v1, v3

    invoke-direct/range {v0 .. v6}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZI)V

    return-object v7
.end method

.method public static final l(LH0/q;F)LH0/q;
    .locals 7

    new-instance v6, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v5, 0x1

    move-object v0, v6

    move v1, p1

    move v2, p1

    move v3, p1

    move v4, p1

    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZ)V

    invoke-interface {p0, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final m(LH0/q;FF)LH0/q;
    .locals 7

    new-instance v6, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v5, 0x1

    move-object v0, v6

    move v1, p1

    move v2, p2

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZ)V

    invoke-interface {p0, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final n(LH0/q;)LH0/q;
    .locals 7

    sget v1, LU/f;->a:F

    sget v4, LU/f;->c:F

    sget v3, LU/f;->b:F

    new-instance v6, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v5, 0x1

    move-object v0, v6

    move v2, v4

    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZ)V

    invoke-interface {p0, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final o(LH0/q;F)LH0/q;
    .locals 8

    new-instance v7, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v2, 0x0

    const/16 v6, 0xa

    move-object v0, v7

    move v1, p1

    move v3, p1

    invoke-direct/range {v0 .. v6}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZI)V

    invoke-interface {p0, v7}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static p(FFILH0/q;)LH0/q;
    .locals 9

    and-int/lit8 v0, p2, 0x1

    const/high16 v1, 0x7fc00000    # Float.NaN

    if-eqz v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, p0

    :goto_0
    and-int/lit8 p0, p2, 0x2

    if-eqz p0, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, p1

    :goto_1
    new-instance p0, Landroidx/compose/foundation/layout/SizeElement;

    const/4 v4, 0x0

    const/16 v8, 0xa

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Landroidx/compose/foundation/layout/SizeElement;-><init>(FFFFZI)V

    invoke-interface {p3, p0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final q(LH0/q;LH0/d;Z)LH0/q;
    .locals 4

    sget-object v0, LH0/c;->M:LH0/h;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    sget-object p1, Landroidx/compose/foundation/layout/c;->f:Landroidx/compose/foundation/layout/WrapContentElement;

    goto :goto_0

    :cond_0
    sget-object v0, LH0/c;->I:LH0/h;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p2, :cond_1

    sget-object p1, Landroidx/compose/foundation/layout/c;->g:Landroidx/compose/foundation/layout/WrapContentElement;

    goto :goto_0

    :cond_1
    new-instance v0, Landroidx/compose/foundation/layout/WrapContentElement;

    sget-object v1, LY/x;->K:LY/x;

    new-instance v2, LE0/a;

    const/16 v3, 0x8

    invoke-direct {v2, v3, p1}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, v1, p2, v2, p1}, Landroidx/compose/foundation/layout/WrapContentElement;-><init>(LY/x;ZLK4/e;Ljava/lang/Object;)V

    move-object p1, v0

    :goto_0
    invoke-interface {p0, p1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final r(LH0/q;LH0/f;Z)LH0/q;
    .locals 4

    sget-object v0, LH0/c;->V:LH0/f;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    sget-object p1, Landroidx/compose/foundation/layout/c;->d:Landroidx/compose/foundation/layout/WrapContentElement;

    goto :goto_0

    :cond_0
    sget-object v0, LH0/c;->U:LH0/f;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p2, :cond_1

    sget-object p1, Landroidx/compose/foundation/layout/c;->e:Landroidx/compose/foundation/layout/WrapContentElement;

    goto :goto_0

    :cond_1
    new-instance v0, Landroidx/compose/foundation/layout/WrapContentElement;

    sget-object v1, LY/x;->J:LY/x;

    new-instance v2, LE0/a;

    const/4 v3, 0x7

    invoke-direct {v2, v3, p1}, LE0/a;-><init>(ILjava/lang/Object;)V

    invoke-direct {v0, v1, p2, v2, p1}, Landroidx/compose/foundation/layout/WrapContentElement;-><init>(LY/x;ZLK4/e;Ljava/lang/Object;)V

    move-object p1, v0

    :goto_0
    invoke-interface {p0, p1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method
