.class public final LP3/H6;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LP3/H6;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:[LP3/O4;

.field public final J:LP3/I0;

.field public final K:LP3/I0;

.field public final L:Ljava/lang/String;

.field public final M:F

.field public final N:Ljava/lang/String;

.field public final O:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LP3/j1;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LP3/j1;-><init>(I)V

    sput-object v0, LP3/H6;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>([LP3/O4;LP3/I0;LP3/I0;Ljava/lang/String;FLjava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/H6;->I:[LP3/O4;

    iput-object p2, p0, LP3/H6;->J:LP3/I0;

    iput-object p3, p0, LP3/H6;->K:LP3/I0;

    iput-object p4, p0, LP3/H6;->L:Ljava/lang/String;

    iput p5, p0, LP3/H6;->M:F

    iput-object p6, p0, LP3/H6;->N:Ljava/lang/String;

    iput-boolean p7, p0, LP3/H6;->O:Z

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x2

    iget-object v2, p0, LP3/H6;->I:[LP3/O4;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->e(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    const/4 v1, 0x3

    iget-object v2, p0, LP3/H6;->J:LP3/I0;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 v1, 0x4

    iget-object v2, p0, LP3/H6;->K:LP3/I0;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 p2, 0x5

    iget-object v2, p0, LP3/H6;->L:Ljava/lang/String;

    invoke-static {p1, p2, v2}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 p2, 0x6

    invoke-static {p1, p2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget p2, p0, LP3/H6;->M:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 p2, 0x7

    iget-object v2, p0, LP3/H6;->N:Ljava/lang/String;

    invoke-static {p1, p2, v2}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/16 p2, 0x8

    invoke-static {p1, p2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, LP3/H6;->O:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
