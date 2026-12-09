.class final Ling/galgaev/quran/objects/Stars_Group$1;
.super Ljava/lang/Object;
.source "Stars_Group.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/objects/Stars_Group;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Ling/galgaev/quran/objects/Stars_Group;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Ling/galgaev/quran/objects/Stars_Group;
    .locals 2

    .line 68
    new-instance v0, Ling/galgaev/quran/objects/Stars_Group;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ling/galgaev/quran/objects/Stars_Group;-><init>(Landroid/os/Parcel;Ling/galgaev/quran/objects/Stars_Group$1;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Ling/galgaev/quran/objects/Stars_Group$1;->createFromParcel(Landroid/os/Parcel;)Ling/galgaev/quran/objects/Stars_Group;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Ling/galgaev/quran/objects/Stars_Group;
    .locals 0

    .line 73
    new-array p1, p1, [Ling/galgaev/quran/objects/Stars_Group;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 65
    invoke-virtual {p0, p1}, Ling/galgaev/quran/objects/Stars_Group$1;->newArray(I)[Ling/galgaev/quran/objects/Stars_Group;

    move-result-object p1

    return-object p1
.end method
