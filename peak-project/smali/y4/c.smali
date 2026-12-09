.class public final Ly4/c;
.super Ly4/d;
.source "SourceFile"

# interfaces
.implements Ljava/util/RandomAccess;


# instance fields
.field public final I:Ly4/d;

.field public final J:I

.field public final K:I


# direct methods
.method public constructor <init>(Ly4/d;II)V
    .locals 1

    const-string v0, "list"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ly4/d;-><init>()V

    iput-object p1, p0, Ly4/c;->I:Ly4/d;

    iput p2, p0, Ly4/c;->J:I

    invoke-virtual {p1}, Ly4/a;->b()I

    move-result p1

    invoke-static {p2, p3, p1}, LP3/s5;->a(III)V

    sub-int/2addr p3, p2

    iput p3, p0, Ly4/c;->K:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 1

    iget v0, p0, Ly4/c;->K:I

    return v0
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 4

    iget v0, p0, Ly4/c;->K:I

    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    iget v0, p0, Ly4/c;->J:I

    add-int/2addr v0, p1

    iget-object p1, p0, Ly4/c;->I:Ly4/d;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    const-string v2, "index: "

    const-string v3, ", size: "

    invoke-static {v2, p1, v3, v0}, LA/f;->k(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final subList(II)Ljava/util/List;
    .locals 2

    iget v0, p0, Ly4/c;->K:I

    invoke-static {p1, p2, v0}, LP3/s5;->a(III)V

    new-instance v0, Ly4/c;

    iget v1, p0, Ly4/c;->J:I

    add-int/2addr p1, v1

    add-int/2addr v1, p2

    iget-object p2, p0, Ly4/c;->I:Ly4/d;

    invoke-direct {v0, p2, p1, v1}, Ly4/c;-><init>(Ly4/d;II)V

    return-object v0
.end method
