.class public abstract Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;
.source "SourceFile"


# instance fields
.field protected zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/w5;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->c:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    return-void
.end method


# virtual methods
.method public final o()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    iget-boolean v1, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->b:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->c()Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/t5;->zbb:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;

    return-object v0
.end method
