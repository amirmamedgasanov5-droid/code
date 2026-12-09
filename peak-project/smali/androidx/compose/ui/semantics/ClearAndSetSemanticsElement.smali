.class public final Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;
.super Lg1/b0;
.source "SourceFile"

# interfaces
.implements Lo1/k;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;",
        "Lo1/k;"
    }
.end annotation


# instance fields
.field public final a:LK4/c;


# direct methods
.method public constructor <init>(LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    return-void
.end method


# virtual methods
.method public final d()Lo1/j;
    .locals 2

    new-instance v0, Lo1/j;

    invoke-direct {v0}, Lo1/j;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lo1/j;->L:Z

    const/4 v1, 0x1

    iput-boolean v1, v0, Lo1/j;->M:Z

    iget-object v1, p0, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final e()LH0/p;
    .locals 4

    new-instance v0, Lo1/c;

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    invoke-direct {v0, v1, v2, v3}, Lo1/c;-><init>(ZZLK4/c;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;

    iget-object p1, p1, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    iget-object v1, p0, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    if-eq v1, p1, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 1

    check-cast p1, Lo1/c;

    iget-object v0, p0, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    iput-object v0, p1, Lo1/c;->Y:LK4/c;

    return-void
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;->a:LK4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method
