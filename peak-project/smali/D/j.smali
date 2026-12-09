.class public final LD/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lo4/d;


# instance fields
.field public final synthetic a:I

.field public b:Z

.field public final c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    iput p1, p0, LD/j;->a:I

    packed-switch p1, :pswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LD/j;->c:Ljava/lang/Object;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, LD/j;->d:Ljava/lang/Object;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, LD/j;->e:Ljava/lang/Object;

    return-void

    .line 3
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p1, p0, LD/j;->c:Ljava/lang/Object;

    .line 6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LD/j;->d:Ljava/lang/Object;

    .line 7
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, LD/j;->e:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, LD/j;->b:Z

    return-void

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, LD/j;->a:I

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LP3/G5;

    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1}, LP3/G5;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LD/j;->d:Ljava/lang/Object;

    iput-object p1, p0, LD/j;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lb0/F;Le1/h0;Lb0/Z;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LD/j;->a:I

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, LD/j;->c:Ljava/lang/Object;

    .line 28
    iput-object p2, p0, LD/j;->d:Ljava/lang/Object;

    .line 29
    iput-object p3, p0, LD/j;->e:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 30
    iput-boolean p1, p0, LD/j;->b:Z

    return-void
.end method

.method public constructor <init>(Lz/q;Landroid/util/Size;)V
    .locals 4

    const/4 v0, 0x0

    iput v0, p0, LD/j;->a:I

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, LD/j;->c:Ljava/lang/Object;

    .line 13
    invoke-interface {p1}, Lz/q;->a()I

    .line 14
    invoke-interface {p1}, Lz/q;->b()I

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 15
    new-instance v1, Landroid/util/Rational;

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    invoke-direct {v1, v2, p2}, Landroid/util/Rational;-><init>(II)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x100

    .line 16
    invoke-interface {p1, p2}, Lz/q;->d(I)Ljava/util/List;

    move-result-object p2

    .line 17
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p2, 0x0

    move-object v1, p2

    goto :goto_0

    .line 18
    :cond_1
    new-instance v1, LA/d;

    .line 19
    invoke-direct {v1, v0}, LA/d;-><init>(Z)V

    .line 20
    invoke-static {p2, v1}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/util/Size;

    .line 21
    new-instance v1, Landroid/util/Rational;

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    invoke-direct {v1, v2, p2}, Landroid/util/Rational;-><init>(II)V

    .line 22
    :goto_0
    iput-object v1, p0, LD/j;->d:Ljava/lang/Object;

    const/4 p2, 0x1

    if-eqz v1, :cond_2

    .line 23
    invoke-virtual {v1}, Landroid/util/Rational;->getNumerator()I

    move-result v2

    .line 24
    invoke-virtual {v1}, Landroid/util/Rational;->getDenominator()I

    move-result v3

    if-lt v2, v3, :cond_3

    :cond_2
    move v0, p2

    :cond_3
    iput-boolean v0, p0, LD/j;->b:Z

    .line 25
    new-instance p2, LD/k;

    invoke-direct {p2, p1, v1}, LD/k;-><init>(Lz/q;Landroid/util/Rational;)V

    iput-object p2, p0, LD/j;->e:Ljava/lang/Object;

    return-void
.end method

.method public static e(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, LA/b;->a:Landroid/util/Rational;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v1, LA/b;->c:Landroid/util/Rational;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    new-instance v2, Landroid/util/Rational;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Rational;

    invoke-static {v1, v4}, LA/b;->a(Landroid/util/Size;Landroid/util/Rational;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static f(IZ)Landroid/util/Rational;
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_4

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Undefined target aspect ratio: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupportedOutputSizesCollector"

    invoke-static {p1, p0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    sget-object p0, LA/b;->c:Landroid/util/Rational;

    goto :goto_1

    :cond_1
    sget-object p0, LA/b;->d:Landroid/util/Rational;

    goto :goto_1

    :cond_2
    if-eqz p1, :cond_3

    sget-object p0, LA/b;->a:Landroid/util/Rational;

    goto :goto_1

    :cond_3
    sget-object p0, LA/b;->b:Landroid/util/Rational;

    goto :goto_1

    :cond_4
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public static g(Ljava/util/ArrayList;)Ljava/util/HashMap;
    .locals 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {p0}, LD/j;->e(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Rational;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Rational;

    invoke-static {v1, v3}, LA/b;->a(Landroid/util/Size;Landroid/util/Rational;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method public static h(Ljava/util/List;Landroid/util/Size;)V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v4

    if-lt v3, v4, :cond_0

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v4

    if-ge v3, v4, :cond_1

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    invoke-interface {p0, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    invoke-static {p0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public a()V
    .locals 5

    iget-object v0, p0, LD/j;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, LD/j;->e:Ljava/lang/Object;

    check-cast v1, LP3/K1;

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    sget-object v1, LE3/f;->b:LN3/v;

    const-string v2, "com.google.android.gms.vision.dynamite"

    invoke-static {v0, v1, v2}, LE3/f;->c(Landroid/content/Context;LE3/e;Ljava/lang/String;)LE3/f;

    move-result-object v1

    const-string v2, "com.google.android.gms.vision.text.ChimeraNativeTextRecognizerCreator"

    invoke-virtual {v1, v2}, LE3/f;->b(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    sget v2, LP3/M2;->b:I

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const-string v2, "com.google.android.gms.vision.text.internal.client.INativeTextRecognizerCreator"

    invoke-interface {v1, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v3

    instance-of v4, v3, LP3/n3;

    if-eqz v4, :cond_2

    move-object v1, v3

    check-cast v1, LP3/n3;

    goto :goto_0

    :cond_2
    new-instance v3, LP3/l2;

    const/4 v4, 0x3

    invoke-direct {v3, v1, v2, v4}, LJ3/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    move-object v1, v3

    :goto_0
    new-instance v2, LD3/b;

    invoke-direct {v2, v0}, LD3/b;-><init>(Ljava/lang/Object;)V

    iget-object v3, p0, LD/j;->d:Ljava/lang/Object;

    check-cast v3, LP3/G5;

    check-cast v1, LP3/l2;

    invoke-virtual {v1, v2, v3}, LP3/l2;->l(LD3/b;LP3/G5;)LP3/K1;

    move-result-object v1

    iput-object v1, p0, LD/j;->e:Ljava/lang/Object;

    if-nez v1, :cond_3

    iget-boolean v1, p0, LD/j;->b:Z

    if-nez v1, :cond_3

    const-string v1, "LegacyTextDelegate"

    const-string v2, "Request OCR optional module download."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Li4/i;->a(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, LD/j;->b:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch LE3/b; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_3

    :cond_3
    :goto_1
    return-void

    :goto_2
    new-instance v1, Le4/a;

    const-string v2, "Failed to load deprecated vision dynamite module."

    invoke-direct {v1, v2, v0}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    :goto_3
    new-instance v1, Le4/a;

    const-string v2, "Failed to create legacy text recognizer."

    invoke-direct {v1, v2, v0}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1
.end method

.method public b(Lk4/a;)Lm4/d;
    .locals 28

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, LD/j;->e:Ljava/lang/Object;

    check-cast v2, LP3/K1;

    if-nez v2, :cond_0

    invoke-virtual/range {p0 .. p0}, LD/j;->a()V

    :cond_0
    iget-object v2, v1, LD/j;->e:Ljava/lang/Object;

    check-cast v2, LP3/K1;

    if-eqz v2, :cond_17

    iget v2, v0, Lk4/a;->d:I

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ne v2, v4, :cond_1

    iget-object v2, v0, Lk4/a;->a:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    if-eq v2, v4, :cond_5

    const/16 v0, 0x11

    const/4 v3, 0x0

    if-eq v2, v0, :cond_4

    const/16 v0, 0x23

    if-eq v2, v0, :cond_3

    const v0, 0x32315659

    if-eq v2, v0, :cond_2

    new-instance v0, Le4/a;

    const-string v2, "Unsupported image format"

    const/16 v3, 0xd

    invoke-direct {v0, v3, v2}, Le4/a;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, Lu3/s;->f(Ljava/lang/Object;)V

    throw v3

    :cond_3
    invoke-static {v3}, Lu3/s;->f(Ljava/lang/Object;)V

    throw v3

    :cond_4
    invoke-static {v3}, Lu3/s;->f(Ljava/lang/Object;)V

    throw v3

    :cond_5
    iget-object v2, v0, Lk4/a;->a:Landroid/graphics/Bitmap;

    invoke-static {v2}, Lu3/s;->f(Ljava/lang/Object;)V

    iget v4, v0, Lk4/a;->b:I

    iget v5, v0, Lk4/a;->c:I

    invoke-static {v2, v3, v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_0
    new-instance v4, LD3/b;

    invoke-direct {v4, v2}, LD3/b;-><init>(Ljava/lang/Object;)V

    iget v2, v0, Lk4/a;->b:I

    iget v0, v0, Lk4/a;->c:I

    :try_start_0
    iget-object v5, v1, LD/j;->e:Ljava/lang/Object;

    check-cast v5, LP3/K1;

    invoke-static {v5}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-virtual {v5}, LJ3/a;->i()Landroid/os/Parcel;

    move-result-object v6

    invoke-static {v6, v4}, LP3/z;->a(Landroid/os/Parcel;LD3/a;)V

    const/4 v4, 0x1

    invoke-virtual {v6, v4}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v7, 0x4f45

    invoke-static {v6, v7}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v7

    const/4 v8, 0x4

    const/4 v9, 0x2

    invoke-static {v6, v9, v8}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x3

    invoke-static {v6, v2, v8}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v6, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {v6, v8, v8}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v6, v3}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0x8

    const/4 v10, 0x5

    invoke-static {v6, v10, v0}, LP3/T4;->i(Landroid/os/Parcel;II)V

    const-wide/16 v10, 0x0

    invoke-virtual {v6, v10, v11}, Landroid/os/Parcel;->writeLong(J)V

    const/4 v0, 0x6

    invoke-static {v6, v0, v8}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v6, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {v6, v7}, LP3/T4;->h(Landroid/os/Parcel;I)V

    invoke-virtual {v5, v6, v4}, LJ3/a;->j(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object v0

    sget-object v5, LP3/O3;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v0, v5}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [LP3/O3;

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    array-length v6, v5

    move v7, v3

    :goto_1
    if-ge v7, v6, :cond_7

    aget-object v10, v5, v7

    iget v11, v10, LP3/O3;->R:I

    invoke-virtual {v0, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/util/SparseArray;

    if-nez v11, :cond_6

    new-instance v11, Landroid/util/SparseArray;

    invoke-direct {v11}, Landroid/util/SparseArray;-><init>()V

    iget v12, v10, LP3/O3;->R:I

    invoke-virtual {v0, v12, v11}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    :cond_6
    iget v12, v10, LP3/O3;->S:I

    invoke-virtual {v11, v12, v10}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_7
    new-array v5, v8, [Ljava/lang/Object;

    move v6, v3

    move v7, v6

    :goto_2
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v10

    if-ge v6, v10, :cond_16

    invoke-virtual {v0, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/SparseArray;

    new-array v11, v8, [Ljava/lang/Object;

    move v12, v3

    move v13, v12

    :goto_3
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v14

    if-ge v12, v14, :cond_b

    invoke-virtual {v10, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, LP3/O3;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v15, v13, 0x1

    array-length v2, v11

    if-ge v2, v15, :cond_a

    shr-int/lit8 v17, v2, 0x1

    add-int v2, v2, v17

    add-int/2addr v2, v4

    if-ge v2, v15, :cond_8

    invoke-static {v13}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v2

    add-int/2addr v2, v2

    :cond_8
    if-gez v2, :cond_9

    const v2, 0x7fffffff

    :cond_9
    invoke-static {v11, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    :cond_a
    aput-object v14, v11, v13

    add-int/lit8 v12, v12, 0x1

    move v13, v15

    const/4 v2, 0x3

    goto :goto_3

    :cond_b
    invoke-static {v13, v11}, LP3/t;->h(I[Ljava/lang/Object;)LP3/B;

    move-result-object v2

    new-instance v10, Lj4/a;

    const/16 v11, 0x10

    invoke-direct {v10, v11}, Lj4/a;-><init>(I)V

    invoke-static {v2, v10}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    move-result-object v10

    invoke-virtual {v2, v3}, LP3/B;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LP3/O3;

    iget-object v11, v11, LP3/O3;->J:LP3/I0;

    invoke-virtual {v2, v3}, LP3/t;->i(I)LP3/r;

    move-result-object v2

    const/high16 v12, -0x80000000

    move v13, v12

    const v14, 0x7fffffff

    const v15, 0x7fffffff

    :goto_4
    invoke-virtual {v2}, LP3/r;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_d

    invoke-virtual {v2}, LP3/r;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v9, v17

    check-cast v9, LP3/O3;

    iget-object v9, v9, LP3/O3;->J:LP3/I0;

    iget v4, v11, LP3/I0;->I:I

    neg-int v4, v4

    iget v3, v11, LP3/I0;->J:I

    neg-int v3, v3

    iget v8, v11, LP3/I0;->M:F

    move-object/from16 v23, v0

    float-to-double v0, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sin(D)D

    move-result-wide v17

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    move-object/from16 v19, v2

    const/4 v8, 0x4

    new-array v2, v8, [Landroid/graphics/Point;

    new-instance v8, Landroid/graphics/Point;

    move/from16 v24, v6

    iget v6, v9, LP3/I0;->I:I

    move-object/from16 v25, v5

    iget v5, v9, LP3/I0;->J:I

    invoke-direct {v8, v6, v5}, Landroid/graphics/Point;-><init>(II)V

    const/4 v5, 0x0

    aput-object v8, v2, v5

    invoke-virtual {v8, v4, v3}, Landroid/graphics/Point;->offset(II)V

    aget-object v3, v2, v5

    iget v4, v3, Landroid/graphics/Point;->x:I

    int-to-double v5, v4

    mul-double/2addr v5, v0

    iget v8, v3, Landroid/graphics/Point;->y:I

    move/from16 v26, v7

    int-to-double v7, v8

    mul-double v20, v7, v17

    neg-int v4, v4

    move/from16 v22, v12

    move/from16 v27, v13

    int-to-double v12, v4

    mul-double v12, v12, v17

    mul-double/2addr v7, v0

    add-double v5, v5, v20

    double-to-int v0, v5

    iput v0, v3, Landroid/graphics/Point;->x:I

    add-double/2addr v12, v7

    double-to-int v1, v12

    iput v1, v3, Landroid/graphics/Point;->y:I

    new-instance v3, Landroid/graphics/Point;

    iget v4, v9, LP3/I0;->K:I

    add-int/2addr v4, v0

    invoke-direct {v3, v4, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-instance v3, Landroid/graphics/Point;

    iget v5, v9, LP3/I0;->L:I

    add-int/2addr v1, v5

    invoke-direct {v3, v4, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 v4, 0x2

    aput-object v3, v2, v4

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 v0, 0x3

    aput-object v3, v2, v0

    move/from16 v12, v22

    move/from16 v13, v27

    const/4 v1, 0x4

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_c

    aget-object v1, v2, v3

    iget v5, v1, Landroid/graphics/Point;->x:I

    invoke-static {v14, v5}, Ljava/lang/Math;->min(II)I

    move-result v14

    iget v5, v1, Landroid/graphics/Point;->x:I

    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v5, v1, Landroid/graphics/Point;->y:I

    invoke-static {v15, v5}, Ljava/lang/Math;->min(II)I

    move-result v15

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x4

    goto :goto_5

    :cond_c
    move v8, v1

    move v9, v4

    move-object/from16 v2, v19

    move-object/from16 v0, v23

    move/from16 v6, v24

    move-object/from16 v5, v25

    move/from16 v7, v26

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object/from16 v1, p0

    goto/16 :goto_4

    :cond_d
    move-object/from16 v23, v0

    move-object/from16 v25, v5

    move/from16 v24, v6

    move/from16 v26, v7

    move v4, v9

    move/from16 v22, v12

    move/from16 v27, v13

    const/4 v0, 0x3

    iget v1, v11, LP3/I0;->I:I

    iget v2, v11, LP3/I0;->M:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    new-instance v7, Landroid/graphics/Point;

    invoke-direct {v7, v14, v15}, Landroid/graphics/Point;-><init>(II)V

    new-instance v8, Landroid/graphics/Point;

    invoke-direct {v8, v12, v15}, Landroid/graphics/Point;-><init>(II)V

    new-instance v9, Landroid/graphics/Point;

    invoke-direct {v9, v12, v13}, Landroid/graphics/Point;-><init>(II)V

    new-instance v12, Landroid/graphics/Point;

    invoke-direct {v12, v14, v13}, Landroid/graphics/Point;-><init>(II)V

    filled-new-array {v7, v8, v9, v12}, [Landroid/graphics/Point;

    move-result-object v7

    const/4 v8, 0x4

    const/4 v9, 0x0

    :goto_6
    if-ge v9, v8, :cond_e

    aget-object v12, v7, v9

    iget v13, v12, Landroid/graphics/Point;->x:I

    int-to-double v13, v13

    mul-double v15, v13, v2

    iget v0, v12, Landroid/graphics/Point;->y:I

    move/from16 v17, v9

    int-to-double v8, v0

    mul-double v18, v8, v5

    mul-double/2addr v13, v5

    mul-double/2addr v8, v2

    move-wide/from16 v20, v5

    sub-double v4, v15, v18

    double-to-int v4, v4

    iput v4, v12, Landroid/graphics/Point;->x:I

    add-double/2addr v13, v8

    double-to-int v4, v13

    iput v4, v12, Landroid/graphics/Point;->y:I

    iget v4, v11, LP3/I0;->J:I

    invoke-virtual {v12, v1, v4}, Landroid/graphics/Point;->offset(II)V

    add-int/lit8 v9, v17, 0x1

    move-wide/from16 v5, v20

    const/4 v0, 0x3

    const/4 v4, 0x2

    const/4 v8, 0x4

    goto :goto_6

    :cond_e
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    new-instance v1, Lm4/c;

    new-instance v2, LN3/v;

    const/16 v3, 0x11

    invoke-direct {v2, v3}, LN3/v;-><init>(I)V

    invoke-static {v10, v2}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    move-result-object v2

    invoke-static {v2}, LO3/u3;->a(Ljava/util/AbstractList;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v20 .. v20}, Lo4/c;->a(Ljava/util/List;)Landroid/graphics/Rect;

    move-result-object v19

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm4/b;

    iget-object v4, v4, Li4/e;->c:Ljava/io/Serializable;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_8
    const/4 v6, 0x1

    goto :goto_9

    :cond_f
    const/4 v5, 0x0

    goto :goto_8

    :goto_9
    add-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_10
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_11

    goto :goto_b

    :cond_11
    sget-object v3, Lo4/c;->a:LJ2/f;

    invoke-static {v2, v3}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, LO3/x3;->b(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_12

    :goto_a
    move-object/from16 v21, v2

    goto :goto_c

    :cond_12
    :goto_b
    const-string v2, "und"

    goto :goto_a

    :goto_c
    move-object/from16 v17, v1

    move-object/from16 v22, v10

    invoke-direct/range {v17 .. v22}, Lm4/c;-><init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Ljava/util/AbstractList;)V

    add-int/lit8 v7, v26, 0x1

    move-object/from16 v5, v25

    array-length v2, v5

    if-ge v2, v7, :cond_15

    shr-int/lit8 v3, v2, 0x1

    add-int/2addr v2, v3

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-ge v2, v7, :cond_13

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v2

    add-int/2addr v2, v2

    :cond_13
    if-gez v2, :cond_14

    const v15, 0x7fffffff

    goto :goto_d

    :cond_14
    move v15, v2

    :goto_d
    invoke-static {v5, v15}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    goto :goto_e

    :cond_15
    const/4 v3, 0x1

    :goto_e
    aput-object v1, v5, v26

    add-int/lit8 v6, v24, 0x1

    move-object/from16 v1, p0

    move v4, v3

    move-object/from16 v0, v23

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x2

    goto/16 :goto_2

    :cond_16
    invoke-static {v7, v5}, LP3/t;->h(I[Ljava/lang/Object;)LP3/B;

    move-result-object v0

    new-instance v1, Lm4/d;

    new-instance v2, Li4/b;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, Li4/b;-><init>(I)V

    invoke-static {v0, v2}, LO3/s3;->a(Ljava/util/List;LP3/S7;)Ljava/util/AbstractList;

    move-result-object v2

    invoke-static {v2}, LO3/u3;->a(Ljava/util/AbstractList;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lm4/d;-><init>(Ljava/lang/String;LP3/B;)V

    return-object v1

    :catch_0
    move-exception v0

    new-instance v1, Le4/a;

    const-string v2, "Failed to run legacy text recognizer."

    invoke-direct {v1, v2, v0}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    :cond_17
    new-instance v0, Le4/a;

    const-string v1, "Waiting for the text recognition module to be downloaded. Please wait."

    const/16 v2, 0xe

    invoke-direct {v0, v2, v1}, Le4/a;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public c()V
    .locals 3

    iget v0, p0, LD/j;->a:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LD/j;->e:Ljava/lang/Object;

    check-cast v0, LP3/K1;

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

    const-string v1, "LegacyTextDelegate"

    const-string v2, "Failed to release legacy text recognizer."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, LD/j;->e:Ljava/lang/Object;

    :cond_0
    return-void

    :pswitch_0
    iget-object v0, p0, LD/j;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    iget-object v1, p0, LD/j;->d:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    iput-boolean v1, p0, LD/j;->b:Z

    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    iget-object v1, p0, LD/j;->d:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/r;

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v1, Li4/r;->a:Ljava/util/concurrent/Executor;

    iget-object v1, v1, Li4/r;->b:Ljava/lang/Runnable;

    invoke-virtual {p0, v1, v0}, LD/j;->j(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :goto_1
    return-void

    :goto_2
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public d(Lz/g0;)Ljava/util/ArrayList;
    .locals 4

    invoke-interface {p1}, Lz/F;->v()I

    move-result v0

    check-cast p1, Lz/G;

    sget-object v1, Lz/G;->v:Lz/c;

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v0, :cond_0

    iget-object p1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, [Landroid/util/Size;

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_0
    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    :goto_1
    if-nez v2, :cond_3

    iget-object p1, p0, LD/j;->c:Ljava/lang/Object;

    check-cast p1, Lz/q;

    invoke-interface {p1, v0}, Lz/q;->d(I)Ljava/util/List;

    move-result-object v2

    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, LA/d;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, LA/d;-><init>(Z)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The retrieved supported resolutions from camera info internal is empty. Format is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SupportedOutputSizesCollector"

    invoke-static {v1, v0}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-object p1
.end method

.method public i(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .locals 3

    iget-object v0, p0, LD/j;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LD/j;->b:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, LD/j;->d:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayDeque;

    new-instance v2, Li4/r;

    invoke-direct {v2, p1, p2}, Li4/r;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, LD/j;->b:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, p1, p2}, LD/j;->j(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public j(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .locals 2

    new-instance v0, LC/g;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1, p1}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    :try_start_0
    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    invoke-virtual {p0}, LD/j;->c()V

    return-void
.end method
