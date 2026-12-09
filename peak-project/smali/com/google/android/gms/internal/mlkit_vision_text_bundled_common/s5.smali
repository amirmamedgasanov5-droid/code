.class public abstract Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/s5;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;
.source "SourceFile"


# virtual methods
.method public final bridge synthetic b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/s5;->f()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic c()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/Z4;
    .locals 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/s5;->f()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    move-result-object v0

    return-object v0
.end method

.method public final e()V
    .locals 3

    invoke-super {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->e()V

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v1, v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    sget-object v2, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    if-eq v1, v2, :cond_0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->c()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    :cond_0
    return-void
.end method

.method public final f()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;->g()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->J:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    iget-object v0, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->e()V

    invoke-super {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r5;->b()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;

    return-object v0
.end method
