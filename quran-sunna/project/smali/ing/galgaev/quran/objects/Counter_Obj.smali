.class public Ling/galgaev/quran/objects/Counter_Obj;
.super Ljava/lang/Object;
.source "Counter_Obj.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field counter:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Ling/galgaev/quran/objects/Counter_Obj$1;

    invoke-direct {v0}, Ling/galgaev/quran/objects/Counter_Obj$1;-><init>()V

    sput-object v0, Ling/galgaev/quran/objects/Counter_Obj;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/objects/Counter_Obj;->counter:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCounter()I
    .locals 1

    .line 14
    iget v0, p0, Ling/galgaev/quran/objects/Counter_Obj;->counter:I

    return v0
.end method

.method public setCounter(I)V
    .locals 0

    .line 18
    iput p1, p0, Ling/galgaev/quran/objects/Counter_Obj;->counter:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 28
    iget p2, p0, Ling/galgaev/quran/objects/Counter_Obj;->counter:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
