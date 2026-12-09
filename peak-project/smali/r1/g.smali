.class public final Lr1/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/CharSequence;


# instance fields
.field public final I:Ljava/util/List;

.field public final J:Ljava/lang/String;

.field public final K:Ljava/util/ArrayList;

.field public final L:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lr1/C;->a:Lo0/p;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 35
    sget-object v0, Ly4/s;->I:Ly4/s;

    .line 36
    invoke-direct {p0, p1, v0}, Lr1/g;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 1

    .line 37
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-direct {p0, p2, p1}, Lr1/g;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr1/g;->I:Ljava/util/List;

    iput-object p2, p0, Lr1/g;->J:Ljava/lang/String;

    const/4 p2, 0x0

    if-eqz p1, :cond_4

    .line 2
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    move-object v4, p2

    move-object v5, v4

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_5

    .line 3
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 4
    check-cast v6, Lr1/e;

    .line 5
    iget-object v7, v6, Lr1/e;->a:Ljava/lang/Object;

    .line 6
    instance-of v8, v7, Lr1/E;

    if-eqz v8, :cond_1

    if-nez v4, :cond_0

    .line 7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 8
    :cond_0
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 9
    :cond_1
    instance-of v7, v7, Lr1/t;

    if-eqz v7, :cond_3

    if-nez v5, :cond_2

    .line 10
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 11
    :cond_2
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/2addr v3, v1

    goto :goto_0

    :cond_4
    move-object v4, p2

    move-object v5, v4

    .line 12
    :cond_5
    iput-object v4, p0, Lr1/g;->K:Ljava/util/ArrayList;

    .line 13
    iput-object v5, p0, Lr1/g;->L:Ljava/util/ArrayList;

    if-eqz v5, :cond_6

    .line 14
    new-instance p1, Lr1/f;

    .line 15
    invoke-direct {p1, v0}, Lr1/f;-><init>(I)V

    .line 16
    invoke-static {v5, p1}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p2

    :cond_6
    if-eqz p2, :cond_b

    .line 17
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_5

    .line 18
    :cond_7
    invoke-static {p2}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr1/e;

    .line 19
    iget p1, p1, Lr1/e;->c:I

    .line 20
    sget-object v0, LO/l;->a:LO/x;

    .line 21
    new-instance v0, LO/x;

    invoke-direct {v0, v1}, LO/x;-><init>(I)V

    .line 22
    invoke-virtual {v0, p1}, LO/x;->a(I)V

    .line 23
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    move v2, v1

    :goto_2
    if-ge v2, p1, :cond_b

    .line 24
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    .line 25
    :goto_3
    iget v4, v0, LO/x;->b:I

    if-eqz v4, :cond_a

    .line 26
    invoke-virtual {v0}, LO/x;->c()I

    move-result v4

    .line 27
    iget v5, v3, Lr1/e;->b:I

    if-lt v5, v4, :cond_8

    .line 28
    iget v4, v0, LO/x;->b:I

    sub-int/2addr v4, v1

    .line 29
    invoke-virtual {v0, v4}, LO/x;->d(I)V

    goto :goto_3

    .line 30
    :cond_8
    iget v5, v3, Lr1/e;->c:I

    if-gt v5, v4, :cond_9

    goto :goto_4

    .line 31
    :cond_9
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Paragraph overlap not allowed, end "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " should be less than or equal to "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 32
    invoke-static {v4}, Lx1/a;->a(Ljava/lang/String;)V

    .line 33
    :cond_a
    :goto_4
    iget v3, v3, Lr1/e;->c:I

    .line 34
    invoke-virtual {v0, v3}, LO/x;->a(I)V

    add-int/2addr v2, v1

    goto :goto_2

    :cond_b
    :goto_5
    return-void
.end method


# virtual methods
.method public final a(II)Lr1/g;
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-gt p1, p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const/16 v3, 0x29

    const-string v4, "start ("

    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") should be less or equal to end ("

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lx1/a;->a(Ljava/lang/String;)V

    :cond_1
    iget-object v2, p0, Lr1/g;->J:Ljava/lang/String;

    if-nez p1, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ne p2, v5, :cond_2

    return-object p0

    :cond_2
    invoke-virtual {v2, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v5, "substring(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lr1/h;->a:Lr1/g;

    if-gt p1, p2, :cond_3

    goto :goto_1

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") should be less than or equal to end ("

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_1
    iget-object v3, p0, Lr1/g;->I:Ljava/util/List;

    const/4 v4, 0x0

    if-nez v3, :cond_4

    goto :goto_3

    :cond_4
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v6

    :goto_2
    if-ge v1, v6, :cond_6

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr1/e;

    iget v8, v7, Lr1/e;->b:I

    iget v9, v7, Lr1/e;->c:I

    invoke-static {p1, p2, v8, v9}, Lr1/h;->b(IIII)Z

    move-result v8

    if-eqz v8, :cond_5

    new-instance v8, Lr1/e;

    iget v10, v7, Lr1/e;->b:I

    invoke-static {p1, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    sub-int/2addr v10, p1

    invoke-static {p2, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    sub-int/2addr v9, p1

    iget-object v11, v7, Lr1/e;->d:Ljava/lang/String;

    iget-object v7, v7, Lr1/e;->a:Ljava/lang/Object;

    invoke-direct {v8, v7, v10, v9, v11}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/2addr v1, v0

    goto :goto_2

    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_3

    :cond_7
    move-object v4, v5

    :goto_3
    new-instance p1, Lr1/g;

    invoke-direct {p1, v4, v2}, Lr1/g;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-object p1
.end method

.method public final charAt(I)C
    .locals 1

    iget-object v0, p0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lr1/g;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lr1/g;

    iget-object v1, p1, Lr1/g;->J:Ljava/lang/String;

    iget-object v3, p0, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lr1/g;->I:Ljava/util/List;

    iget-object p1, p1, Lr1/g;->I:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lr1/g;->I:Ljava/util/List;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public final length()I
    .locals 1

    iget-object v0, p0, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public final bridge synthetic subSequence(II)Ljava/lang/CharSequence;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lr1/g;->a(II)Lr1/g;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lr1/g;->J:Ljava/lang/String;

    return-object v0
.end method
