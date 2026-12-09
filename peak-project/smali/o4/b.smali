.class public final Lo4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lo4/d;


# instance fields
.field public a:Z

.field public b:Z

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lp4/a;LP3/V7;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo4/b;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo4/b;->d:Ljava/lang/Object;

    iput-object p3, p0, Lo4/b;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lq/p;)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lo4/b;->c:Ljava/lang/Object;

    .line 4
    new-instance v0, Lq/w;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lq/w;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lo4/b;->f:Ljava/lang/Object;

    .line 5
    const-class v0, Lt/h;

    invoke-virtual {p1, v0}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p1

    iput-boolean p1, p0, Lo4/b;->a:Z

    if-eqz p1, :cond_0

    .line 6
    new-instance p1, LC/e;

    const/16 v0, 0x14

    invoke-direct {p1, v0, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    iput-object p1, p0, Lo4/b;->d:Ljava/lang/Object;

    goto :goto_0

    .line 7
    :cond_0
    sget-object p1, LC/j;->K:LC/j;

    .line 8
    iput-object p1, p0, Lo4/b;->d:Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public static d(Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;Ljava/util/ArrayList;LC/e;)LC/d;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq/q0;

    invoke-virtual {v1}, Lq/q0;->k()LW3/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p3, LC/l;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {p3, v1, v2, v0}, LC/l;-><init>(Ljava/util/ArrayList;ZLB/a;)V

    invoke-static {p3}, LC/d;->b(LW3/a;)LC/d;

    move-result-object p3

    new-instance v0, Lq/p0;

    invoke-direct {v0, p4, p0, p1, p2}, Lq/p0;-><init>(LC/e;Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p0

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p3, v0, p0}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 17

    move-object/from16 v1, p0

    const/4 v0, 0x3

    iget-object v2, v1, Lo4/b;->e:Ljava/lang/Object;

    check-cast v2, LP3/V7;

    iget-object v3, v1, Lo4/b;->c:Ljava/lang/Object;

    check-cast v3, Landroid/content/Context;

    iget-object v4, v1, Lo4/b;->d:Ljava/lang/Object;

    check-cast v4, Lp4/a;

    iget-object v5, v1, Lo4/b;->f:Ljava/lang/Object;

    check-cast v5, LP3/a8;

    if-eqz v5, :cond_0

    return-void

    :cond_0
    const/4 v5, 0x1

    :try_start_0
    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v6
    :try_end_0
    .catch LE3/b; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "com.google.mlkit.vision.text.aidls.ITextRecognizerCreator"

    const/4 v8, 0x0

    const-string v9, "com.google.mlkit.dynamite.text.latin"

    const-string v10, "com.google.android.gms.vision.ocr"

    const-string v11, "DecoupledTextDelegate"

    if-eqz v6, :cond_4

    :try_start_1
    const-string v6, "Start loading thick OCR module."

    invoke-static {v11, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v6, LE3/f;->c:Lg4/a;

    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v11

    if-eq v5, v11, :cond_1

    move-object v9, v10

    :cond_1
    invoke-static {v3, v6, v9}, LE3/f;->c(Landroid/content/Context;LE3/e;Ljava/lang/String;)LE3/f;

    move-result-object v6

    const-string v9, "com.google.mlkit.vision.text.bundled.common.BundledTextRecognizerCreator"

    invoke-virtual {v6, v9}, LE3/f;->b(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v6

    sget v9, LP3/c8;->b:I

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {v6, v7}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v8

    instance-of v9, v8, LP3/d8;

    if-eqz v9, :cond_3

    check-cast v8, LP3/d8;

    goto :goto_0

    :cond_3
    new-instance v8, LP3/b8;

    invoke-direct {v8, v6, v7, v0}, LJ3/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    :goto_0
    new-instance v0, LD3/b;

    invoke-direct {v0, v3}, LD3/b;-><init>(Ljava/lang/Object;)V

    new-instance v6, LP3/i8;

    iget-object v10, v4, Lp4/a;->b:Ljava/lang/String;

    const-string v11, "optional-module-text-latin"

    const-string v15, "en"

    const/4 v13, 0x1

    const/16 v16, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x1

    move-object v9, v6

    invoke-direct/range {v9 .. v16}, LP3/i8;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)V

    check-cast v8, LP3/b8;

    invoke-virtual {v8, v0, v6}, LP3/b8;->m(LD3/b;LP3/i8;)LP3/a8;

    move-result-object v0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_4

    :cond_4
    const-string v6, "Start loading thin OCR module."

    invoke-static {v11, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v6, LE3/f;->b:LN3/v;

    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v11

    if-eq v5, v11, :cond_5

    move-object v9, v10

    :cond_5
    invoke-static {v3, v6, v9}, LE3/f;->c(Landroid/content/Context;LE3/e;Ljava/lang/String;)LE3/f;

    move-result-object v6

    const-string v9, "com.google.android.gms.vision.text.mlkit.TextRecognizerCreator"

    invoke-virtual {v6, v9}, LE3/f;->b(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v6

    sget v9, LP3/c8;->b:I

    if-nez v6, :cond_6

    goto :goto_1

    :cond_6
    invoke-interface {v6, v7}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v8

    instance-of v9, v8, LP3/d8;

    if-eqz v9, :cond_7

    check-cast v8, LP3/d8;

    goto :goto_1

    :cond_7
    new-instance v8, LP3/b8;

    invoke-direct {v8, v6, v7, v0}, LJ3/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    :goto_1
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, LD3/b;

    invoke-direct {v0, v3}, LD3/b;-><init>(Ljava/lang/Object;)V

    check-cast v8, LP3/b8;

    invoke-virtual {v8, v0}, LP3/b8;->l(LD3/b;)LP3/a8;

    move-result-object v0

    :goto_2
    iput-object v0, v1, Lo4/b;->f:Ljava/lang/Object;

    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v0

    sget-object v6, LP3/C5;->J:LP3/C5;

    new-instance v7, LV/H0;

    invoke-direct {v7, v0, v6}, LV/H0;-><init>(ZLP3/C5;)V

    sget-object v0, LP3/D5;->R:LP3/D5;

    invoke-virtual {v2, v7, v0}, LP3/V7;->b(LP3/U7;LP3/D5;)V
    :try_end_1
    .catch LE3/b; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :goto_3
    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v3

    sget-object v5, LP3/C5;->M:LP3/C5;

    new-instance v6, LV/H0;

    invoke-direct {v6, v3, v5}, LV/H0;-><init>(ZLP3/C5;)V

    sget-object v3, LP3/D5;->R:LP3/D5;

    invoke-virtual {v2, v6, v3}, LP3/V7;->b(LP3/U7;LP3/D5;)V

    invoke-virtual {v4}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Le4/a;

    const-string v4, "Failed to create text recognizer "

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2, v0}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v3

    :goto_4
    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v6

    sget-object v7, LP3/C5;->L:LP3/C5;

    new-instance v8, LV/H0;

    invoke-direct {v8, v6, v7}, LV/H0;-><init>(ZLP3/C5;)V

    sget-object v6, LP3/D5;->R:LP3/D5;

    invoke-virtual {v2, v8, v6}, LP3/V7;->b(LP3/U7;LP3/D5;)V

    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v2

    if-nez v2, :cond_a

    iget-boolean v0, v1, Lo4/b;->b:Z

    if-nez v0, :cond_9

    invoke-virtual {v4}, Lp4/a;->a()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Li4/i;->a:[Lr3/c;

    goto :goto_5

    :cond_8
    sget-object v0, Li4/i;->b:Lr3/c;

    filled-new-array {v0}, [Lr3/c;

    move-result-object v0

    :goto_5
    invoke-static {v3, v0}, Li4/i;->b(Landroid/content/Context;[Lr3/c;)V

    iput-boolean v5, v1, Lo4/b;->b:Z

    :cond_9
    new-instance v0, Le4/a;

    const-string v2, "Waiting for the text optional module to be downloaded. Please wait."

    const/16 v3, 0xe

    invoke-direct {v0, v3, v2}, Le4/a;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_a
    new-instance v2, Le4/a;

    invoke-virtual {v4}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to load text module "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ". "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v2
.end method

.method public b(Lk4/a;)Lm4/d;
    .locals 11

    iget-object v0, p0, Lo4/b;->f:Ljava/lang/Object;

    check-cast v0, LP3/a8;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lo4/b;->a()V

    :cond_0
    iget-object v0, p0, Lo4/b;->f:Ljava/lang/Object;

    check-cast v0, LP3/a8;

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    iget-boolean v1, p0, Lo4/b;->a:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    :try_start_0
    invoke-virtual {v0}, LJ3/a;->i()Landroid/os/Parcel;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, LJ3/a;->k(Landroid/os/Parcel;I)V

    iput-boolean v2, p0, Lo4/b;->a:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lo4/b;->d:Ljava/lang/Object;

    check-cast v0, Lp4/a;

    invoke-virtual {v0}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Le4/a;

    const-string v2, "Failed to init text recognizer "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    :cond_1
    :goto_0
    iget v1, p1, Lk4/a;->d:I

    iget v3, p1, Lk4/a;->b:I

    iget v4, p1, Lk4/a;->c:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget v7, p1, Lk4/a;->d:I

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x3

    if-eq v7, v9, :cond_4

    const/16 v9, 0x11

    if-eq v7, v9, :cond_3

    const/16 v9, 0x23

    if-eq v7, v9, :cond_2

    const v0, 0x32315659

    if-eq v7, v0, :cond_3

    new-instance v0, Le4/a;

    iget p1, p1, Lk4/a;->d:I

    const-string v1, "Unsupported image format: "

    invoke-static {p1, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v10, p1}, Le4/a;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_2
    new-instance p1, LD3/b;

    invoke-direct {p1, v8}, LD3/b;-><init>(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {v8}, Lu3/s;->f(Ljava/lang/Object;)V

    throw v8

    :cond_4
    iget-object p1, p1, Lk4/a;->a:Landroid/graphics/Bitmap;

    invoke-static {p1}, Lu3/s;->f(Ljava/lang/Object;)V

    new-instance v7, LD3/b;

    invoke-direct {v7, p1}, LD3/b;-><init>(Ljava/lang/Object;)V

    move-object p1, v7

    :goto_1
    :try_start_1
    invoke-virtual {v0}, LJ3/a;->i()Landroid/os/Parcel;

    move-result-object v7

    invoke-static {v7, p1}, LP3/z;->a(Landroid/os/Parcel;LD3/a;)V

    invoke-virtual {v7, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 p1, 0x4f45

    invoke-static {v7, p1}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p1

    const/4 v9, 0x4

    invoke-static {v7, v2, v9}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v7, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, 0x2

    invoke-static {v7, v1, v9}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v7, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {v7, v10, v9}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v7, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {v7, v9, v9}, LP3/T4;->i(Landroid/os/Parcel;II)V

    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x8

    const/4 v2, 0x5

    invoke-static {v7, v2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v7, v5, v6}, Landroid/os/Parcel;->writeLong(J)V

    invoke-static {v7, p1}, LP3/T4;->h(Landroid/os/Parcel;I)V

    invoke-virtual {v0, v7, v10}, LJ3/a;->j(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object p1

    sget-object v0, LP3/h8;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/os/Parcelable;

    :goto_2
    check-cast v8, LP3/h8;

    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    new-instance p1, Lm4/d;

    invoke-direct {p1, v8}, Lm4/d;-><init>(LP3/h8;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    iget-object v0, p0, Lo4/b;->d:Ljava/lang/Object;

    check-cast v0, Lp4/a;

    invoke-virtual {v0}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Le4/a;

    const-string v2, "Failed to run text recognizer "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, p1}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1
.end method

.method public c()V
    .locals 3

    iget-object v0, p0, Lo4/b;->f:Ljava/lang/Object;

    check-cast v0, LP3/a8;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, LJ3/a;->i()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, LJ3/a;->k(Landroid/os/Parcel;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lo4/b;->d:Ljava/lang/Object;

    check-cast v1, Lp4/a;

    invoke-virtual {v1}, Lp4/a;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Failed to release text recognizer "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "DecoupledTextDelegate"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lo4/b;->f:Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lo4/b;->a:Z

    return-void
.end method
