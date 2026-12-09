.class public final Lu3/g;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lu3/g;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:I

.field public final J:I

.field public final K:I

.field public final L:J

.field public final M:J

.field public final N:Ljava/lang/String;

.field public final O:Ljava/lang/String;

.field public final P:I

.field public final Q:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo3/m;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lo3/m;-><init>(I)V

    sput-object v0, Lu3/g;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lu3/g;->I:I

    iput p2, p0, Lu3/g;->J:I

    iput p3, p0, Lu3/g;->K:I

    iput-wide p4, p0, Lu3/g;->L:J

    iput-wide p6, p0, Lu3/g;->M:J

    iput-object p8, p0, Lu3/g;->N:Ljava/lang/String;

    iput-object p9, p0, Lu3/g;->O:Ljava/lang/String;

    iput p10, p0, Lu3/g;->P:I

    iput p11, p0, Lu3/g;->Q:I

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/g;->I:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x2

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/g;->J:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x3

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/g;->K:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0x8

    invoke-static {p1, v1, v0}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-wide v2, p0, Lu3/g;->L:J

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    const/4 v2, 0x5

    invoke-static {p1, v2, v0}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-wide v2, p0, Lu3/g;->M:J

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    const/4 v2, 0x6

    iget-object v3, p0, Lu3/g;->N:Ljava/lang/String;

    invoke-static {p1, v2, v3}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v2, 0x7

    iget-object v3, p0, Lu3/g;->O:Ljava/lang/String;

    invoke-static {p1, v2, v3}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/g;->P:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0x9

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/g;->Q:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
