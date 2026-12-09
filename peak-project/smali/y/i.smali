.class public final Ly/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/concurrent/Executor;

.field public b:Ly/d;

.field public c:Lj4/a;

.field public d:Lr/l;

.field public e:Li4/b;

.field public f:Lj4/a;

.field public g:Li4/b;

.field public h:Lg4/a;

.field public final i:Lq/p;

.field public final j:Z


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;)V
    .locals 2

    sget-object v0, LE/b;->a:Lq/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-class v1, LE/f;

    invoke-virtual {v0, v1}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v1, LB/k;

    invoke-direct {v1, p1}, LB/k;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object v1, p0, Ly/i;->a:Ljava/util/concurrent/Executor;

    goto :goto_0

    :cond_0
    iput-object p1, p0, Ly/i;->a:Ljava/util/concurrent/Executor;

    :goto_0
    iput-object v0, p0, Ly/i;->i:Lq/p;

    const-class p1, LE/d;

    invoke-virtual {v0, p1}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p1

    iput-boolean p1, p0, Ly/i;->j:Z

    return-void
.end method


# virtual methods
.method public final a(Ly/e;)Lx/B;
    .locals 13

    iget-object v0, p1, Ly/e;->a:Ly/j;

    iget-object v1, p0, Ly/i;->c:Lj4/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p1, Ly/e;->b:Lx/B;

    invoke-interface {v3}, Lx/B;->w()I

    move-result v1

    const/4 v2, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x100

    if-ne v1, v12, :cond_0

    :try_start_0
    sget-object v1, LA/h;->b:LA/g;

    invoke-interface {v3}, Lx/B;->e()[Lq/p;

    move-result-object v1

    aget-object v1, v1, v11

    invoke-virtual {v1}, Lq/p;->C()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v2

    new-array v2, v2, [B

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    new-instance v2, LA/h;

    new-instance v4, Ll2/f;

    invoke-direct {v4, v1}, Ll2/f;-><init>(Ljava/io/ByteArrayInputStream;)V

    invoke-direct {v2, v4}, LA/h;-><init>(Ll2/f;)V

    invoke-interface {v3}, Lx/B;->e()[Lq/p;

    move-result-object v1

    aget-object v1, v1, v11

    invoke-virtual {v1}, Lq/p;->C()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    move-object v4, v2

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Lx/z;

    const-string v1, "Failed to extract EXIF data."

    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :goto_0
    sget-object v1, LE/b;->a:Lq/p;

    const-class v2, LE/c;

    invoke-virtual {v1, v2}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v1

    check-cast v1, LE/c;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    sget-object v1, Lz/x;->i:Lz/c;

    move v2, v11

    :cond_1
    iget-object p1, p1, Ly/e;->a:Ly/j;

    if-eqz v2, :cond_3

    invoke-interface {v3}, Lx/B;->w()I

    move-result v1

    if-ne v1, v12, :cond_3

    const-string v1, "JPEG image must have exif."

    invoke-static {v4, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/util/Size;

    invoke-interface {v3}, Lx/B;->a()I

    move-result v2

    invoke-interface {v3}, Lx/B;->b()I

    move-result v5

    invoke-direct {v1, v2, v5}, Landroid/util/Size;-><init>(II)V

    iget v2, p1, Ly/j;->b:I

    invoke-virtual {v4}, LA/h;->a()I

    move-result v5

    sub-int/2addr v2, v5

    rem-int/lit16 v5, v2, 0x168

    add-int/lit16 v5, v5, 0x168

    rem-int/lit16 v5, v5, 0x168

    invoke-static {v5}, LA/r;->b(I)Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/util/Size;-><init>(II)V

    move-object v6, v5

    goto :goto_1

    :cond_2
    move-object v6, v1

    :goto_1
    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v8, 0x0

    invoke-direct {v5, v8, v8, v7, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v9

    int-to-float v9, v9

    invoke-direct {v1, v8, v8, v7, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v5, v1, v2, v11}, LA/r;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;IZ)Landroid/graphics/Matrix;

    move-result-object v1

    new-instance v2, Landroid/graphics/RectF;

    iget-object v5, p1, Ly/j;->a:Landroid/graphics/Rect;

    invoke-direct {v2, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    invoke-virtual {v2}, Landroid/graphics/RectF;->sort()V

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2, v7}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    invoke-virtual {v4}, LA/h;->a()I

    move-result v8

    new-instance v9, Landroid/graphics/Matrix;

    iget-object p1, p1, Ly/j;->d:Landroid/graphics/Matrix;

    invoke-direct {v9, p1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    invoke-virtual {v9, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    invoke-interface {v3}, Lx/B;->j()Lx/A;

    move-result-object p1

    check-cast p1, LD/b;

    iget-object v10, p1, LD/b;->a:Lz/m;

    invoke-interface {v3}, Lx/B;->w()I

    new-instance p1, LH/c;

    invoke-interface {v3}, Lx/B;->w()I

    move-result v5

    move-object v2, p1

    invoke-direct/range {v2 .. v10}, LH/c;-><init>(Ljava/lang/Object;LA/h;ILandroid/util/Size;Landroid/graphics/Rect;ILandroid/graphics/Matrix;Lz/m;)V

    goto :goto_2

    :cond_3
    iget-object v7, p1, Ly/j;->a:Landroid/graphics/Rect;

    invoke-interface {v3}, Lx/B;->j()Lx/A;

    move-result-object v1

    check-cast v1, LD/b;

    iget-object v10, v1, LD/b;->a:Lz/m;

    iget-object v9, p1, Ly/j;->d:Landroid/graphics/Matrix;

    new-instance v6, Landroid/util/Size;

    invoke-interface {v3}, Lx/B;->a()I

    move-result v1

    invoke-interface {v3}, Lx/B;->b()I

    move-result v2

    invoke-direct {v6, v1, v2}, Landroid/util/Size;-><init>(II)V

    invoke-interface {v3}, Lx/B;->w()I

    move-result v1

    if-ne v1, v12, :cond_4

    const-string v1, "JPEG image must have Exif."

    invoke-static {v4, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4
    new-instance v1, LH/c;

    invoke-interface {v3}, Lx/B;->w()I

    move-result v5

    iget v8, p1, Ly/j;->b:I

    move-object v2, v1

    invoke-direct/range {v2 .. v10}, LH/c;-><init>(Ljava/lang/Object;LA/h;ILandroid/util/Size;Landroid/graphics/Rect;ILandroid/graphics/Matrix;Lz/m;)V

    move-object p1, v1

    :goto_2
    iget v1, p1, LH/c;->c:I

    const/16 v2, 0x23

    if-eq v1, v2, :cond_5

    iget-boolean v1, p0, Ly/i;->j:Z

    if-eqz v1, :cond_8

    :cond_5
    iget-object v1, p0, Ly/i;->b:Ly/d;

    iget v1, v1, Ly/d;->c:I

    if-ne v1, v12, :cond_8

    iget-object v1, p0, Ly/i;->d:Lr/l;

    iget v0, v0, Ly/j;->c:I

    new-instance v3, Ly/c;

    invoke-direct {v3, p1, v0}, Ly/c;-><init>(LH/c;I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "Unexpected format: "

    :try_start_1
    iget v4, p1, LH/c;->c:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v5, p1, LH/c;->a:Ljava/lang/Object;

    if-eq v4, v2, :cond_7

    if-ne v4, v12, :cond_6

    :try_start_2
    invoke-virtual {v1, v3}, Lr/l;->a(Ly/c;)LH/c;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_3
    check-cast v5, Lx/B;

    invoke-interface {v5}, Ljava/lang/AutoCloseable;->close()V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_6
    :try_start_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-static {v3}, Lr/l;->b(Ly/c;)LH/c;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :goto_4
    iget-object v0, p0, Ly/i;->h:Lg4/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lx/L;

    iget-object v1, p1, LH/c;->d:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p1, LH/c;->d:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v1, v2, v12, v3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v1

    new-instance v2, LT3/h;

    invoke-direct {v2, v1}, LT3/h;-><init>(Landroid/media/ImageReader;)V

    invoke-direct {v0, v2}, Lx/L;-><init>(Lz/I;)V

    iget-object v1, p1, LH/c;->a:Ljava/lang/Object;

    check-cast v1, [B

    invoke-static {v0, v1}, Landroidx/camera/core/ImageProcessingUtil;->a(Lx/L;[B)Lx/B;

    move-result-object v3

    invoke-virtual {v0}, Lx/L;->h()V

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, p1, LH/c;->b:LA/h;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v9, p1, LH/c;->g:Landroid/graphics/Matrix;

    new-instance v6, Landroid/util/Size;

    move-object v0, v3

    check-cast v0, Lx/v;

    invoke-virtual {v0}, Lx/v;->a()I

    move-result v1

    invoke-virtual {v0}, Lx/v;->b()I

    move-result v2

    invoke-direct {v6, v1, v2}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v0}, Lx/v;->w()I

    new-instance v1, LH/c;

    invoke-virtual {v0}, Lx/v;->w()I

    move-result v5

    iget-object v7, p1, LH/c;->e:Landroid/graphics/Rect;

    iget v8, p1, LH/c;->f:I

    iget-object v10, p1, LH/c;->h:Lz/m;

    move-object v2, v1

    invoke-direct/range {v2 .. v10}, LH/c;-><init>(Ljava/lang/Object;LA/h;ILandroid/util/Size;Landroid/graphics/Rect;ILandroid/graphics/Matrix;Lz/m;)V

    move-object p1, v1

    goto :goto_6

    :goto_5
    iget-object p1, p1, LH/c;->a:Ljava/lang/Object;

    check-cast p1, Lx/B;

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    throw v0

    :cond_8
    :goto_6
    iget-object v0, p0, Ly/i;->g:Li4/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, LH/c;->a:Ljava/lang/Object;

    check-cast v0, Lx/B;

    invoke-interface {v0}, Lx/B;->j()Lx/A;

    move-result-object v1

    invoke-interface {v1}, Lx/A;->b()Lz/d0;

    move-result-object v3

    invoke-interface {v0}, Lx/B;->j()Lx/A;

    move-result-object v1

    invoke-interface {v1}, Lx/A;->c()J

    move-result-wide v4

    new-instance v1, Lx/f;

    iget v6, p1, LH/c;->f:I

    iget-object v7, p1, LH/c;->g:Landroid/graphics/Matrix;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lx/f;-><init>(Lz/d0;JILandroid/graphics/Matrix;)V

    new-instance v2, Lx/M;

    iget-object v3, p1, LH/c;->d:Landroid/util/Size;

    invoke-direct {v2, v0, v3, v1}, Lx/M;-><init>(Lx/B;Landroid/util/Size;Lx/A;)V

    iget-object p1, p1, LH/c;->e:Landroid/graphics/Rect;

    if-eqz p1, :cond_9

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iget p1, v2, Lx/M;->N:I

    iget v1, v2, Lx/M;->O:I

    invoke-virtual {v0, v11, v11, p1, v1}, Landroid/graphics/Rect;->intersect(IIII)Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {v0}, Landroid/graphics/Rect;->setEmpty()V

    :cond_9
    iget-object p1, v2, Lx/M;->L:Ljava/lang/Object;

    monitor-enter p1

    :try_start_4
    monitor-exit p1

    return-object v2

    :catchall_1
    move-exception v0

    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method
