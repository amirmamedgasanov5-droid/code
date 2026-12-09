.class public final Lq4/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lq4/b;

.field public final b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

.field public final c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

.field public final d:Z


# direct methods
.method public constructor <init>(Lq4/b;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/a;->a:Lq4/b;

    iput-object p2, p0, Lq4/a;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    if-eqz p3, :cond_0

    iput-object p3, p0, Lq4/a;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    iput-boolean p4, p0, Lq4/a;->d:Z

    return-void

    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null lineBoxParcels"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static a(Lq4/b;)Lq4/a;
    .locals 4

    new-instance v0, Lq4/a;

    new-instance v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n3;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    const-string v3, ""

    invoke-direct {v1, v3, v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;-><init>(Ljava/lang/String;Ljava/util/List;)V

    const/4 v3, 0x0

    invoke-direct {v0, p0, v1, v2, v3}, Lq4/a;-><init>(Lq4/b;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Z)V

    return-object v0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lq4/a;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Lq4/a;

    iget-object v1, p1, Lq4/a;->a:Lq4/b;

    iget-object v3, p0, Lq4/a;->a:Lq4/b;

    invoke-virtual {v3, v1}, Lq4/b;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lq4/a;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    iget-object v3, p1, Lq4/a;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lq4/a;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    iget-object v3, p1, Lq4/a;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lq4/a;->d:Z

    iget-boolean p1, p1, Lq4/a;->d:Z

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    return v2
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Lq4/a;->a:Lq4/b;

    invoke-virtual {v0}, Lq4/b;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    iget-object v2, p0, Lq4/a;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    iget-object v2, p0, Lq4/a;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    const/4 v2, 0x1

    iget-boolean v3, p0, Lq4/a;->d:Z

    if-eq v2, v3, :cond_0

    const/16 v2, 0x4d5

    goto :goto_0

    :cond_0
    const/16 v2, 0x4cf

    :goto_0
    mul-int/2addr v0, v1

    xor-int/2addr v0, v2

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lq4/a;->a:Lq4/b;

    invoke-virtual {v0}, Lq4/b;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lq4/a;->b:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/d4;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lq4/a;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "VkpResults{status="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", textParcel="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lineBoxParcels="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fromColdCall="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lq4/a;->d:Z

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
