.class public final Lr1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Appendable;


# instance fields
.field public final I:Ljava/lang/StringBuilder;

.field public final J:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lr1/g;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lr1/d;->I:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lr1/d;->J:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1}, Lr1/d;->a(Lr1/g;)V

    return-void
.end method


# virtual methods
.method public final a(Lr1/g;)V
    .locals 9

    iget-object v0, p0, Lr1/d;->I:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    iget-object v2, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lr1/g;->I:Ljava/util/List;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/e;

    iget-object v4, p0, Lr1/d;->J:Ljava/util/ArrayList;

    new-instance v5, Lr1/c;

    iget-object v6, v3, Lr1/e;->a:Ljava/lang/Object;

    iget v7, v3, Lr1/e;->b:I

    add-int/2addr v7, v1

    iget v8, v3, Lr1/e;->c:I

    add-int/2addr v8, v1

    iget-object v3, v3, Lr1/e;->d:Ljava/lang/String;

    invoke-direct {v5, v6, v7, v8, v3}, Lr1/c;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final append(C)Ljava/lang/Appendable;
    .locals 1

    .line 21
    iget-object v0, p0, Lr1/d;->I:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-object p0
.end method

.method public final append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    .locals 1

    .line 1
    instance-of v0, p1, Lr1/g;

    if-eqz v0, :cond_0

    .line 2
    check-cast p1, Lr1/g;

    invoke-virtual {p0, p1}, Lr1/d;->a(Lr1/g;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lr1/d;->I:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :goto_0
    return-object p0
.end method

.method public final append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;
    .locals 7

    .line 4
    instance-of v0, p1, Lr1/g;

    iget-object v1, p0, Lr1/d;->I:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    .line 5
    check-cast p1, Lr1/g;

    .line 6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    .line 7
    iget-object v2, p1, Lr1/g;->J:Ljava/lang/String;

    .line 8
    invoke-virtual {v1, v2, p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 9
    invoke-static {p1, p2, p3, v1}, Lr1/h;->a(Lr1/g;IILK4/c;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 10
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p2

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_1

    .line 11
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 12
    check-cast v1, Lr1/e;

    .line 13
    iget-object v2, p0, Lr1/d;->J:Ljava/util/ArrayList;

    .line 14
    new-instance v3, Lr1/c;

    .line 15
    iget-object v4, v1, Lr1/e;->a:Ljava/lang/Object;

    .line 16
    iget v5, v1, Lr1/e;->b:I

    add-int/2addr v5, v0

    .line 17
    iget v6, v1, Lr1/e;->c:I

    add-int/2addr v6, v0

    .line 18
    iget-object v1, v1, Lr1/e;->d:Ljava/lang/String;

    invoke-direct {v3, v4, v5, v6, v1}, Lr1/c;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    .line 19
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {v1, p1, p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_1
    return-object p0
.end method

.method public final b()Lr1/g;
    .locals 11

    iget-object v0, p0, Lr1/d;->I:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lr1/d;->J:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_2

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lr1/c;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    iget v8, v6, Lr1/c;->c:I

    const/high16 v9, -0x80000000

    if-ne v8, v9, :cond_0

    goto :goto_1

    :cond_0
    move v7, v8

    :goto_1
    if-eq v7, v9, :cond_1

    goto :goto_2

    :cond_1
    const-string v8, "Item.end should be set first"

    invoke-static {v8}, Lx1/a;->b(Ljava/lang/String;)V

    :goto_2
    new-instance v8, Lr1/e;

    iget-object v9, v6, Lr1/c;->a:Ljava/lang/Object;

    iget v10, v6, Lr1/c;->b:I

    iget-object v6, v6, Lr1/c;->d:Ljava/lang/String;

    invoke-direct {v8, v9, v10, v7, v6}, Lr1/e;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    new-instance v0, Lr1/g;

    invoke-direct {v0, v1, v3}, Lr1/g;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method
