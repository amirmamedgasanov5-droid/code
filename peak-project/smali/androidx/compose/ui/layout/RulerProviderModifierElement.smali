.class final Landroidx/compose/ui/layout/RulerProviderModifierElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Le1/p;


# direct methods
.method public constructor <init>(Le1/p;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/layout/RulerProviderModifierElement;->a:Le1/p;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 2

    new-instance v0, Le1/b0;

    iget-object v1, p0, Landroidx/compose/ui/layout/RulerProviderModifierElement;->a:Le1/p;

    invoke-direct {v0, v1}, Le1/b0;-><init>(Le1/p;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/ui/layout/RulerProviderModifierElement;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Landroidx/compose/ui/layout/RulerProviderModifierElement;

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_2

    iget-object v2, p1, Landroidx/compose/ui/layout/RulerProviderModifierElement;->a:Le1/p;

    :cond_2
    iget-object p1, p0, Landroidx/compose/ui/layout/RulerProviderModifierElement;->a:Le1/p;

    if-ne v2, p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 2

    check-cast p1, Le1/b0;

    iget-object v0, p1, Le1/b0;->W:Le1/p;

    iget-object v1, p0, Landroidx/compose/ui/layout/RulerProviderModifierElement;->a:Le1/p;

    if-eq v0, v1, :cond_0

    iput-object v1, p1, Le1/b0;->W:Le1/p;

    invoke-static {p1}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-static {p1, v0, v1}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_0
    return-void
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Landroidx/compose/ui/layout/RulerProviderModifierElement;->a:Le1/p;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
