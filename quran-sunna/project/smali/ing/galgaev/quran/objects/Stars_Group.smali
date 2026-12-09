.class public Ling/galgaev/quran/objects/Stars_Group;
.super Ljava/lang/Object;
.source "Stars_Group.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private Name:Ljava/lang/String;

.field private id:I

.field private spisokChildov:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Stars_Child;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    new-instance v0, Ling/galgaev/quran/objects/Stars_Group$1;

    invoke-direct {v0}, Ling/galgaev/quran/objects/Stars_Group$1;-><init>()V

    sput-object v0, Ling/galgaev/quran/objects/Stars_Group;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/objects/Stars_Group;->Name:Ljava/lang/String;

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/objects/Stars_Group;->id:I

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/objects/Stars_Group;->spisokChildov:Ljava/util/List;

    .line 87
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Group;->spisokChildov:Ljava/util/List;

    sget-object v1, Ling/galgaev/quran/objects/Stars_Child;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readTypedList(Ljava/util/List;Landroid/os/Parcelable$Creator;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Ling/galgaev/quran/objects/Stars_Group$1;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Ling/galgaev/quran/objects/Stars_Group;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getId()I
    .locals 1

    .line 21
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Group;->id:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Group;->Name:Ljava/lang/String;

    return-object v0
.end method

.method public getOneChild(I)Ling/galgaev/quran/objects/Stars_Child;
    .locals 1

    .line 41
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Group;->spisokChildov:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    return-object p1
.end method

.method public getSpisokChildov()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Stars_Child;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Group;->spisokChildov:Ljava/util/List;

    return-object v0
.end method

.method public setId(I)V
    .locals 0

    .line 25
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Group;->id:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Group;->Name:Ljava/lang/String;

    return-void
.end method

.method public setSpisokChildov(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Child;",
            ">;)V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Group;->spisokChildov:Ljava/util/List;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 58
    iget-object p2, p0, Ling/galgaev/quran/objects/Stars_Group;->Name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    iget p2, p0, Ling/galgaev/quran/objects/Stars_Group;->id:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    iget-object p2, p0, Ling/galgaev/quran/objects/Stars_Group;->spisokChildov:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method
