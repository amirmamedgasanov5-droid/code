.class public final Ls0/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LV/a0;


# instance fields
.field public final a:I

.field public b:LK4/a;

.field public final c:LP4/a;

.field public final d:Lv0/c0;

.field public e:LK4/c;

.field public final f:[F

.field public final g:Lv0/d0;

.field public h:Z

.field public final i:Lv0/c0;

.field public final j:Lv0/c0;

.field public final k:Lv0/g0;

.field public final l:LH1/G;

.field public final m:Lv0/c0;

.field public final n:Lv0/c0;

.field public final o:LV/k;

.field public final p:LT/q0;


# direct methods
.method public constructor <init>(FILK4/a;LP4/a;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ls0/Y;->a:I

    iput-object p3, p0, Ls0/Y;->b:LK4/a;

    iput-object p4, p0, Ls0/Y;->c:LP4/a;

    new-instance p3, Lv0/c0;

    invoke-direct {p3, p1}, Lv0/c0;-><init>(F)V

    iput-object p3, p0, Ls0/Y;->d:Lv0/c0;

    const/4 p3, 0x0

    if-nez p2, :cond_0

    new-array p2, p3, [F

    goto :goto_1

    :cond_0
    add-int/lit8 p4, p2, 0x2

    new-array v0, p4, [F

    move v1, p3

    :goto_0
    if-ge v1, p4, :cond_1

    int-to-float v2, v1

    add-int/lit8 v3, p2, 0x1

    int-to-float v3, v3

    div-float/2addr v2, v3

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move-object p2, v0

    :goto_1
    iput-object p2, p0, Ls0/Y;->f:[F

    new-instance p2, Lv0/d0;

    invoke-direct {p2, p3}, Lv0/d0;-><init>(I)V

    iput-object p2, p0, Ls0/Y;->g:Lv0/d0;

    new-instance p2, Lv0/c0;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lv0/c0;-><init>(F)V

    iput-object p2, p0, Ls0/Y;->i:Lv0/c0;

    new-instance p2, Lv0/c0;

    invoke-direct {p2, p3}, Lv0/c0;-><init>(F)V

    iput-object p2, p0, Ls0/Y;->j:Lv0/c0;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, p0, Ls0/Y;->k:Lv0/g0;

    new-instance p2, LH1/G;

    const/16 p4, 0x11

    invoke-direct {p2, p4, p0}, LH1/G;-><init>(ILjava/lang/Object;)V

    iput-object p2, p0, Ls0/Y;->l:LH1/G;

    iget-object p2, p0, Ls0/Y;->c:LP4/a;

    iget p4, p2, LP4/a;->I:F

    iget p2, p2, LP4/a;->J:F

    sub-float/2addr p2, p4

    cmpg-float v0, p2, p3

    if-nez v0, :cond_2

    move p1, p3

    goto :goto_2

    :cond_2
    sub-float/2addr p1, p4

    div-float/2addr p1, p2

    :goto_2
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p1, p3, p2}, LO3/y3;->d(FFF)F

    move-result p1

    invoke-static {p3, p3, p1}, LO3/H;->b(FFF)F

    move-result p1

    new-instance p2, Lv0/c0;

    invoke-direct {p2, p1}, Lv0/c0;-><init>(F)V

    iput-object p2, p0, Ls0/Y;->m:Lv0/c0;

    new-instance p1, Lv0/c0;

    invoke-direct {p1, p3}, Lv0/c0;-><init>(F)V

    iput-object p1, p0, Ls0/Y;->n:Lv0/c0;

    new-instance p1, LV/k;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, LV/k;-><init>(LV/a0;I)V

    iput-object p1, p0, Ls0/Y;->o:LV/k;

    new-instance p1, LT/q0;

    invoke-direct {p1}, LT/q0;-><init>()V

    iput-object p1, p0, Ls0/Y;->p:LT/q0;

    return-void
.end method


# virtual methods
.method public final a(LV/W;LV/S;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Ls0/X;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Ls0/X;-><init>(Ls0/Y;LV/W;LB4/d;)V

    invoke-static {v0, p2}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final b(F)V
    .locals 6

    iget-object v0, p0, Ls0/Y;->g:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Ls0/Y;->j:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v2

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    div-float/2addr v1, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v3, p0, Ls0/Y;->m:Lv0/c0;

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result v4

    add-float/2addr v4, p1

    iget-object p1, p0, Ls0/Y;->n:Lv0/c0;

    invoke-virtual {p1}, Lv0/c0;->h()F

    move-result v5

    add-float/2addr v5, v4

    invoke-virtual {v3, v5}, Lv0/c0;->i(F)V

    invoke-virtual {p1, v2}, Lv0/c0;->i(F)V

    invoke-virtual {v3}, Lv0/c0;->h()F

    move-result p1

    iget-object v3, p0, Ls0/Y;->f:[F

    invoke-static {p1, v1, v0, v3}, Ls0/W;->e(FFF[F)F

    move-result p1

    iget-object v3, p0, Ls0/Y;->c:LP4/a;

    iget v4, v3, LP4/a;->I:F

    sub-float/2addr v0, v1

    cmpg-float v5, v0, v2

    if-nez v5, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    sub-float/2addr p1, v1

    div-float/2addr p1, v0

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v2, v0}, LO3/y3;->d(FFF)F

    move-result p1

    iget v0, v3, LP4/a;->J:F

    invoke-static {v4, v0, p1}, LO3/H;->b(FFF)F

    move-result p1

    iget-object v0, p0, Ls0/Y;->d:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    cmpg-float v0, p1, v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Ls0/Y;->e:LK4/c;

    if-eqz v0, :cond_2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1}, Ls0/Y;->d(F)V

    :goto_1
    return-void
.end method

.method public final c()F
    .locals 5

    iget-object v0, p0, Ls0/Y;->c:LP4/a;

    iget v1, v0, LP4/a;->I:F

    iget-object v2, p0, Ls0/Y;->d:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    iget v3, v0, LP4/a;->I:F

    iget v0, v0, LP4/a;->J:F

    invoke-static {v2, v3, v0}, LO3/y3;->d(FFF)F

    move-result v2

    sub-float/2addr v0, v1

    const/4 v3, 0x0

    cmpg-float v4, v0, v3

    if-nez v4, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    sub-float/2addr v2, v1

    div-float/2addr v2, v0

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v2, v3, v0}, LO3/y3;->d(FFF)F

    move-result v0

    return v0
.end method

.method public final d(F)V
    .locals 3

    iget-object v0, p0, Ls0/Y;->c:LP4/a;

    iget v1, v0, LP4/a;->I:F

    iget v2, v0, LP4/a;->J:F

    invoke-static {p1, v1, v2}, LO3/y3;->d(FFF)F

    move-result p1

    iget-object v1, p0, Ls0/Y;->f:[F

    iget v0, v0, LP4/a;->I:F

    invoke-static {p1, v0, v2, v1}, Ls0/W;->e(FFF[F)F

    move-result p1

    iget-object v0, p0, Ls0/Y;->d:Lv0/c0;

    invoke-virtual {v0, p1}, Lv0/c0;->i(F)V

    return-void
.end method
