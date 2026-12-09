.class public final Ln1/b;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Ln1/f;

.field public final synthetic O:Landroid/view/ScrollCaptureSession;

.field public final synthetic P:Landroid/graphics/Rect;

.field public final synthetic Q:Ljava/util/function/Consumer;


# direct methods
.method public constructor <init>(Ln1/f;Landroid/view/ScrollCaptureSession;Landroid/graphics/Rect;Ljava/util/function/Consumer;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ln1/b;->N:Ln1/f;

    iput-object p2, p0, Ln1/b;->O:Landroid/view/ScrollCaptureSession;

    iput-object p3, p0, Ln1/b;->P:Landroid/graphics/Rect;

    iput-object p4, p0, Ln1/b;->Q:Ljava/util/function/Consumer;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, Ln1/b;

    iget-object v2, p0, Ln1/b;->O:Landroid/view/ScrollCaptureSession;

    iget-object v3, p0, Ln1/b;->P:Landroid/graphics/Rect;

    iget-object v4, p0, Ln1/b;->Q:Ljava/util/function/Consumer;

    iget-object v1, p0, Ln1/b;->N:Ln1/f;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Ln1/b;-><init>(Ln1/f;Landroid/view/ScrollCaptureSession;Landroid/graphics/Rect;Ljava/util/function/Consumer;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ln1/b;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Ln1/b;->O:Landroid/view/ScrollCaptureSession;

    new-instance v1, LD1/k;

    iget-object v3, p0, Ln1/b;->P:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    iget v5, v3, Landroid/graphics/Rect;->top:I

    iget v6, v3, Landroid/graphics/Rect;->right:I

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v1, v4, v5, v6, v3}, LD1/k;-><init>(IIII)V

    iput v2, p0, Ln1/b;->M:I

    iget-object v2, p0, Ln1/b;->N:Ln1/f;

    invoke-static {v2, p1, v1, p0}, Ln1/f;->a(Ln1/f;Landroid/view/ScrollCaptureSession;LD1/k;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, LD1/k;

    invoke-static {p1}, LO0/q;->F(LD1/k;)Landroid/graphics/Rect;

    move-result-object p1

    iget-object v0, p0, Ln1/b;->Q:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ln1/b;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ln1/b;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ln1/b;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
