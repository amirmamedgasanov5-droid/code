.class public final LF0/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable$ClassLoaderCreator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LF0/u;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)LF0/v;
    .locals 4

    if-nez p1, :cond_0

    const-class p1, LF0/u;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    :cond_0
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_1

    new-instance p0, LF0/v;

    invoke-direct {p0}, LF0/v;-><init>()V

    goto :goto_1

    :cond_1
    sget-object v1, Lz0/h;->J:Lz0/h;

    invoke-virtual {v1}, Lz0/h;->h()Lz0/e;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Lz0/e;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, LF0/v;

    invoke-virtual {v1}, Lz0/e;->e()Lz0/b;

    move-result-object p1

    invoke-direct {p0, p1}, LF0/v;-><init>(Lz0/b;)V

    :goto_1
    return-object p0
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LF0/u;->a:I

    packed-switch v0, :pswitch_data_0

    .line 7
    new-instance v0, Lk/O0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lk/O0;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0

    .line 8
    :pswitch_0
    new-instance v0, Lk/A0;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lk/A0;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0

    :pswitch_1
    const/4 v0, 0x0

    .line 9
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    if-nez p1, :cond_0

    .line 10
    sget-object p1, Lh2/b;->J:Lh2/a;

    return-object p1

    .line 11
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "superState must be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_2
    const/4 v0, 0x0

    .line 12
    invoke-static {p1, v0}, LF0/u;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)LF0/v;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LF0/u;->a:I

    packed-switch v0, :pswitch_data_0

    .line 1
    new-instance v0, Lk/O0;

    invoke-direct {v0, p1, p2}, Lk/O0;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0

    .line 2
    :pswitch_0
    new-instance v0, Lk/A0;

    invoke-direct {v0, p1, p2}, Lk/A0;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0

    .line 3
    :pswitch_1
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    if-nez p1, :cond_0

    .line 4
    sget-object p1, Lh2/b;->J:Lh2/a;

    return-object p1

    .line 5
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "superState must be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 6
    :pswitch_2
    invoke-static {p1, p2}, LF0/u;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)LF0/v;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 1

    iget v0, p0, LF0/u;->a:I

    packed-switch v0, :pswitch_data_0

    new-array p1, p1, [Lk/O0;

    return-object p1

    :pswitch_0
    new-array p1, p1, [Lk/A0;

    return-object p1

    :pswitch_1
    new-array p1, p1, [Lh2/b;

    return-object p1

    :pswitch_2
    new-array p1, p1, [LF0/v;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
