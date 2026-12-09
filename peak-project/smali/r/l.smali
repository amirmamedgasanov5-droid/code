.class public final Lr/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr4/h;
.implements LO0/v;
.implements Lt3/j;


# instance fields
.field public final I:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lr/l;->I:Ljava/lang/Object;

    return-void

    .line 5
    :pswitch_0
    sget-object p1, Lt/k;->a:Lq/p;

    const-class v0, Lt/m;

    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    .line 6
    check-cast p1, Lt/m;

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lr/l;->I:Ljava/lang/Object;

    return-void

    .line 9
    :pswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    sget-object p1, Lt/k;->a:Lq/p;

    const-class v0, Lt/C;

    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    .line 11
    check-cast p1, Lt/C;

    iput-object p1, p0, Lr/l;->I:Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Landroid/hardware/camera2/CameraCaptureSession;Landroid/os/Handler;)V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 14
    new-instance p2, Lr/m;

    const/4 v0, 0x0

    .line 15
    invoke-direct {p2, p1, v0}, Lk/t;-><init>(Landroid/hardware/camera2/CameraCaptureSession;Lr/n;)V

    .line 16
    iput-object p2, p0, Lr/l;->I:Ljava/lang/Object;

    goto :goto_0

    .line 17
    :cond_0
    new-instance v0, Lk/t;

    new-instance v1, Lr/n;

    invoke-direct {v1, p2}, Lr/n;-><init>(Landroid/os/Handler;)V

    invoke-direct {v0, p1, v1}, Lk/t;-><init>(Landroid/hardware/camera2/CameraCaptureSession;Lr/n;)V

    .line 18
    iput-object v0, p0, Lr/l;->I:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/hardware/camera2/CameraDevice;Landroid/os/Handler;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 21
    new-instance p2, Lr/t;

    .line 22
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    .line 23
    invoke-direct {p2, p1, v0}, La2/g;-><init>(Landroid/hardware/camera2/CameraDevice;Lr/n;)V

    .line 24
    iput-object p2, p0, Lr/l;->I:Ljava/lang/Object;

    goto :goto_0

    .line 25
    :cond_0
    new-instance v0, Lr/s;

    new-instance v1, Lr/n;

    invoke-direct {v1, p2}, Lr/n;-><init>(Landroid/os/Handler;)V

    .line 26
    invoke-direct {v0, p1, v1}, La2/g;-><init>(Landroid/hardware/camera2/CameraDevice;Lr/n;)V

    .line 27
    iput-object v0, p0, Lr/l;->I:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lr/l;->I:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lq/p;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, LC/f;

    invoke-direct {v0, p1}, LC/f;-><init>(Lq/p;)V

    iput-object v0, p0, Lr/l;->I:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lz3/g;Lz3/a;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lr/l;->I:Ljava/lang/Object;

    return-void
.end method

.method public static b(Ly/c;)LH/c;
    .locals 13

    iget-object v0, p0, Ly/c;->a:LH/c;

    iget-object v1, v0, LH/c;->a:Ljava/lang/Object;

    check-cast v1, Lx/B;

    iget-object v2, v0, LH/c;->e:Landroid/graphics/Rect;

    :try_start_0
    iget p0, p0, Ly/c;->b:I

    iget v3, v0, LH/c;->f:I

    invoke-static {v1, v2, p0, v3}, LO3/I;->a(Lx/B;Landroid/graphics/Rect;II)[B

    move-result-object v5
    :try_end_0
    .catch LG/a; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    new-instance v6, LA/h;

    new-instance v1, Ll2/f;

    invoke-direct {v1, p0}, Ll2/f;-><init>(Ljava/io/ByteArrayInputStream;)V

    invoke-direct {v6, v1}, LA/h;-><init>(Ll2/f;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    new-instance v8, Landroid/util/Size;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-direct {v8, p0, v1}, Landroid/util/Size;-><init>(II)V

    new-instance v9, Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/4 v3, 0x0

    invoke-direct {v9, v3, v3, p0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p0, v0, LH/c;->g:Landroid/graphics/Matrix;

    sget-object v1, LA/r;->a:Landroid/graphics/RectF;

    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11, p0}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    iget p0, v2, Landroid/graphics/Rect;->left:I

    neg-int p0, p0

    int-to-float p0, p0

    iget v1, v2, Landroid/graphics/Rect;->top:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v11, p0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    new-instance p0, LH/c;

    iget v10, v0, LH/c;->f:I

    iget-object v12, v0, LH/c;->h:Lz/m;

    const/16 v7, 0x100

    move-object v4, p0

    invoke-direct/range {v4 .. v12}, LH/c;-><init>(Ljava/lang/Object;LA/h;ILandroid/util/Size;Landroid/graphics/Rect;ILandroid/graphics/Matrix;Lz/m;)V

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Lx/z;

    const-string v1, "Failed to extract Exif from YUV-generated JPEG"

    invoke-direct {v0, v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p0

    new-instance v0, Lx/z;

    const-string v1, "Failed to encode the image to JPEG."

    invoke-direct {v0, v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public a(Ly/c;)LH/c;
    .locals 11

    iget-object p1, p1, Ly/c;->a:LH/c;

    iget-object v0, p1, LH/c;->a:Ljava/lang/Object;

    check-cast v0, Lx/B;

    iget-object v1, p0, Lr/l;->I:Ljava/lang/Object;

    check-cast v1, LC/f;

    iget-object v1, v1, LC/f;->J:Ljava/lang/Object;

    check-cast v1, LE/d;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-interface {v0}, Lx/B;->e()[Lq/p;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lq/p;->C()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    new-array v1, v1, [B

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :goto_0
    move-object v3, v1

    goto :goto_5

    :cond_0
    invoke-interface {v0}, Lx/B;->e()[Lq/p;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lq/p;->C()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v1

    new-array v3, v1, [B

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v4, 0x2

    move v5, v4

    :goto_1
    add-int/lit8 v6, v5, 0x4

    const/4 v7, -0x1

    if-gt v6, v1, :cond_3

    aget-byte v6, v3, v5

    if-eq v6, v7, :cond_1

    goto :goto_2

    :cond_1
    if-ne v6, v7, :cond_2

    add-int/lit8 v6, v5, 0x1

    aget-byte v6, v3, v6

    const/16 v7, -0x26

    if-ne v6, v7, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v6, v5, 0x2

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v5, 0x3

    aget-byte v7, v3, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    add-int/2addr v6, v4

    add-int/2addr v5, v6

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v2, v4, 0x1

    if-le v2, v1, :cond_4

    move v2, v7

    goto :goto_3

    :cond_4
    aget-byte v5, v3, v4

    if-ne v5, v7, :cond_6

    aget-byte v5, v3, v2

    const/16 v6, -0x28

    if-ne v5, v6, :cond_6

    move v2, v4

    :goto_3
    if-eq v2, v7, :cond_5

    :goto_4
    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-static {v3, v2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    :cond_5
    move-object v1, v3

    goto :goto_0

    :goto_5
    iget-object v4, p1, LH/c;->b:LA/h;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, LH/c;

    iget-object v6, p1, LH/c;->d:Landroid/util/Size;

    iget-object v9, p1, LH/c;->g:Landroid/graphics/Matrix;

    iget-object v10, p1, LH/c;->h:Lz/m;

    const/16 v5, 0x100

    iget-object v7, p1, LH/c;->e:Landroid/graphics/Rect;

    iget v8, p1, LH/c;->f:I

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, LH/c;-><init>(Ljava/lang/Object;LA/h;ILandroid/util/Size;Landroid/graphics/Rect;ILandroid/graphics/Matrix;Lz/m;)V

    return-object v0

    :cond_6
    move v4, v2

    goto :goto_2
.end method

.method public c(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/RuntimeShader;
    .locals 2

    iget-object v0, p0, Lr/l;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {p2}, Lo0/i;->a(Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-static {v1}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object p1

    return-object p1
.end method

.method public k(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    check-cast p1, Lz3/h;

    check-cast p2, LT3/e;

    new-instance v0, Lz3/f;

    invoke-direct {v0, p2}, Lz3/f;-><init>(LT3/e;)V

    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->q()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lz3/e;

    iget-object p2, p0, Lr/l;->I:Ljava/lang/Object;

    check-cast p2, Lz3/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    iget-object v2, p1, LJ3/a;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-static {v1, v0}, LK3/a;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x0

    invoke-virtual {p2, v1, v0}, Lz3/a;->writeToParcel(Landroid/os/Parcel;I)V

    const/4 p2, 0x0

    invoke-virtual {v1, p2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    const/4 p2, 0x2

    invoke-virtual {p1, v1, p2}, LJ3/a;->c(Landroid/os/Parcel;I)V

    return-void
.end method

.method public p()J
    .locals 2

    iget-object v0, p0, Lr/l;->I:Ljava/lang/Object;

    check-cast v0, Ls0/y;

    iget-wide v0, v0, Ls0/y;->c:J

    return-wide v0
.end method
