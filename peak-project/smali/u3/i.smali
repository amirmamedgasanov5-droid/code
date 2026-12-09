.class public final Lu3/i;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lu3/i;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:I

.field public final J:Z

.field public final K:Z

.field public final L:I

.field public final M:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo3/m;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lo3/m;-><init>(I)V

    sput-object v0, Lu3/i;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IZZII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lu3/i;->I:I

    iput-boolean p2, p0, Lu3/i;->J:Z

    iput-boolean p3, p0, Lu3/i;->K:Z

    iput p4, p0, Lu3/i;->L:I

    iput p5, p0, Lu3/i;->M:I

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/i;->I:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x2

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean v0, p0, Lu3/i;->J:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x3

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean v0, p0, Lu3/i;->K:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, v1, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/i;->L:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x5

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lu3/i;->M:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
