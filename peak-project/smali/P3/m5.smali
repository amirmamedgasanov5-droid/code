.class public abstract LP3/m5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lx2/k;LE0/i;LD0/g;Lv0/r;I)V
    .locals 7

    const v0, -0x5e232270

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v1, p4, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p4, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v0, v0, 0x93

    const/16 v1, 0x92

    if-ne v0, v1, :cond_7

    invoke-virtual {p3}, Lv0/r;->D()Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p3}, Lv0/r;->U()V

    goto :goto_5

    :cond_7
    :goto_4
    sget-object v0, Lt2/a;->a:Lv0/B;

    invoke-virtual {v0, p0}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v0

    sget-object v1, Lq2/a;->a:Lv0/o0;

    invoke-virtual {v1, p0}, Lv0/o0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v1

    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalSavedStateRegistryOwner()Lv0/o0;

    move-result-object v2

    invoke-virtual {v2, p0}, Lv0/o0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Lq/u0;

    move-result-object v0

    new-instance v1, LH1/r;

    const/4 v2, 0x6

    invoke-direct {v1, p1, v2, p2}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v2, -0x3279f30

    invoke-static {v2, v1, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/16 v2, 0x38

    invoke-static {v0, v1, p3, v2}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_8

    new-instance v6, LG1/p;

    const/4 v5, 0x4

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LG1/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final b(LE0/i;LD0/g;Lv0/r;I)V
    .locals 7

    const v0, 0x483b17a9

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    if-ne v1, v2, :cond_5

    invoke-virtual {p2}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p2}, Lv0/r;->U()V

    goto :goto_6

    :cond_5
    :goto_3
    const v1, 0x671a9c9b

    invoke-virtual {p2, v1}, Lv0/r;->a0(I)V

    invoke-static {p2}, Lt2/a;->a(Lv0/r;)Landroidx/lifecycle/d0;

    move-result-object v1

    if-eqz v1, :cond_9

    instance-of v2, v1, Landroidx/lifecycle/k;

    if-eqz v2, :cond_6

    move-object v3, v1

    check-cast v3, Landroidx/lifecycle/k;

    invoke-interface {v3}, Landroidx/lifecycle/k;->a()Ls2/c;

    move-result-object v3

    goto :goto_4

    :cond_6
    sget-object v3, Ls2/a;->b:Ls2/a;

    :goto_4
    const-class v4, Ly2/a;

    invoke-static {v4}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v4

    const/4 v5, 0x6

    if-eqz v2, :cond_7

    invoke-interface {v1}, Landroidx/lifecycle/d0;->f()Landroidx/lifecycle/c0;

    move-result-object v2

    check-cast v1, Landroidx/lifecycle/k;

    invoke-interface {v1}, Landroidx/lifecycle/k;->h()Landroidx/lifecycle/Y;

    move-result-object v1

    const-string v6, "store"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "factory"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "extras"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Landroidx/lifecycle/b0;

    invoke-direct {v6, v2, v1, v3}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;Ls2/b;)V

    goto :goto_5

    :cond_7
    const/4 v2, 0x0

    invoke-static {v1, v2, v5}, Lj4/a;->b(Landroidx/lifecycle/d0;Landroidx/lifecycle/P;I)Landroidx/lifecycle/b0;

    move-result-object v6

    :goto_5
    invoke-virtual {v6, v4}, Landroidx/lifecycle/b0;->a(Lkotlin/jvm/internal/e;)Landroidx/lifecycle/W;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Lv0/r;->p(Z)V

    check-cast v1, Ly2/a;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v1, Ly2/a;->d:Ljava/lang/ref/WeakReference;

    and-int/lit8 v2, v0, 0x70

    shl-int/2addr v0, v5

    and-int/lit16 v0, v0, 0x380

    or-int/2addr v0, v2

    iget-object v1, v1, Ly2/a;->c:Ljava/util/UUID;

    invoke-virtual {p0, v1, p1, p2, v0}, LE0/i;->a(Ljava/lang/Object;LD0/g;Lv0/r;I)V

    :goto_6
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_8

    new-instance v0, Lh1/M;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, p3, v1}, Lh1/M;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No ViewModelStoreOwner was provided via LocalViewModelStoreOwner"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
