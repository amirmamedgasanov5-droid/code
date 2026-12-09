.class public final LP3/s;
.super LP3/t;
.source "SourceFile"


# instance fields
.field public final transient K:I

.field public final transient L:I

.field public final synthetic M:LP3/t;


# direct methods
.method public constructor <init>(LP3/t;II)V
    .locals 0

    iput-object p1, p0, LP3/s;->M:LP3/t;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput p2, p0, LP3/s;->K:I

    iput p3, p0, LP3/s;->L:I

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 2

    iget-object v0, p0, LP3/s;->M:LP3/t;

    invoke-virtual {v0}, LP3/p;->d()I

    move-result v0

    iget v1, p0, LP3/s;->K:I

    add-int/2addr v0, v1

    iget v1, p0, LP3/s;->L:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final d()I
    .locals 2

    iget-object v0, p0, LP3/s;->M:LP3/t;

    invoke-virtual {v0}, LP3/p;->d()I

    move-result v0

    iget v1, p0, LP3/s;->K:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final e()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LP3/s;->M:LP3/t;

    invoke-virtual {v0}, LP3/p;->e()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final g(II)LP3/t;
    .locals 1

    iget v0, p0, LP3/s;->L:I

    invoke-static {p1, p2, v0}, LO3/w3;->b(III)V

    iget v0, p0, LP3/s;->K:I

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object v0, p0, LP3/s;->M:LP3/t;

    invoke-virtual {v0, p1, p2}, LP3/t;->g(II)LP3/t;

    move-result-object p1

    return-object p1
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LP3/s;->L:I

    invoke-static {p1, v0}, LO3/w3;->a(II)V

    iget v0, p0, LP3/s;->K:I

    add-int/2addr p1, v0

    iget-object v0, p0, LP3/s;->M:LP3/t;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LP3/s;->L:I

    return v0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    invoke-virtual {p0, p1, p2}, LP3/s;->g(II)LP3/t;

    move-result-object p1

    return-object p1
.end method
