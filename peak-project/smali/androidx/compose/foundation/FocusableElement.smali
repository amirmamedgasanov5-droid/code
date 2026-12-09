.class final Landroidx/compose/foundation/FocusableElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:LW/i;


# direct methods
.method public constructor <init>(LW/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/FocusableElement;->a:LW/i;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 4

    new-instance v0, LT/N;

    const/4 v1, 0x0

    iget-object v2, p0, Landroidx/compose/foundation/FocusableElement;->a:LW/i;

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, LT/N;-><init>(LW/i;ILK4/c;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/foundation/FocusableElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Landroidx/compose/foundation/FocusableElement;

    iget-object p1, p1, Landroidx/compose/foundation/FocusableElement;->a:LW/i;

    iget-object v1, p0, Landroidx/compose/foundation/FocusableElement;->a:LW/i;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 1

    check-cast p1, LT/N;

    iget-object v0, p0, Landroidx/compose/foundation/FocusableElement;->a:LW/i;

    invoke-virtual {p1, v0}, LT/N;->p1(LW/i;)V

    return-void
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Landroidx/compose/foundation/FocusableElement;->a:LW/i;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
