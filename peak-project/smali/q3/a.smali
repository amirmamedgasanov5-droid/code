.class public final Lq3/a;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lq3/a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:I

.field public final J:I

.field public final K:Landroid/os/Bundle;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo3/m;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lo3/m;-><init>(I)V

    sput-object v0, Lq3/a;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IILandroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lq3/a;->I:I

    iput p2, p0, Lq3/a;->J:I

    iput-object p3, p0, Lq3/a;->K:Landroid/os/Bundle;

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

    iget v0, p0, Lq3/a;->I:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x2

    invoke-static {p1, v0, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, Lq3/a;->J:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lq3/a;->K:Landroid/os/Bundle;

    const/4 v1, 0x3

    invoke-static {p1, v1, v0}, LP3/T4;->a(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
