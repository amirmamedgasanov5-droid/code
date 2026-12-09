.class public final Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;
.super Lv3/a;
.source "SourceFile"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final I:Ljava/lang/String;

.field public final J:Landroid/graphics/Rect;

.field public final K:Ljava/util/List;

.field public final L:Ljava/lang/String;

.field public final M:Ljava/util/List;

.field public final N:F

.field public final O:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V3;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/V3;-><init>(I)V

    sput-object v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(FFLandroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->I:Ljava/lang/String;

    iput-object p3, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->J:Landroid/graphics/Rect;

    iput-object p6, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->K:Ljava/util/List;

    iput-object p5, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->L:Ljava/lang/String;

    iput-object p7, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->M:Ljava/util/List;

    iput p1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->N:F

    iput p2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->O:F

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, LP3/T4;->g(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->I:Ljava/lang/String;

    invoke-static {p1, v1, v2}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->J:Landroid/graphics/Rect;

    invoke-static {p1, v1, v2, p2}, LP3/T4;->c(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 p2, 0x3

    iget-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->K:Ljava/util/List;

    invoke-static {p1, p2, v1}, LP3/T4;->f(Landroid/os/Parcel;ILjava/util/List;)V

    const/4 p2, 0x4

    iget-object v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->L:Ljava/lang/String;

    invoke-static {p1, p2, v1}, LP3/T4;->d(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->M:Ljava/util/List;

    invoke-static {p1, v1, v2}, LP3/T4;->f(Landroid/os/Parcel;ILjava/util/List;)V

    const/4 v1, 0x6

    invoke-static {p1, v1, p2}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->N:F

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 v1, 0x7

    invoke-static {p1, v1, p2}, LP3/T4;->i(Landroid/os/Parcel;II)V

    iget p2, p0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/c4;->O:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    invoke-static {p1, v0}, LP3/T4;->h(Landroid/os/Parcel;I)V

    return-void
.end method
