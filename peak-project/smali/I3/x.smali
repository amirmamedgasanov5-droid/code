.class public final LI3/x;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/x;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:LI3/B;

.field public final J:LM3/Z;

.field public final K:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, LM3/a;->c:LM3/i0;

    sget-object v1, LM3/a;->d:LM3/i0;

    const/4 v2, 0x2

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, LM3/p;->h(I[Ljava/lang/Object;)LM3/p;

    new-instance v0, LG2/a;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, LG2/a;-><init>(I)V

    sput-object v0, LI3/x;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[BLjava/util/ArrayList;)V
    .locals 1

    sget-object v0, LM3/Z;->K:LM3/Z;

    array-length v0, p2

    invoke-static {p2, v0}, LM3/Z;->j([BI)LM3/Z;

    move-result-object p2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lu3/s;->f(Ljava/lang/Object;)V

    :try_start_0
    invoke-static {p1}, LI3/B;->a(Ljava/lang/String;)LI3/B;

    move-result-object p1

    iput-object p1, p0, LI3/x;->I:LI3/B;
    :try_end_0
    .catch LI3/A; {:try_start_0 .. :try_end_0} :catch_0

    iput-object p2, p0, LI3/x;->J:LM3/Z;

    iput-object p3, p0, LI3/x;->K:Ljava/util/ArrayList;

    return-void

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    instance-of v0, p1, LI3/x;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, LI3/x;

    iget-object v0, p1, LI3/x;->I:LI3/B;

    iget-object v2, p0, LI3/x;->I:LI3/B;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, LI3/x;->J:LM3/Z;

    iget-object v2, p1, LI3/x;->J:LM3/Z;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x1

    iget-object v2, p0, LI3/x;->K:Ljava/util/ArrayList;

    iget-object p1, p1, LI3/x;->K:Ljava/util/ArrayList;

    if-nez v2, :cond_4

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_0
    if-eqz v2, :cond_6

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    invoke-interface {v2, p1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1, v2}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_6

    return v0

    :cond_6
    :goto_1
    return v1
.end method

.method public final hashCode()I
    .locals 3

    iget-object v0, p0, LI3/x;->J:LM3/Z;

    iget-object v1, p0, LI3/x;->K:Ljava/util/ArrayList;

    iget-object v2, p0, LI3/x;->I:LI3/B;

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, LI3/x;->I:LI3/B;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LI3/x;->J:LM3/Z;

    invoke-virtual {v1}, LM3/Z;->k()[B

    move-result-object v1

    invoke-static {v1}, LO3/n;->b([B)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, LI3/x;->K:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "PublicKeyCredentialDescriptor{\n type="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n id="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n transports="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-static {v3, v2, v0}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    iget-object v0, p0, LI3/x;->I:LI3/B;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "public-key"

    const/4 v1, 0x2

    invoke-static {p1, v1, v0}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    iget-object v0, p0, LI3/x;->J:LM3/Z;

    invoke-virtual {v0}, LM3/Z;->k()[B

    move-result-object v0

    const/4 v1, 0x3

    invoke-static {p1, v1, v0}, LP3/T4;->b(Landroid/os/Parcel;I[B)V

    const/4 v0, 0x4

    iget-object v1, p0, LI3/x;->K:Ljava/util/ArrayList;

    invoke-static {p1, v0, v1}, LP3/T4;->f(Landroid/os/Parcel;ILjava/util/List;)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
