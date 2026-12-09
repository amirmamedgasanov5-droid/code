.class public final LI3/u;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "LI3/u;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:Ljava/lang/String;

.field public final K:LM3/Z;

.field public final L:LI3/j;

.field public final M:LI3/i;

.field public final N:LI3/k;

.field public final O:LI3/g;

.field public final P:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LG2/a;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, LG2/a;-><init>(I)V

    sput-object v0, LI3/u;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[BLI3/j;LI3/i;LI3/k;LI3/g;Ljava/lang/String;)V
    .locals 4

    if-nez p3, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    array-length v0, p3

    invoke-static {p3, v0}, LM3/Z;->j([BI)LM3/Z;

    move-result-object p3

    :goto_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p4, :cond_2

    if-nez p5, :cond_2

    if-eqz p6, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    move v2, v1

    goto :goto_3

    :cond_2
    :goto_2
    if-nez p4, :cond_3

    if-eqz p5, :cond_3

    if-eqz p6, :cond_1

    :cond_3
    if-nez p4, :cond_4

    if-nez p5, :cond_4

    if-eqz p6, :cond_4

    goto :goto_1

    :cond_4
    move v2, v0

    :goto_3
    const-string v3, "Must provide a response object."

    invoke-static {v3, v2}, Lu3/s;->a(Ljava/lang/String;Z)V

    if-nez p6, :cond_5

    if-eqz p1, :cond_6

    if-eqz p3, :cond_6

    :cond_5
    move v0, v1

    :cond_6
    const-string v1, "Must provide id and rawId if not an error response."

    invoke-static {v1, v0}, Lu3/s;->a(Ljava/lang/String;Z)V

    iput-object p1, p0, LI3/u;->I:Ljava/lang/String;

    iput-object p2, p0, LI3/u;->J:Ljava/lang/String;

    iput-object p3, p0, LI3/u;->K:LM3/Z;

    iput-object p4, p0, LI3/u;->L:LI3/j;

    iput-object p5, p0, LI3/u;->M:LI3/i;

    iput-object p6, p0, LI3/u;->N:LI3/k;

    iput-object p7, p0, LI3/u;->O:LI3/g;

    iput-object p8, p0, LI3/u;->P:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, LI3/u;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    check-cast p1, LI3/u;

    iget-object v0, p1, LI3/u;->I:Ljava/lang/String;

    iget-object v2, p0, LI3/u;->I:Ljava/lang/String;

    invoke-static {v2, v0}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->J:Ljava/lang/String;

    iget-object v2, p1, LI3/u;->J:Ljava/lang/String;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->K:LM3/Z;

    iget-object v2, p1, LI3/u;->K:LM3/Z;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->L:LI3/j;

    iget-object v2, p1, LI3/u;->L:LI3/j;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->M:LI3/i;

    iget-object v2, p1, LI3/u;->M:LI3/i;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->N:LI3/k;

    iget-object v2, p1, LI3/u;->N:LI3/k;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->O:LI3/g;

    iget-object v2, p1, LI3/u;->O:LI3/g;

    invoke-static {v0, v2}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, LI3/u;->P:Ljava/lang/String;

    iget-object p1, p1, LI3/u;->P:Ljava/lang/String;

    invoke-static {v0, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public final hashCode()I
    .locals 8

    iget-object v4, p0, LI3/u;->L:LI3/j;

    iget-object v5, p0, LI3/u;->N:LI3/k;

    iget-object v0, p0, LI3/u;->I:Ljava/lang/String;

    iget-object v1, p0, LI3/u;->J:Ljava/lang/String;

    iget-object v2, p0, LI3/u;->K:LM3/Z;

    iget-object v3, p0, LI3/u;->M:LI3/i;

    iget-object v6, p0, LI3/u;->O:LI3/g;

    iget-object v7, p0, LI3/u;->P:Ljava/lang/String;

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, LI3/u;->K:LM3/Z;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, LM3/Z;->k()[B

    move-result-object v0

    :goto_0
    invoke-static {v0}, LO3/n;->b([B)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, LI3/u;->L:LI3/j;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, LI3/u;->M:LI3/i;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, LI3/u;->N:LI3/k;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, LI3/u;->O:LI3/g;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "PublicKeyCredential{\n id=\'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, LI3/u;->I:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\', \n type=\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, LI3/u;->J:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\', \n rawId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n registerResponse="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n signResponse="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n errorResponse="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n extensionsClientOutputs="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \n authenticatorAttachment=\'"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LI3/u;->P:Ljava/lang/String;

    const-string v1, "\'}"

    invoke-static {v5, v0, v1}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    sget-object p1, LM3/q0;->b:LM3/q0;

    iget-object p1, p1, LM3/q0;->a:LM3/g;

    iget-object p1, p1, LM3/g;->I:Ljava/lang/Object;

    check-cast p1, LM3/r0;

    sget-object p1, LM3/s0;->a:LM3/b;

    invoke-virtual {p1}, LM3/b;->a()Ljava/lang/Object;

    const/4 p1, 0x0

    throw p1
.end method
