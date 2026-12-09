.class public final LM3/D;
.super LM3/y;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final I:LM3/y;


# direct methods
.method public constructor <init>(LM3/y;)V
    .locals 0

    invoke-direct {p0}, LM3/y;-><init>()V

    iput-object p1, p0, LM3/D;->I:LM3/y;

    return-void
.end method


# virtual methods
.method public final a()LM3/y;
    .locals 1

    iget-object v0, p0, LM3/D;->I:LM3/y;

    return-object v0
.end method

.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    iget-object v0, p0, LM3/D;->I:LM3/y;

    invoke-interface {v0, p2, p1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    instance-of v0, p1, LM3/D;

    if-eqz v0, :cond_1

    check-cast p1, LM3/D;

    iget-object v0, p0, LM3/D;->I:LM3/y;

    iget-object p1, p1, LM3/D;->I:LM3/y;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, LM3/D;->I:LM3/y;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    neg-int v0, v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, LM3/D;->I:LM3/y;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".reverse()"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
