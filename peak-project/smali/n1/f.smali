.class public final Ln1/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ScrollCaptureCallback;


# instance fields
.field public final a:Lo1/o;

.field public final b:LD1/k;

.field public final c:Lh4/c;

.field public final d:Lh1/v;

.field public final e:LZ4/d;

.field public final f:Ln1/j;


# direct methods
.method public constructor <init>(Lo1/o;LD1/k;LZ4/d;Lh4/c;Lh1/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln1/f;->a:Lo1/o;

    iput-object p2, p0, Ln1/f;->b:LD1/k;

    iput-object p4, p0, Ln1/f;->c:Lh4/c;

    iput-object p5, p0, Ln1/f;->d:Lh1/v;

    sget-object p1, Ln1/h;->I:Ln1/h;

    new-instance p4, LZ4/d;

    iget-object p3, p3, LZ4/d;->I:LB4/i;

    invoke-interface {p3, p1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    invoke-direct {p4, p1}, LZ4/d;-><init>(LB4/i;)V

    iput-object p4, p0, Ln1/f;->e:LZ4/d;

    new-instance p1, Ln1/j;

    iget p3, p2, LD1/k;->d:I

    iget p2, p2, LD1/k;->b:I

    sub-int/2addr p3, p2

    new-instance p2, Ln1/e;

    const/4 p4, 0x0

    invoke-direct {p2, p0, p4}, Ln1/e;-><init>(Ln1/f;LB4/d;)V

    invoke-direct {p1, p3, p2}, Ln1/j;-><init>(ILn1/e;)V

    iput-object p1, p0, Ln1/f;->f:Ln1/j;

    return-void
.end method

.method public static final a(Ln1/f;Landroid/view/ScrollCaptureSession;LD1/k;LD4/c;)Ljava/lang/Object;
    .locals 11

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Ln1/c;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Ln1/c;

    iget v1, v0, Ln1/c;->R:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ln1/c;->R:I

    goto :goto_0

    :cond_0
    new-instance v0, Ln1/c;

    invoke-direct {v0, p0, p3}, Ln1/c;-><init>(Ln1/f;LD4/c;)V

    :goto_0
    iget-object p3, v0, Ln1/c;->P:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Ln1/c;->R:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget p1, v0, Ln1/c;->O:I

    iget p2, v0, Ln1/c;->N:I

    iget-object v1, v0, Ln1/c;->M:LD1/k;

    iget-object v0, v0, Ln1/c;->L:Ljava/lang/Object;

    invoke-static {v0}, LJ0/b;->g(Ljava/lang/Object;)Landroid/view/ScrollCaptureSession;

    move-result-object v0

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p1, v0, Ln1/c;->O:I

    iget p2, v0, Ln1/c;->N:I

    iget-object v2, v0, Ln1/c;->M:LD1/k;

    iget-object v4, v0, Ln1/c;->L:Ljava/lang/Object;

    invoke-static {v4}, LJ0/b;->g(Ljava/lang/Object;)Landroid/view/ScrollCaptureSession;

    move-result-object v4

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    move v5, p1

    move p3, p2

    move-object p2, v2

    move-object p1, v4

    goto :goto_4

    :cond_3
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    iget p3, p2, LD1/k;->b:I

    iget-object v2, p0, Ln1/f;->f:Ln1/j;

    iput-object p1, v0, Ln1/c;->L:Ljava/lang/Object;

    iput-object p2, v0, Ln1/c;->M:LD1/k;

    iput p3, v0, Ln1/c;->N:I

    iget v5, p2, LD1/k;->d:I

    iput v5, v0, Ln1/c;->O:I

    iput v4, v0, Ln1/c;->R:I

    if-gt p3, v5, :cond_c

    sub-int v4, v5, p3

    iget v6, v2, Ln1/j;->a:I

    if-gt v4, v6, :cond_b

    int-to-float v4, p3

    iget v7, v2, Ln1/j;->b:F

    cmpl-float v8, v4, v7

    sget-object v9, Lx4/n;->a:Lx4/n;

    if-ltz v8, :cond_4

    int-to-float v8, v5

    int-to-float v10, v6

    add-float/2addr v10, v7

    cmpg-float v8, v8, v10

    if-gtz v8, :cond_4

    goto :goto_3

    :cond_4
    cmpg-float v4, v4, v7

    if-gez v4, :cond_5

    move v4, p3

    goto :goto_1

    :cond_5
    sub-int v4, v5, v6

    :goto_1
    int-to-float v4, v4

    sub-float/2addr v4, v7

    invoke-virtual {v2, v4, v0}, Ln1/j;->b(FLD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_6

    goto :goto_2

    :cond_6
    move-object v2, v9

    :goto_2
    if-ne v2, v1, :cond_7

    move-object v9, v2

    :cond_7
    :goto_3
    if-ne v9, v1, :cond_8

    goto/16 :goto_6

    :cond_8
    :goto_4
    sget-object v2, Ln1/d;->J:Ln1/d;

    iput-object p1, v0, Ln1/c;->L:Ljava/lang/Object;

    iput-object p2, v0, Ln1/c;->M:LD1/k;

    iput p3, v0, Ln1/c;->N:I

    iput v5, v0, Ln1/c;->O:I

    iput v3, v0, Ln1/c;->R:I

    iget-object v3, v0, LD4/c;->J:LB4/i;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v3}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v3

    invoke-interface {v3, v2, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_9

    goto :goto_6

    :cond_9
    move-object v0, p1

    move-object v1, p2

    move p2, p3

    move p1, v5

    :goto_5
    iget-object p3, p0, Ln1/f;->f:Ln1/j;

    iget v2, p3, Ln1/j;->b:F

    invoke-static {v2}, LM4/a;->f(F)I

    move-result v2

    sub-int/2addr p2, v2

    iget p3, p3, Ln1/j;->a:I

    const/4 v2, 0x0

    invoke-static {p2, v2, p3}, LO3/y3;->e(III)I

    move-result p2

    iget-object p3, p0, Ln1/f;->f:Ln1/j;

    iget v3, p3, Ln1/j;->b:F

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v3

    sub-int/2addr p1, v3

    iget p3, p3, Ln1/j;->a:I

    invoke-static {p1, v2, p3}, LO3/y3;->e(III)I

    move-result p1

    iget p3, v1, LD1/k;->a:I

    if-ne p2, p1, :cond_a

    sget-object v1, LD1/k;->e:LD1/k;

    goto :goto_6

    :cond_a
    invoke-static {v0}, LJ0/b;->i(Landroid/view/ScrollCaptureSession;)Landroid/view/Surface;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Surface;->lockHardwareCanvas()Landroid/graphics/Canvas;

    move-result-object v2

    :try_start_0
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    int-to-float v3, p3

    neg-float v3, v3

    int-to-float v4, p2

    neg-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, p0, Ln1/f;->b:LD1/k;

    iget v4, v3, LD1/k;->a:I

    int-to-float v4, v4

    neg-float v4, v4

    iget v3, v3, LD1/k;->b:I

    int-to-float v3, v3

    neg-float v3, v3

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, p0, Ln1/f;->d:Lh1/v;

    invoke-virtual {v3}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0}, LJ0/b;->i(Landroid/view/ScrollCaptureSession;)Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    iget-object p0, p0, Ln1/f;->f:Ln1/j;

    iget p0, p0, Ln1/j;->b:F

    invoke-static {p0}, LM4/a;->f(F)I

    move-result p0

    new-instance v0, LD1/k;

    add-int/2addr p2, p0

    add-int/2addr p1, p0

    iget p0, v1, LD1/k;->c:I

    invoke-direct {v0, p3, p2, p0, p1}, LD1/k;-><init>(IIII)V

    move-object v1, v0

    :goto_6
    return-object v1

    :catchall_0
    move-exception p0

    invoke-static {v0}, LJ0/b;->i(Landroid/view/ScrollCaptureSession;)Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    throw p0

    :cond_b
    const-string p0, "Expected range ("

    const-string p1, ") to be \u2264 viewportSize="

    invoke-static {p0, v4, p1, v6}, LA/f;->k(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Expected min="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u2264 max="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final onScrollCaptureEnd(Ljava/lang/Runnable;)V
    .locals 4

    iget-object v0, p0, Ln1/f;->e:LZ4/d;

    sget-object v1, LU4/k0;->J:LU4/k0;

    new-instance v2, Ln1/a;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, v3}, Ln1/a;-><init>(Ln1/f;Ljava/lang/Runnable;LB4/d;)V

    const/4 p1, 0x2

    invoke-static {v0, v1, v3, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    return-void
.end method

.method public final onScrollCaptureImageRequest(Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Landroid/graphics/Rect;Ljava/util/function/Consumer;)V
    .locals 8

    iget-object v0, p0, Ln1/f;->e:LZ4/d;

    new-instance v7, Ln1/b;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Ln1/b;-><init>(Ln1/f;Landroid/view/ScrollCaptureSession;Landroid/graphics/Rect;Ljava/util/function/Consumer;LB4/d;)V

    const/4 p1, 0x3

    const/4 p3, 0x0

    invoke-static {v0, p3, p3, v7, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    new-instance p3, La2/i;

    const/4 p4, 0x1

    invoke-direct {p3, p2, p4}, La2/i;-><init>(Landroid/os/CancellationSignal;I)V

    invoke-virtual {p1, p3}, LU4/h0;->p(LK4/c;)LU4/G;

    new-instance p3, Ln1/g;

    const/4 p4, 0x0

    invoke-direct {p3, p4, p1}, Ln1/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, p3}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    return-void
.end method

.method public final onScrollCaptureSearch(Landroid/os/CancellationSignal;Ljava/util/function/Consumer;)V
    .locals 0

    iget-object p1, p0, Ln1/f;->b:LD1/k;

    invoke-static {p1}, LO0/q;->F(LD1/k;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public final onScrollCaptureStart(Landroid/view/ScrollCaptureSession;Landroid/os/CancellationSignal;Ljava/lang/Runnable;)V
    .locals 0

    iget-object p1, p0, Ln1/f;->f:Ln1/j;

    const/4 p2, 0x0

    iput p2, p1, Ln1/j;->b:F

    iget-object p1, p0, Ln1/f;->c:Lh4/c;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p1, p1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, Lv0/g0;

    invoke-virtual {p1, p2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    return-void
.end method
