.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LI0/a;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;Ljava/lang/Object;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;Ljava/lang/Object;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LI0/a;

    invoke-direct {v0, p1, p2, p3, p4}, LI0/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->a:LI0/a;

    return-void
.end method

.method public static b(LI0/a;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    iget-object v0, p0, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    const/4 v1, 0x1

    invoke-static {v0, v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;ILjava/lang/Object;)I

    move-result p1

    const/4 v0, 0x2

    iget-object p0, p0, LI0/a;->K:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    invoke-static {p0, v0, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->a(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;ILjava/lang/Object;)I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public static d(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;LI0/a;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p1, LI0/a;->I:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->g(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;ILjava/lang/Object;)V

    iget-object p1, p1, LI0/a;->K:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;

    const/4 p2, 0x2

    invoke-static {p0, p1, p2, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n5;->g(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/k6;ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;ILjava/lang/Object;)I
    .locals 1

    shl-int/lit8 p2, p2, 0x3

    invoke-static {p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/i5;->H(I)I

    move-result p2

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->a:LI0/a;

    invoke-static {v0, p1, p3}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->b(LI0/a;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1, p1, p2}, LA/f;->A(III)I

    move-result p1

    return p1
.end method

.method public final c()LI0/a;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/K5;->a:LI0/a;

    return-object v0
.end method
