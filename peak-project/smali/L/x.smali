.class public final LL/x;
.super LL/n;
.source "SourceFile"


# instance fields
.field public e:Landroid/view/TextureView;

.field public f:Landroid/graphics/SurfaceTexture;

.field public g:LI1/l;

.field public h:Lx/V;

.field public i:Z

.field public j:Landroid/graphics/SurfaceTexture;

.field public k:Ljava/util/concurrent/atomic/AtomicReference;

.field public l:LL/c;


# virtual methods
.method public final a()Landroid/view/View;
    .locals 1

    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    return-object v0
.end method

.method public final b()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final c()V
    .locals 2

    iget-boolean v0, p0, LL/x;->i:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LL/x;->j:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_0

    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    iget-object v1, p0, LL/x;->j:Landroid/graphics/SurfaceTexture;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTexture(Landroid/graphics/SurfaceTexture;)V

    const/4 v0, 0x0

    iput-object v0, p0, LL/x;->j:Landroid/graphics/SurfaceTexture;

    const/4 v0, 0x0

    iput-boolean v0, p0, LL/x;->i:Z

    :cond_0
    return-void
.end method

.method public final d()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, LL/x;->i:Z

    return-void
.end method

.method public final e(Lx/V;LL/c;)V
    .locals 4

    iget-object v0, p1, Lx/V;->b:Landroid/util/Size;

    iput-object v0, p0, LL/n;->a:Landroid/util/Size;

    iput-object p2, p0, LL/x;->l:LL/c;

    iget-object p2, p0, LL/n;->b:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, LL/n;->a:Landroid/util/Size;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/view/TextureView;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, LL/n;->a:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget-object v3, p0, LL/n;->a:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    new-instance v1, LL/w;

    invoke-direct {v1, p0}, LL/w;-><init>(LL/x;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    invoke-virtual {p2}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, LL/x;->e:Landroid/view/TextureView;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p2, p0, LL/x;->h:Lx/V;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lx/V;->c()V

    :cond_0
    iput-object p1, p0, LL/x;->h:Lx/V;

    iget-object p2, p0, LL/x;->e:Landroid/view/TextureView;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p2

    new-instance v0, LH/e;

    const/16 v1, 0xb

    invoke-direct {v0, p0, v1, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p1, Lx/V;->h:LI1/i;

    iget-object p1, p1, LI1/i;->c:LI1/m;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0, p2}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_1
    invoke-virtual {p0}, LL/x;->h()V

    return-void
.end method

.method public final g()LW3/a;
    .locals 2

    new-instance v0, LC/e;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    return-object v0
.end method

.method public final h()V
    .locals 9

    iget-object v0, p0, LL/n;->a:Landroid/util/Size;

    if-eqz v0, :cond_1

    iget-object v1, p0, LL/x;->f:Landroid/graphics/SurfaceTexture;

    if-eqz v1, :cond_1

    iget-object v2, p0, LL/x;->h:Lx/V;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget-object v2, p0, LL/n;->a:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    new-instance v5, Landroid/view/Surface;

    iget-object v0, p0, LL/x;->f:Landroid/graphics/SurfaceTexture;

    invoke-direct {v5, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object v7, p0, LL/x;->h:Lx/V;

    new-instance v0, LH/h;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1, v5}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    iput-object v0, p0, LL/x;->g:LI1/l;

    new-instance v1, LL/v;

    const/4 v8, 0x0

    move-object v3, v1

    move-object v4, p0

    move-object v6, v0

    invoke-direct/range {v3 .. v8}, LL/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v2, p0, LL/x;->e:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v2

    iget-object v0, v0, LI1/l;->J:LI1/k;

    invoke-virtual {v0, v1, v2}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, LL/n;->d:Z

    invoke-virtual {p0}, LL/n;->f()V

    :cond_1
    :goto_0
    return-void
.end method
