.class final Ling/galgaev/quran/objects/Stars_Child$1;
.super Ljava/lang/Object;
.source "Stars_Child.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/objects/Stars_Child;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ling/galgaev/quran/objects/Stars_Child;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Ling/galgaev/quran/objects/Stars_Child;
    .locals 1

    .line 104
    new-instance v0, Ling/galgaev/quran/objects/Stars_Child;

    invoke-direct {v0, p1}, Ling/galgaev/quran/objects/Stars_Child;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 101
    invoke-virtual {p0, p1}, Ling/galgaev/quran/objects/Stars_Child$1;->createFromParcel(Landroid/os/Parcel;)Ling/galgaev/quran/objects/Stars_Child;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ling/galgaev/quran/objects/Stars_Child;
    .locals 0

    .line 109
    new-array p1, p1, [Ling/galgaev/quran/objects/Stars_Child;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 101
    invoke-virtual {p0, p1}, Ling/galgaev/quran/objects/Stars_Child$1;->newArray(I)[Ling/galgaev/quran/objects/Stars_Child;

    move-result-object p1

    return-object p1
.end method
