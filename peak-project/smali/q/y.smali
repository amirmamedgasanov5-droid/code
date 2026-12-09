.class public Lq/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lq/y;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lq/y;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq/y;->a:Lq/y;

    return-void
.end method


# virtual methods
.method public a(Lz/E;Lz/w;)V
    .locals 13

    sget-object v0, Lz/g0;->z:Lz/c;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/x;

    sget-object v1, Lz/P;->K:Lz/P;

    sget-object v2, Lz/x;->i:Lz/c;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v3

    sget-object v8, Lz/f;->e:Landroid/util/Range;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lz/O;->a()Lz/O;

    move-result-object v5

    new-instance v6, Lz/x;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v3}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v2

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v3, Lz/d0;->b:Lz/d0;

    new-instance v3, Landroid/util/ArrayMap;

    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    iget-object v4, v5, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v4, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v3, v10, v11}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance v11, Lz/d0;

    invoke-direct {v11, v3}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    const/4 v3, -0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v4, v6

    move-object v5, v7

    move-object v6, v2

    move v7, v3

    invoke-direct/range {v4 .. v12}, Lz/x;-><init>(Ljava/util/ArrayList;Lz/P;ILandroid/util/Range;Ljava/util/ArrayList;ZLz/d0;Lz/m;)V

    if-eqz v0, :cond_1

    iget-object v1, v0, Lz/x;->e:Ljava/util/List;

    invoke-virtual {p2, v1}, Lz/w;->a(Ljava/util/Collection;)V

    iget-object v1, v0, Lz/x;->b:Lz/P;

    iget v3, v0, Lz/x;->c:I

    :cond_1
    invoke-static {v1}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object v0

    iput-object v0, p2, Lz/w;->b:Lz/N;

    new-instance v0, Lp/b;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lp/b;->J:Lz/c;

    invoke-interface {p1, v1, v0}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p2, Lz/w;->c:I

    new-instance v0, Lq/x;

    invoke-direct {v0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    sget-object v1, Lp/b;->N:Lz/c;

    invoke-interface {p1, v1, v0}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    new-instance v1, Lq/T;

    invoke-direct {v1, v0}, Lq/T;-><init>(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V

    invoke-virtual {p2, v1}, Lz/w;->b(Lz/i;)V

    invoke-static {p1}, LJ/c;->a(Lz/A;)LJ/c;

    move-result-object p1

    new-instance v0, Lq/p;

    iget-object p1, p1, LJ/c;->J:Lz/N;

    invoke-static {p1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p1

    invoke-direct {v0, p1}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Lz/w;->c(Lz/A;)V

    return-void
.end method
