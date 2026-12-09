.class public Ling/galgaev/quran/objects/Stars_Child;
.super Ljava/lang/Object;
.source "Stars_Child.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Ling/galgaev/quran/objects/Stars_Child;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private Image:I

.field private aya:Ljava/lang/String;

.field private ayaNum:I

.field private comment:Ljava/lang/String;

.field private id:I

.field private note:Ljava/lang/String;

.field private perevod:Ljava/lang/String;

.field private suraNum:I

.field private tafsir:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 101
    new-instance v0, Ling/galgaev/quran/objects/Stars_Child$1;

    invoke-direct {v0}, Ling/galgaev/quran/objects/Stars_Child$1;-><init>()V

    sput-object v0, Ling/galgaev/quran/objects/Stars_Child;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/objects/Stars_Child;->id:I

    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/objects/Stars_Child;->suraNum:I

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/objects/Stars_Child;->ayaNum:I

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/objects/Stars_Child;->note:Ljava/lang/String;

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Child;->comment:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAya()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Child;->aya:Ljava/lang/String;

    return-object v0
.end method

.method public getAyaNum()I
    .locals 1

    .line 53
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Child;->ayaNum:I

    return v0
.end method

.method public getComment()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Child;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getId()I
    .locals 1

    .line 38
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Child;->id:I

    return v0
.end method

.method public getImage()I
    .locals 1

    .line 90
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Child;->Image:I

    return v0
.end method

.method public getNote()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Child;->note:Ljava/lang/String;

    return-object v0
.end method

.method public getPerevod()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Child;->perevod:Ljava/lang/String;

    return-object v0
.end method

.method public getSuraNum()I
    .locals 1

    .line 49
    iget v0, p0, Ling/galgaev/quran/objects/Stars_Child;->suraNum:I

    return v0
.end method

.method public getTafsir()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Ling/galgaev/quran/objects/Stars_Child;->tafsir:Ljava/lang/String;

    return-object v0
.end method

.method public setAya(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Child;->aya:Ljava/lang/String;

    return-void
.end method

.method public setAyaNum(I)V
    .locals 0

    .line 74
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Child;->ayaNum:I

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 25
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Child;->comment:Ljava/lang/String;

    return-void
.end method

.method public setId(I)V
    .locals 0

    .line 42
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Child;->id:I

    return-void
.end method

.method public setImage(I)V
    .locals 0

    .line 94
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Child;->Image:I

    return-void
.end method

.method public setNote(Ljava/lang/String;)V
    .locals 0

    .line 17
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Child;->note:Ljava/lang/String;

    return-void
.end method

.method public setPerevod(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Child;->perevod:Ljava/lang/String;

    return-void
.end method

.method public setSuraNum(I)V
    .locals 0

    .line 70
    iput p1, p0, Ling/galgaev/quran/objects/Stars_Child;->suraNum:I

    return-void
.end method

.method public setTafsir(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Ling/galgaev/quran/objects/Stars_Child;->tafsir:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 127
    iget p2, p0, Ling/galgaev/quran/objects/Stars_Child;->id:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    iget p2, p0, Ling/galgaev/quran/objects/Stars_Child;->suraNum:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    iget p2, p0, Ling/galgaev/quran/objects/Stars_Child;->ayaNum:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    iget-object p2, p0, Ling/galgaev/quran/objects/Stars_Child;->note:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 131
    iget-object p2, p0, Ling/galgaev/quran/objects/Stars_Child;->comment:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
