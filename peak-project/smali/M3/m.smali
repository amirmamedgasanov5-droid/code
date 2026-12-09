.class public final LM3/m;
.super LM3/n;
.source "SourceFile"


# instance fields
.field public final transient K:I

.field public final transient L:I

.field public final synthetic M:LM3/n;


# direct methods
.method public constructor <init>(LM3/n;II)V
    .locals 0

    iput-object p1, p0, LM3/m;->M:LM3/n;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    iput p2, p0, LM3/m;->K:I

    iput p3, p0, LM3/m;->L:I

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 2

    iget-object v0, p0, LM3/m;->M:LM3/n;

    invoke-virtual {v0}, LM3/i;->d()I

    move-result v0

    iget v1, p0, LM3/m;->K:I

    add-int/2addr v0, v1

    iget v1, p0, LM3/m;->L:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final d()I
    .locals 2

    iget-object v0, p0, LM3/m;->M:LM3/n;

    invoke-virtual {v0}, LM3/i;->d()I

    move-result v0

    iget v1, p0, LM3/m;->K:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final g()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LM3/m;->M:LM3/n;

    invoke-virtual {v0}, LM3/i;->g()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LM3/m;->L:I

    invoke-static {p1, v0}, LM3/a;->e(II)V

    iget v0, p0, LM3/m;->K:I

    add-int/2addr p1, v0

    iget-object v0, p0, LM3/m;->M:LM3/n;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final i(II)LM3/n;
    .locals 1

    iget v0, p0, LM3/m;->L:I

    invoke-static {p1, p2, v0}, LM3/a;->m(III)V

    iget v0, p0, LM3/m;->K:I

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object v0, p0, LM3/m;->M:LM3/n;

    invoke-virtual {v0, p1, p2}, LM3/n;->i(II)LM3/n;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LM3/m;->L:I

    return v0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    invoke-virtual {p0, p1, p2}, LM3/m;->i(II)LM3/n;

    move-result-object p1

    return-object p1
.end method
