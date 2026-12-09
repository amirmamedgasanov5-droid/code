.class public final LI3/k;
.super LI3/l;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/k;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:LI3/r;

.field public final J:Ljava/lang/String;

.field public final K:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LI3/X;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LI3/X;-><init>(I)V

    sput-object v0, LI3/k;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    invoke-static {p1}, LI3/r;->a(I)LI3/r;

    move-result-object p1

    iput-object p1, p0, LI3/k;->I:LI3/r;
    :try_end_0
    .catch LI3/q; {:try_start_0 .. :try_end_0} :catch_0

    iput-object p3, p0, LI3/k;->J:Ljava/lang/String;

    iput p2, p0, LI3/k;->K:I

    return-void

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, LI3/k;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, LI3/k;

    iget-object v0, p1, LI3/k;->I:LI3/r;

    iget-object v2, p0, LI3/k;->I:LI3/r;

    invoke-static {v2, v0}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/k;->J:Ljava/lang/String;

    iget-object v2, p1, LI3/k;->J:Ljava/lang/String;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, LI3/k;->K:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p1, p1, LI3/k;->K:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, LI3/k;->K:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LI3/k;->I:LI3/r;

    iget-object v2, p0, LI3/k;->J:Ljava/lang/String;

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, LB/d;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, LB/d;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, LI3/k;->I:LI3/r;

    iget v0, v0, LI3/r;->I:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, LM3/d;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, LB/d;-><init>(CI)V

    iget-object v3, v1, LB/d;->L:Ljava/lang/Object;

    check-cast v3, LB/d;

    iput-object v2, v3, LB/d;->L:Ljava/lang/Object;

    iput-object v2, v1, LB/d;->L:Ljava/lang/Object;

    iput-object v0, v2, LB/d;->K:Ljava/lang/Object;

    const-string v0, "errorCode"

    iput-object v0, v2, LB/d;->J:Ljava/lang/Object;

    iget-object v0, p0, LI3/k;->J:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v2, "errorMessage"

    invoke-virtual {v1, v0, v2}, LB/d;->I(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v1}, LB/d;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    iget-object v0, p0, LI3/k;->I:LI3/r;

    iget v0, v0, LI3/r;->I:I

    const/4 v1, 0x2

    const/4 v2, 0x4

    invoke-static {p1, v1, v2}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v0, 0x3

    iget-object v1, p0, LI3/k;->J:Ljava/lang/String;

    invoke-static {p1, v0, v1}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    invoke-static {p1, v2, v2}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, LI3/k;->K:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
