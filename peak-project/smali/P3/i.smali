.class public abstract LP3/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public transient I:LP3/d;

.field public transient J:LP3/c;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/Map;
    .locals 3

    iget-object v0, p0, LP3/i;->J:LP3/c;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, LP3/j;

    new-instance v1, LP3/c;

    iget-object v2, v0, LP3/j;->K:LP3/o;

    invoke-direct {v1, v0, v2}, LP3/c;-><init>(LP3/j;LP3/o;)V

    iput-object v1, p0, LP3/i;->J:LP3/c;

    return-object v1

    :cond_0
    return-object v0
.end method

.method public final b()Ljava/util/Set;
    .locals 3

    iget-object v0, p0, LP3/i;->I:LP3/d;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, LP3/j;

    new-instance v1, LP3/d;

    iget-object v2, v0, LP3/j;->K:LP3/o;

    invoke-direct {v1, v0, v2}, LP3/d;-><init>(LP3/j;LP3/o;)V

    iput-object v1, p0, LP3/i;->I:LP3/d;

    return-object v1

    :cond_0
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p1, p0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    instance-of v0, p1, LP3/i;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    :goto_0
    return p1

    :cond_1
    check-cast p1, LP3/i;

    invoke-virtual {p0}, LP3/i;->a()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, LP3/i;->a()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 1

    invoke-virtual {p0}, LP3/i;->a()Ljava/util/Map;

    move-result-object v0

    check-cast v0, LP3/c;

    iget-object v0, v0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, LP3/i;->a()Ljava/util/Map;

    move-result-object v0

    check-cast v0, LP3/c;

    iget-object v0, v0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
