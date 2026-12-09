.class public final LP3/f7;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LP3/e7;


# direct methods
.method public synthetic constructor <init>(Lh4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, LP3/e7;

    iput-object p1, p0, LP3/f7;->a:LP3/e7;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, LP3/f7;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, LP3/f7;

    iget-object v1, p0, LP3/f7;->a:LP3/e7;

    iget-object p1, p1, LP3/f7;->a:LP3/e7;

    invoke-static {v1, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    invoke-static {p1, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p1, p1}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, LP3/f7;->a:LP3/e7;

    const/4 v1, 0x0

    filled-new-array {v0, v1, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
