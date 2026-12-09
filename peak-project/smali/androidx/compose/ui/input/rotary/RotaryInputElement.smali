.class final Landroidx/compose/ui/input/rotary/RotaryInputElement;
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

    new-instance v0, Lc1/a;

    invoke-direct {v0}, LH0/p;-><init>()V

    sget-object v1, Lh1/o;->L:Lh1/o;

    iput-object v1, v0, Lc1/a;->W:Lh1/o;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/ui/input/rotary/RotaryInputElement;

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    check-cast p1, Landroidx/compose/ui/input/rotary/RotaryInputElement;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v0
.end method

.method public final f(LH0/p;)V
    .locals 1

    check-cast p1, Lc1/a;

    sget-object v0, Lh1/o;->L:Lh1/o;

    iput-object v0, p1, Lc1/a;->W:Lh1/o;

    return-void
.end method

.method public final hashCode()I
    .locals 1

    sget-object v0, Lh1/o;->L:Lh1/o;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    return v0
.end method
