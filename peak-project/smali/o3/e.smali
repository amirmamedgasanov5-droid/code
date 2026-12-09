.class public final Lo3/e;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lo3/e;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:Lo3/d;

.field public final J:Lo3/a;

.field public final K:Ljava/lang/String;

.field public final L:Z

.field public final M:I

.field public final N:Lo3/c;

.field public final O:Lo3/b;

.field public final P:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LI3/X;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, LI3/X;-><init>(I)V

    sput-object v0, Lo3/e;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Lo3/d;Lo3/a;Ljava/lang/String;ZILo3/c;Lo3/b;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lu3/s;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lo3/e;->I:Lo3/d;

    invoke-static {p2}, Lu3/s;->f(Ljava/lang/Object;)V

    iput-object p2, p0, Lo3/e;->J:Lo3/a;

    iput-object p3, p0, Lo3/e;->K:Ljava/lang/String;

    iput-boolean p4, p0, Lo3/e;->L:Z

    iput p5, p0, Lo3/e;->M:I

    const/4 p1, 0x0

    const/4 p2, 0x0

    if-nez p6, :cond_0

    new-instance p6, Lo3/c;

    invoke-direct {p6, p2, p1, p1}, Lo3/c;-><init>(Z[BLjava/lang/String;)V

    :cond_0
    iput-object p6, p0, Lo3/e;->N:Lo3/c;

    if-nez p7, :cond_1

    new-instance p7, Lo3/b;

    invoke-direct {p7, p1, p2}, Lo3/b;-><init>(Ljava/lang/String;Z)V

    :cond_1
    iput-object p7, p0, Lo3/e;->O:Lo3/b;

    iput-boolean p8, p0, Lo3/e;->P:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Lo3/e;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, Lo3/e;

    iget-object v0, p1, Lo3/e;->I:Lo3/d;

    iget-object v2, p0, Lo3/e;->I:Lo3/d;

    invoke-static {v2, v0}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lo3/e;->J:Lo3/a;

    iget-object v2, p1, Lo3/e;->J:Lo3/a;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lo3/e;->N:Lo3/c;

    iget-object v2, p1, Lo3/e;->N:Lo3/c;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lo3/e;->O:Lo3/b;

    iget-object v2, p1, Lo3/e;->O:Lo3/b;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lo3/e;->K:Ljava/lang/String;

    iget-object v2, p1, Lo3/e;->K:Ljava/lang/String;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lo3/e;->L:Z

    iget-boolean v2, p1, Lo3/e;->L:Z

    if-ne v0, v2, :cond_1

    iget v0, p0, Lo3/e;->M:I

    iget v2, p1, Lo3/e;->M:I

    if-ne v0, v2, :cond_1

    iget-boolean v0, p0, Lo3/e;->P:Z

    iget-boolean p1, p1, Lo3/e;->P:Z

    if-ne v0, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 9

    iget-boolean v0, p0, Lo3/e;->L:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget v0, p0, Lo3/e;->M:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-boolean v0, p0, Lo3/e;->P:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-object v1, p0, Lo3/e;->I:Lo3/d;

    iget-object v2, p0, Lo3/e;->J:Lo3/a;

    iget-object v3, p0, Lo3/e;->N:Lo3/c;

    iget-object v4, p0, Lo3/e;->O:Lo3/b;

    iget-object v5, p0, Lo3/e;->K:Ljava/lang/String;

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lo3/e;->I:Lo3/d;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 v1, 0x2

    iget-object v2, p0, Lo3/e;->J:Lo3/a;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 v1, 0x3

    iget-object v2, p0, Lo3/e;->K:Ljava/lang/String;

    invoke-static {p1, v1, v2}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x4

    invoke-static {p1, v1, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean v2, p0, Lo3/e;->L:Z

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x5

    invoke-static {p1, v2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v2, p0, Lo3/e;->M:I

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x6

    iget-object v3, p0, Lo3/e;->N:Lo3/c;

    invoke-static {p1, v2, v3, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 v2, 0x7

    iget-object v3, p0, Lo3/e;->O:Lo3/b;

    invoke-static {p1, v2, v3, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/16 p2, 0x8

    invoke-static {p1, p2, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lo3/e;->P:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
