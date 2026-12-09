.class public final Lq4/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;


# direct methods
.method public constructor <init>(ILcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lq4/b;->a:I

    iput-object p2, p0, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lq4/b;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Lq4/b;

    iget v1, p1, Lq4/b;->a:I

    iget v3, p0, Lq4/b;->a:I

    if-ne v3, v1, :cond_1

    iget-object v1, p0, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    iget-object p1, p1, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method public final hashCode()I
    .locals 2

    iget v0, p0, Lq4/b;->a:I

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    iget-object v1, p0, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lq4/b;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i3;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "VkpStatus{exceptionType="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lq4/b;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remoteException="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
