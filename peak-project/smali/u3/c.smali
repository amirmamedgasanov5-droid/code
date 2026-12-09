.class public final Lu3/c;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lu3/c;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:Lu3/i;

.field public final J:Z

.field public final K:Z

.field public final L:[I

.field public final M:I

.field public final N:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo3/m;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lo3/m;-><init>(I)V

    sput-object v0, Lu3/c;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Lu3/i;ZZ[II[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu3/c;->I:Lu3/i;

    iput-boolean p2, p0, Lu3/c;->J:Z

    iput-boolean p3, p0, Lu3/c;->K:Z

    iput-object p4, p0, Lu3/c;->L:[I

    iput p5, p0, Lu3/c;->M:I

    iput-object p6, p0, Lu3/c;->N:[I

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lu3/c;->I:Lu3/i;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 p2, 0x2

    const/4 v1, 0x4

    invoke-static {p1, p2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lu3/c;->J:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p2, 0x3

    invoke-static {p1, p2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lu3/c;->K:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lu3/c;->L:[I

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, v1}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    invoke-static {p1, v2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    :goto_0
    const/4 p2, 0x5

    invoke-static {p1, p2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget p2, p0, Lu3/c;->M:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lu3/c;->N:[I

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x6

    invoke-static {p1, v1}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v1

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    invoke-static {p1, v1}, LP3/T4;->h(Landroid/os/Parcel;I)V

    :goto_1
    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
