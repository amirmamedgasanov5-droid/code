.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;
.super Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;
.source "SourceFile"


# instance fields
.field public final transient K:I

.field public final transient L:I

.field public final synthetic M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;II)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput p2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->K:I

    iput p3, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->L:I

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l3;->d()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->K:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->L:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final d()I
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l3;->d()I

    move-result v0

    iget v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->K:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final e()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l3;->e()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final g(II)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->L:I

    invoke-static {p1, p2, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->n(III)V

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->K:I

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->g(II)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    move-result-object p1

    return-object p1
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->L:I

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q5;->f(II)V

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->K:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->M:Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->L:I

    return v0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/o3;->g(II)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    move-result-object p1

    return-object p1
.end method
