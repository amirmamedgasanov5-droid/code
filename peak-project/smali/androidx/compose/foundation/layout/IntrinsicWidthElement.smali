.class final Landroidx/compose/foundation/layout/IntrinsicWidthElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# virtual methods
.method public final e()LH0/p;
    .locals 2

    new-instance v0, LY/V;

    invoke-direct {v0}, LH0/p;-><init>()V

    sget-object v1, LY/U;->J:LY/U;

    iput-object v1, v0, LY/V;->W:LY/U;

    const/4 v1, 0x1

    iput-boolean v1, v0, LY/V;->X:Z

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/foundation/layout/IntrinsicWidthElement;

    if-eqz v1, :cond_1

    check-cast p1, Landroidx/compose/foundation/layout/IntrinsicWidthElement;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 1

    check-cast p1, LY/V;

    sget-object v0, LY/U;->J:LY/U;

    iput-object v0, p1, LY/V;->W:LY/U;

    const/4 v0, 0x1

    iput-boolean v0, p1, LY/V;->X:Z

    return-void
.end method

.method public final hashCode()I
    .locals 2

    sget-object v0, LY/U;->J:LY/U;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
