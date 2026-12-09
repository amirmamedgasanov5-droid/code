.class public final LM3/X;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final synthetic I:I

.field public J:I

.field public final K:I

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LM3/Z;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LM3/X;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, LM3/X;->L:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, LM3/X;->J:I

    invoke-virtual {p1}, LM3/Z;->e()I

    move-result p1

    iput p1, p0, LM3/X;->K:I

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LM3/X;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, LM3/X;->L:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, LM3/X;->J:I

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->d()I

    move-result p1

    iput p1, p0, LM3/X;->K:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 2

    iget v0, p0, LM3/X;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LM3/X;->J:I

    iget v1, p0, LM3/X;->K:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_0
    iget v0, p0, LM3/X;->J:I

    iget v1, p0, LM3/X;->K:I

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LM3/X;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LM3/X;->J:I

    iget v1, p0, LM3/X;->K:I

    if-ge v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, LM3/X;->J:I

    iget-object v1, p0, LM3/X;->L:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h5;->c(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_0
    iget v0, p0, LM3/X;->J:I

    iget v1, p0, LM3/X;->K:I

    if-ge v0, v1, :cond_1

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, LM3/X;->J:I

    iget-object v1, p0, LM3/X;->L:Ljava/lang/Object;

    check-cast v1, LM3/Z;

    invoke-virtual {v1, v0}, LM3/Z;->c(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 1

    iget v0, p0, LM3/X;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :pswitch_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
