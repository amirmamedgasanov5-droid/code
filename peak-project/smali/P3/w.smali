.class public final LP3/w;
.super Ljava/util/AbstractList;
.source "SourceFile"

# interfaces
.implements Ljava/util/RandomAccess;
.implements Ljava/io/Serializable;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/util/List;

.field public final K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LP3/w;->I:I

    .line 1
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    iput-object p1, p0, LP3/w;->J:Ljava/util/List;

    .line 4
    iput-object p2, p0, LP3/w;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;LP3/S7;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LP3/w;->I:I

    .line 5
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iput-object p1, p0, LP3/w;->J:Ljava/util/List;

    .line 8
    iput-object p2, p0, LP3/w;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LP3/w;->K:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/h3;->j(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_0
    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LP3/w;->K:Ljava/lang/Object;

    check-cast v0, LP3/S7;

    invoke-interface {v0, p1}, LP3/S7;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final isEmpty()Z
    .locals 1

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    return v0

    :pswitch_0
    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, Ljava/util/AbstractList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    return-object v0

    :pswitch_0
    invoke-virtual {p0}, Ljava/util/AbstractList;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .locals 2

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q3;

    iget-object v1, p0, LP3/w;->J:Ljava/util/List;

    check-cast v1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->h(I)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/n3;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/q3;-><init>(Ljava/util/AbstractList;Ljava/util/ListIterator;I)V

    return-object v0

    :pswitch_0
    new-instance v0, LP3/v;

    iget-object v1, p0, LP3/w;->J:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, LP3/v;-><init>(Ljava/util/AbstractList;Ljava/util/ListIterator;I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object p1, p0, LP3/w;->J:Ljava/util/List;

    check-cast p1, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    :pswitch_0
    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LP3/w;->K:Ljava/lang/Object;

    check-cast v0, LP3/S7;

    invoke-interface {v0, p1}, LP3/S7;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final removeRange(II)V
    .locals 1

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;->g(II)Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/p3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/l3;->clear()V

    const/4 p1, 0x0

    throw p1

    :pswitch_0
    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LP3/w;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    check-cast v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;

    iget v0, v0, Lcom/google/android/gms/internal/mlkit_vision_text_bundled_common/r3;->L:I

    return v0

    :pswitch_0
    iget-object v0, p0, LP3/w;->J:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
