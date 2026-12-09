.class public final LI3/Q;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/Q;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:LM3/Z;

.field public final J:LM3/Z;

.field public final K:LM3/Z;

.field public final L:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LG2/a;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, LG2/a;-><init>(I)V

    sput-object v0, LI3/Q;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(LM3/Z;LM3/Z;LM3/Z;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI3/Q;->I:LM3/Z;

    iput-object p2, p0, LI3/Q;->J:LM3/Z;

    iput-object p3, p0, LI3/Q;->K:LM3/Z;

    iput p4, p0, LI3/Q;->L:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, LI3/Q;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, LI3/Q;

    iget-object v0, p1, LI3/Q;->I:LM3/Z;

    iget-object v2, p0, LI3/Q;->I:LM3/Z;

    invoke-static {v2, v0}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/Q;->J:LM3/Z;

    iget-object v2, p1, LI3/Q;->J:LM3/Z;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/Q;->K:LM3/Z;

    iget-object v2, p1, LI3/Q;->K:LM3/Z;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, LI3/Q;->L:I

    iget p1, p1, LI3/Q;->L:I

    if-ne v0, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 4

    iget v0, p0, LI3/Q;->L:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LI3/Q;->J:LM3/Z;

    iget-object v2, p0, LI3/Q;->K:LM3/Z;

    iget-object v3, p0, LI3/Q;->I:LM3/Z;

    filled-new-array {v3, v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, LI3/Q;->I:LM3/Z;

    if-nez v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, LM3/Z;->k()[B

    move-result-object v1

    :goto_0
    invoke-static {v1}, LO3/n;->b([B)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, LI3/Q;->J:LM3/Z;

    if-nez v2, :cond_1

    move-object v2, v0

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, LM3/Z;->k()[B

    move-result-object v2

    :goto_1
    invoke-static {v2}, LO3/n;->b([B)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, LI3/Q;->K:LM3/Z;

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v3}, LM3/Z;->k()[B

    move-result-object v0

    :goto_2
    invoke-static {v0}, LO3/n;->b([B)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "HmacSecretExtension{coseKeyAgreement="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", saltEnc="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", saltAuth="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", getPinUvAuthProtocol="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, LI3/Q;->L:I

    const-string v1, "}"

    invoke-static {v3, v0, v1}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x0

    iget-object v1, p0, LI3/Q;->I:LM3/Z;

    if-nez v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, LM3/Z;->k()[B

    move-result-object v1

    :goto_0
    const/4 v2, 0x1

    invoke-static {p1, v2, v1}, LP3/T4;->b(Landroid/os/Parcel;I[B)V

    iget-object v1, p0, LI3/Q;->J:LM3/Z;

    if-nez v1, :cond_1

    move-object v1, v0

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, LM3/Z;->k()[B

    move-result-object v1

    :goto_1
    const/4 v2, 0x2

    invoke-static {p1, v2, v1}, LP3/T4;->b(Landroid/os/Parcel;I[B)V

    iget-object v1, p0, LI3/Q;->K:LM3/Z;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, LM3/Z;->k()[B

    move-result-object v0

    :goto_2
    const/4 v1, 0x3

    invoke-static {p1, v1, v0}, LP3/T4;->b(Landroid/os/Parcel;I[B)V

    const/4 v0, 0x4

    invoke-static {p1, v0, v0}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v0, p0, LI3/Q;->L:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
