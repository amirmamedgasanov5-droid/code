.class public final LI3/M;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/M;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:I

.field public final J:S

.field public final K:S


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LG2/a;

    const/16 v1, 0x19

    invoke-direct {v0, v1}, LG2/a;-><init>(I)V

    sput-object v0, LI3/M;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(ISS)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LI3/M;->I:I

    iput-short p2, p0, LI3/M;->J:S

    iput-short p3, p0, LI3/M;->K:S

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, LI3/M;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, LI3/M;

    iget v0, p1, LI3/M;->I:I

    iget v2, p0, LI3/M;->I:I

    if-ne v2, v0, :cond_1

    iget-short v0, p0, LI3/M;->J:S

    iget-short v2, p1, LI3/M;->J:S

    if-ne v0, v2, :cond_1

    iget-short v0, p0, LI3/M;->K:S

    iget-short p1, p1, LI3/M;->K:S

    if-ne v0, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, LI3/M;->I:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-short v1, p0, LI3/M;->J:S

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    iget-short v2, p0, LI3/M;->K:S

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, LI3/M;->I:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x2

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-short v0, p0, LI3/M;->J:S

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x3

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-short v0, p0, LI3/M;->K:S

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
