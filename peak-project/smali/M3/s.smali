.class public final LM3/s;
.super LM3/p;
.source "SourceFile"


# instance fields
.field public final synthetic L:LM3/t;


# direct methods
.method public constructor <init>(LM3/t;)V
    .locals 0

    iput-object p1, p0, LM3/s;->L:LM3/t;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 3

    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, LM3/s;->L:LM3/t;

    invoke-virtual {v2, v0}, LM3/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method public final e()LM3/G;
    .locals 2

    invoke-virtual {p0}, LM3/p;->j()LM3/n;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LM3/n;->l(I)LM3/j;

    move-result-object v0

    return-object v0
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, LM3/s;->L:LM3/t;

    invoke-virtual {v0}, LM3/o;->a()LM3/p;

    move-result-object v0

    invoke-static {v0}, LM3/a;->b(LM3/p;)I

    move-result v0

    return v0
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .locals 2

    invoke-virtual {p0}, LM3/p;->j()LM3/n;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LM3/n;->l(I)LM3/j;

    move-result-object v0

    return-object v0
.end method

.method public final k()LM3/n;
    .locals 1

    new-instance v0, LM3/r;

    invoke-direct {v0, p0}, LM3/r;-><init>(LM3/s;)V

    return-object v0
.end method

.method public final size()I
    .locals 1

    iget-object v0, p0, LM3/s;->L:LM3/t;

    iget-object v0, v0, LM3/t;->L:LM3/n;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    return v0
.end method
