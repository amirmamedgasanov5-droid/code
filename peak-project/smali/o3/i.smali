.class public final Lo3/i;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lo3/i;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:Landroid/app/PendingIntent;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lo3/m;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lo3/m;-><init>(I)V

    sput-object v0, Lo3/i;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/app/PendingIntent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lu3/s;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lo3/i;->I:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lo3/i;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    check-cast p1, Lo3/i;

    iget-object v0, p0, Lo3/i;->I:Landroid/app/PendingIntent;

    iget-object p1, p1, Lo3/i;->I:Landroid/app/PendingIntent;

    invoke-static {v0, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Lo3/i;->I:Landroid/app/PendingIntent;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lo3/i;->I:Landroid/app/PendingIntent;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
