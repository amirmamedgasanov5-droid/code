.class public final LI3/m;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/m;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:LI3/c;

.field public final J:Ljava/lang/Boolean;

.field public final K:LI3/K;

.field public final L:LI3/F;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LI3/X;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LI3/X;-><init>(I)V

    sput-object v0, LI3/m;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {p1}, LI3/c;->a(Ljava/lang/String;)LI3/c;

    move-result-object p1

    :goto_0
    iput-object p1, p0, LI3/m;->I:LI3/c;

    iput-object p2, p0, LI3/m;->J:Ljava/lang/Boolean;

    if-nez p3, :cond_1

    move-object p1, v0

    goto :goto_1

    :cond_1
    invoke-static {p3}, LI3/K;->a(Ljava/lang/String;)LI3/K;

    move-result-object p1

    :goto_1
    iput-object p1, p0, LI3/m;->K:LI3/K;

    if-nez p4, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p4}, LI3/F;->a(Ljava/lang/String;)LI3/F;

    move-result-object v0

    :goto_2
    iput-object v0, p0, LI3/m;->L:LI3/F;
    :try_end_0
    .catch LI3/b; {:try_start_0 .. :try_end_0} :catch_2
    .catch LI3/U; {:try_start_0 .. :try_end_0} :catch_1
    .catch LI3/E; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    :goto_3
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public final b()LI3/F;
    .locals 2

    iget-object v0, p0, LI3/m;->L:LI3/F;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iget-object v1, p0, LI3/m;->J:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, LI3/F;->J:LI3/F;

    :cond_1
    :goto_0
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, LI3/m;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, LI3/m;

    iget-object v0, p1, LI3/m;->I:LI3/c;

    iget-object v2, p0, LI3/m;->I:LI3/c;

    invoke-static {v2, v0}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/m;->J:Ljava/lang/Boolean;

    iget-object v2, p1, LI3/m;->J:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/m;->K:LI3/K;

    iget-object v2, p1, LI3/m;->K:LI3/K;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, LI3/m;->b()LI3/F;

    move-result-object v0

    invoke-virtual {p1}, LI3/m;->b()LI3/F;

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
    .locals 4

    iget-object v0, p0, LI3/m;->K:LI3/K;

    invoke-virtual {p0}, LI3/m;->b()LI3/F;

    move-result-object v1

    iget-object v2, p0, LI3/m;->I:LI3/c;

    iget-object v3, p0, LI3/m;->J:Ljava/lang/Boolean;

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, LI3/m;->I:LI3/c;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LI3/m;->K:LI3/K;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, LI3/m;->L:LI3/F;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "AuthenticatorSelectionCriteria{\n attachment="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n requireResidentKey="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LI3/m;->J:Ljava/lang/Boolean;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", \n requireUserVerification="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n residentKeyRequirement="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n }"

    invoke-static {v3, v2, v0}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x0

    iget-object v1, p0, LI3/m;->I:LI3/c;

    if-nez v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    iget-object v1, v1, LI3/c;->I:Ljava/lang/String;

    :goto_0
    const/4 v2, 0x2

    invoke-static {p1, v2, v1}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x4

    iget-object v2, p0, LI3/m;->J:Ljava/lang/Boolean;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x3

    invoke-static {p1, v3, v1}, LP3/T4;->i(Landroid/os/Parcel;II)V

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1
    iget-object v2, p0, LI3/m;->K:LI3/K;

    if-nez v2, :cond_2

    move-object v2, v0

    goto :goto_2

    :cond_2
    iget-object v2, v2, LI3/K;->I:Ljava/lang/String;

    :goto_2
    invoke-static {p1, v1, v2}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    invoke-virtual {p0}, LI3/m;->b()LI3/F;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_3

    :cond_3
    iget-object v0, v1, LI3/F;->I:Ljava/lang/String;

    :goto_3
    const/4 v1, 0x5

    invoke-static {p1, v1, v0}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    invoke-static {p1, p2}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
