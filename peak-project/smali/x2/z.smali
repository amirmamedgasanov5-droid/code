.class public Lx2/z;
.super Lx2/w;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements LL4/a;


# static fields
.field public static final synthetic V:I


# instance fields
.field public final R:LO/W;

.field public S:I

.field public T:Ljava/lang/String;

.field public U:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lx2/B;)V
    .locals 1

    invoke-direct {p0, p1}, Lx2/w;-><init>(Lx2/M;)V

    new-instance p1, LO/W;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, LO/W;-><init>(I)V

    iput-object p1, p0, Lx2/z;->R:LO/W;

    return-void
.end method


# virtual methods
.method public final c(LB/d;)Lx2/u;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p0}, Lx2/z;->i(LB/d;ZLx2/z;)Lx2/u;

    move-result-object p1

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    instance-of v2, p1, Lx2/z;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-super {p0, p1}, Lx2/w;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lx2/z;->R:LO/W;

    invoke-virtual {v2}, LO/W;->f()I

    move-result v3

    check-cast p1, Lx2/z;

    iget-object v4, p1, Lx2/z;->R:LO/W;

    invoke-virtual {v4}, LO/W;->f()I

    move-result v5

    if-ne v3, v5, :cond_3

    iget v3, p0, Lx2/z;->S:I

    iget p1, p1, Lx2/z;->S:I

    if-ne v3, p1, :cond_3

    new-instance p1, LO/Y;

    const/4 v3, 0x0

    invoke-direct {p1, v3, v2}, LO/Y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, LR4/i;->b(Ljava/util/Iterator;)LR4/g;

    move-result-object p1

    check-cast p1, LR4/a;

    invoke-virtual {p1}, LR4/a;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/w;

    iget v3, v2, Lx2/w;->N:I

    invoke-virtual {v4, v3}, LO/W;->c(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lx2/w;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    :cond_3
    move v0, v1

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v1
.end method

.method public final g(Ljava/lang/String;Z)Lx2/w;
    .locals 6

    const-string v0, "route"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<this>"

    iget-object v1, p0, Lx2/z;->R:LO/W;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LO/Y;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LO/Y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LR4/i;->b(Ljava/util/Iterator;)LR4/g;

    move-result-object v0

    check-cast v0, LR4/a;

    invoke-virtual {v0}, LR4/a;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lx2/w;

    iget-object v4, v3, Lx2/w;->O:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {v4, p1, v5}, LS4/q;->e(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {v3, p1}, Lx2/w;->e(Ljava/lang/String;)Lx2/u;

    move-result-object v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :cond_2
    :goto_0
    check-cast v1, Lx2/w;

    if-nez v1, :cond_4

    if-eqz p2, :cond_5

    iget-object p2, p0, Lx2/w;->J:Lx2/z;

    if-eqz p2, :cond_5

    invoke-static {p1}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lx2/z;->g(Ljava/lang/String;Z)Lx2/w;

    move-result-object v2

    goto :goto_1

    :cond_4
    move-object v2, v1

    :cond_5
    :goto_1
    return-object v2
.end method

.method public final h(ILx2/z;ZLx2/w;)Lx2/w;
    .locals 5

    iget-object v0, p0, Lx2/z;->R:LO/W;

    invoke-virtual {v0, p1}, LO/W;->c(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/w;

    const/4 v2, 0x0

    if-eqz p4, :cond_1

    invoke-static {v1, p4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v1, Lx2/w;->J:Lx2/z;

    iget-object v4, p4, Lx2/w;->J:Lx2/z;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v1

    :cond_0
    move-object v1, v2

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    if-eqz p3, :cond_6

    new-instance v1, LO/Y;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v0}, LO/Y;-><init>(ILjava/lang/Object;)V

    invoke-static {v1}, LR4/i;->b(Ljava/util/Iterator;)LR4/g;

    move-result-object v0

    check-cast v0, LR4/a;

    invoke-virtual {v0}, LR4/a;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/w;

    instance-of v3, v1, Lx2/z;

    if-eqz v3, :cond_4

    invoke-static {v1, p2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    check-cast v1, Lx2/z;

    const/4 v3, 0x1

    invoke-virtual {v1, p1, p0, v3, p4}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v1

    goto :goto_1

    :cond_4
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_3

    goto :goto_2

    :cond_5
    move-object v1, v2

    :cond_6
    :goto_2
    if-nez v1, :cond_7

    iget-object v0, p0, Lx2/w;->J:Lx2/z;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p2}, Lx2/z;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    iget-object p2, p0, Lx2/w;->J:Lx2/z;

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p2, p1, p0, p3, p4}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v2

    goto :goto_3

    :cond_7
    move-object v2, v1

    :cond_8
    :goto_3
    return-object v2
.end method

.method public final hashCode()I
    .locals 6

    iget v0, p0, Lx2/z;->S:I

    iget-object v1, p0, Lx2/z;->R:LO/W;

    invoke-virtual {v1}, LO/W;->f()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-virtual {v1, v3}, LO/W;->d(I)I

    move-result v4

    invoke-virtual {v1, v3}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx2/w;

    mul-int/lit8 v0, v0, 0x1f

    add-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {v5}, Lx2/w;->hashCode()I

    move-result v4

    add-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public final i(LB/d;ZLx2/z;)Lx2/u;
    .locals 6

    invoke-super {p0, p1}, Lx2/w;->c(LB/d;)Lx2/u;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lx2/y;

    invoke-direct {v2, p0}, Lx2/y;-><init>(Lx2/z;)V

    :cond_0
    :goto_0
    invoke-virtual {v2}, Lx2/y;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lx2/y;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/w;

    invoke-static {v3, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v3, p1}, Lx2/w;->c(LB/d;)Lx2/u;

    move-result-object v4

    :cond_1
    if-eqz v4, :cond_0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-static {v1}, Ly4/l;->z(Ljava/util/ArrayList;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Lx2/u;

    iget-object v2, p0, Lx2/w;->J:Lx2/z;

    if-eqz v2, :cond_3

    if-eqz p2, :cond_3

    invoke-virtual {v2, p3}, Lx2/z;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    const/4 p2, 0x1

    invoke-virtual {v2, p1, p2, p0}, Lx2/z;->i(LB/d;ZLx2/z;)Lx2/u;

    move-result-object v4

    :cond_3
    filled-new-array {v0, v1, v4}, [Lx2/u;

    move-result-object p1

    invoke-static {p1}, Ly4/k;->n([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p1}, Ly4/l;->z(Ljava/util/ArrayList;)Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Lx2/u;

    return-object p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Lx2/y;

    invoke-direct {v0, p0}, Lx2/y;-><init>(Lx2/z;)V

    return-object v0
.end method

.method public final j(Ljava/lang/String;ZLx2/z;)Lx2/u;
    .locals 6

    const-string v0, "route"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lx2/w;->e(Ljava/lang/String;)Lx2/u;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lx2/y;

    invoke-direct {v2, p0}, Lx2/y;-><init>(Lx2/z;)V

    :cond_0
    :goto_0
    invoke-virtual {v2}, Lx2/y;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lx2/y;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/w;

    invoke-static {v3, p3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    instance-of v4, v3, Lx2/z;

    if-eqz v4, :cond_2

    check-cast v3, Lx2/z;

    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4, p0}, Lx2/z;->j(Ljava/lang/String;ZLx2/z;)Lx2/u;

    move-result-object v4

    goto :goto_1

    :cond_2
    invoke-virtual {v3, p1}, Lx2/w;->e(Ljava/lang/String;)Lx2/u;

    move-result-object v4

    :goto_1
    if-eqz v4, :cond_0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-static {v1}, Ly4/l;->z(Ljava/util/ArrayList;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Lx2/u;

    iget-object v2, p0, Lx2/w;->J:Lx2/z;

    if-eqz v2, :cond_4

    if-eqz p2, :cond_4

    invoke-virtual {v2, p3}, Lx2/z;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    const/4 p2, 0x1

    invoke-virtual {v2, p1, p2, p0}, Lx2/z;->j(Ljava/lang/String;ZLx2/z;)Lx2/u;

    move-result-object v4

    :cond_4
    filled-new-array {v0, v1, v4}, [Lx2/u;

    move-result-object p1

    invoke-static {p1}, Ly4/k;->n([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p1}, Ly4/l;->z(Ljava/util/ArrayList;)Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Lx2/u;

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Lx2/w;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lx2/z;->U:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-static {v1}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Lx2/z;->g(Ljava/lang/String;Z)Lx2/w;

    move-result-object v1

    goto :goto_1

    :cond_1
    :goto_0
    move-object v1, v2

    :goto_1
    if-nez v1, :cond_2

    iget v1, p0, Lx2/z;->S:I

    const/4 v3, 0x0

    invoke-virtual {p0, v1, p0, v3, v2}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v1

    :cond_2
    const-string v2, " startDestination="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_5

    iget-object v1, p0, Lx2/z;->U:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lx2/z;->T:Ljava/lang/String;

    if-eqz v1, :cond_4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lx2/z;->S:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    const-string v2, "{"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lx2/w;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sb.toString()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
