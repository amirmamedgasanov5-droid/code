.class public final LP3/b8;
.super LJ3/a;
.source "SourceFile"

# interfaces
.implements LP3/d8;


# virtual methods
.method public final l(LD3/b;)LP3/a8;
    .locals 3

    invoke-virtual {p0}, LJ3/a;->i()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v0, p1}, LP3/z;->a(Landroid/os/Parcel;LD3/a;)V

    const/4 p1, 0x1

    invoke-virtual {p0, v0, p1}, LJ3/a;->j(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const-string v1, "com.google.mlkit.vision.text.aidls.ITextRecognizer"

    invoke-interface {v0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, LP3/a8;

    if-eqz v2, :cond_1

    move-object v0, v1

    check-cast v0, LP3/a8;

    goto :goto_0

    :cond_1
    new-instance v1, LP3/a8;

    invoke-direct {v1, v0}, LP3/a8;-><init>(Landroid/os/IBinder;)V

    move-object v0, v1

    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    return-object v0
.end method

.method public final m(LD3/b;LP3/i8;)LP3/a8;
    .locals 2

    invoke-virtual {p0}, LJ3/a;->i()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v0, p1}, LP3/z;->a(Landroid/os/Parcel;LD3/a;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x0

    invoke-virtual {p2, v0, p1}, LP3/i8;->writeToParcel(Landroid/os/Parcel;I)V

    const/4 p1, 0x2

    invoke-virtual {p0, v0, p1}, LJ3/a;->j(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "com.google.mlkit.vision.text.aidls.ITextRecognizer"

    invoke-interface {p2, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v1, v0, LP3/a8;

    if-eqz v1, :cond_1

    move-object p2, v0

    check-cast p2, LP3/a8;

    goto :goto_0

    :cond_1
    new-instance v0, LP3/a8;

    invoke-direct {v0, p2}, LP3/a8;-><init>(Landroid/os/IBinder;)V

    move-object p2, v0

    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    return-object p2
.end method
