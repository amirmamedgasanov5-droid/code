.class public Lq/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq/w0;
.implements LO0/v;
.implements Lz/T;
.implements Lz/f0;
.implements Lz2/b;


# instance fields
.field public final I:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    .line 6
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object p1, Lt/k;->a:Lq/p;

    const-class v0, Lt/o;

    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    .line 8
    check-cast p1, Lt/o;

    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    return-void

    .line 9
    :pswitch_1
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p1

    invoke-direct {p0, p1}, Lq/p;-><init>(Lz/N;)V

    return-void

    .line 10
    :pswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_0

    .line 12
    new-instance p1, Li4/b;

    const/16 v0, 0x14

    .line 13
    invoke-direct {p1, v0}, Li4/b;-><init>(I)V

    goto :goto_0

    .line 14
    :cond_0
    new-instance p1, Lj4/a;

    const/16 v0, 0x14

    .line 15
    invoke-direct {p1, v0}, Lj4/a;-><init>(I)V

    .line 16
    :goto_0
    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    return-void

    .line 17
    :pswitch_3
    sget-object p1, Lt/k;->a:Lq/p;

    const-class v0, Lt/m;

    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    .line 18
    check-cast p1, Lt/m;

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ly/l;)V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p2, p0, Lq/p;->I:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lq/p;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-class v0, Lt/a;

    invoke-virtual {p1, v0}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object p1

    check-cast p1, Lt/a;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    goto :goto_0

    .line 24
    :cond_0
    iget-object p1, p1, Lt/a;->a:Landroid/util/Range;

    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public constructor <init>(Lz/N;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lq/p;->I:Ljava/lang/Object;

    .line 27
    sget-object v0, LD/l;->c:Lz/c;

    const/4 v1, 0x0

    .line 28
    :try_start_0
    invoke-virtual {p1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p1, v1

    .line 29
    :goto_0
    check-cast p1, Ljava/lang/Class;

    .line 30
    const-class v0, Lx/y;

    if-eqz p1, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid target class configuration for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 32
    :cond_1
    :goto_1
    sget-object p1, LD/l;->c:Lz/c;

    iget-object v2, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v2, Lz/N;

    invoke-virtual {v2, p1, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    .line 33
    sget-object p1, LD/l;->b:Lz/c;

    .line 34
    :try_start_1
    invoke-virtual {v2, p1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-nez v1, :cond_2

    .line 35
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 36
    sget-object v0, LD/l;->b:Lz/c;

    iget-object v1, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v1, Lz/N;

    invoke-virtual {v1, v0, p1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public A(Ljava/lang/Class;)Z
    .locals 2

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/S;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public B(Ljava/lang/Class;)Lz/S;
    .locals 3

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/S;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public C()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Landroid/media/Image$Plane;

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public D()I
    .locals 1

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Landroid/media/Image$Plane;

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v0

    return v0
.end method

.method public E()I
    .locals 1

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Landroid/media/Image$Plane;

    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v0

    return v0
.end method

.method public e(Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    return-void
.end method

.method public j(Lp/a;)V
    .locals 0

    return-void
.end method

.method public m(ILjava/io/Serializable;)V
    .locals 3

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const-string v0, ""

    goto :goto_0

    :pswitch_1
    const-string v0, "RESULT_DELETE_SKIP_FILE_SUCCESS"

    goto :goto_0

    :pswitch_2
    const-string v0, "RESULT_INSTALL_SKIP_FILE_SUCCESS"

    goto :goto_0

    :pswitch_3
    const-string v0, "RESULT_PARSE_EXCEPTION"

    goto :goto_0

    :pswitch_4
    const-string v0, "RESULT_IO_EXCEPTION"

    goto :goto_0

    :pswitch_5
    const-string v0, "RESULT_BASELINE_PROFILE_NOT_FOUND"

    goto :goto_0

    :pswitch_6
    const-string v0, "RESULT_DESIRED_FORMAT_UNSUPPORTED"

    goto :goto_0

    :pswitch_7
    const-string v0, "RESULT_NOT_WRITABLE"

    goto :goto_0

    :pswitch_8
    const-string v0, "RESULT_UNSUPPORTED_ART_VERSION"

    goto :goto_0

    :pswitch_9
    const-string v0, "RESULT_ALREADY_INSTALLED"

    goto :goto_0

    :pswitch_a
    const-string v0, "RESULT_INSTALL_SUCCESS"

    :goto_0
    const/4 v1, 0x6

    const-string v2, "ProfileInstaller"

    if-eq p1, v1, :cond_0

    const/4 v1, 0x7

    if-eq p1, v1, :cond_0

    const/16 v1, 0x8

    if-eq p1, v1, :cond_0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_0
    check-cast p2, Ljava/lang/Throwable;

    invoke-static {v2, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    iget-object p2, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast p2, Landroidx/profileinstaller/ProfileInstallReceiver;

    invoke-virtual {p2, p1}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public n()Lz/M;
    .locals 1

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lz/N;

    return-object v0
.end method

.method public o()V
    .locals 2

    const-string v0, "ProfileInstaller"

    const-string v1, "DIAGNOSTIC_PROFILE_IS_COMPRESSED"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public p()J
    .locals 6

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Ls0/o;

    iget-object v1, v0, Ls0/o;->b0:LO0/v;

    invoke-interface {v1}, LO0/v;->p()J

    move-result-wide v1

    const-wide/16 v3, 0x10

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Ls0/x;->b:Lv0/B;

    invoke-static {v0, v1}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls0/v;

    if-eqz v1, :cond_1

    iget-wide v1, v1, Ls0/v;->a:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    sget-object v1, Ls0/m;->a:Lv0/B;

    invoke-static {v0, v1}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v1, v0, LO0/u;->a:J

    :goto_0
    return-wide v1
.end method

.method public r()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public s()Lz/g0;
    .locals 2

    new-instance v0, Lz/E;

    iget-object v1, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v1, Lz/N;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v0, v1}, Lz/E;-><init>(Lz/P;)V

    return-object v0
.end method

.method public t()Lz/A;
    .locals 1

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lz/A;

    return-object v0
.end method

.method public u()Landroid/graphics/Rect;
    .locals 2

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public w()F
    .locals 3

    iget-object v0, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_AVAILABLE_MAX_DIGITAL_ZOOM:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpg-float v2, v2, v1

    if-gez v2, :cond_1

    return v1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public x()V
    .locals 0

    return-void
.end method

.method public z()Lx/y;
    .locals 5

    sget-object v0, Lz/E;->M:Lz/c;

    iget-object v1, p0, Lq/p;->I:Ljava/lang/Object;

    check-cast v1, Lz/N;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v0, v2

    :goto_0
    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    sget-object v3, Lz/F;->m:Lz/c;

    invoke-virtual {v1, v3, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    sget-object v0, Lz/F;->m:Lz/c;

    const/16 v3, 0x100

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :goto_1
    new-instance v0, Lz/E;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v3

    invoke-direct {v0, v3}, Lz/E;-><init>(Lz/P;)V

    invoke-static {v0}, Lz/G;->q(Lz/G;)V

    new-instance v3, Lx/y;

    invoke-direct {v3, v0}, Lx/y;-><init>(Lz/E;)V

    sget-object v0, Lz/G;->s:Lz/c;

    :try_start_1
    invoke-virtual {v1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    check-cast v2, Landroid/util/Size;

    if-eqz v2, :cond_1

    new-instance v0, Landroid/util/Rational;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-direct {v0, v4, v2}, Landroid/util/Rational;-><init>(II)V

    iput-object v0, v3, Lx/y;->q:Landroid/util/Rational;

    :cond_1
    sget-object v0, LD/i;->a:Lz/c;

    invoke-static {}, LO3/m;->b()LB/h;

    move-result-object v2

    :try_start_2
    invoke-virtual {v1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    check-cast v2, Ljava/util/concurrent/Executor;

    const-string v0, "The IO executor can\'t be null"

    invoke-static {v2, v0}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lz/E;->K:Lz/c;

    iget-object v2, v1, Lz/P;->I:Ljava/util/TreeMap;

    invoke-virtual {v2, v0}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The flash mode is not allowed to set: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_2
    return-object v3
.end method
