.class final Landroidx/compose/foundation/selection/ToggleableElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Z

.field public final b:LW/i;

.field public final c:Z

.field public final d:Lo1/g;

.field public final e:LK4/c;


# direct methods
.method public constructor <init>(ZLW/i;ZLo1/g;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Landroidx/compose/foundation/selection/ToggleableElement;->a:Z

    iput-object p2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->b:LW/i;

    iput-boolean p3, p0, Landroidx/compose/foundation/selection/ToggleableElement;->c:Z

    iput-object p4, p0, Landroidx/compose/foundation/selection/ToggleableElement;->d:Lo1/g;

    iput-object p5, p0, Landroidx/compose/foundation/selection/ToggleableElement;->e:LK4/c;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 7

    new-instance v6, Ld0/b;

    iget-object v4, p0, Landroidx/compose/foundation/selection/ToggleableElement;->d:Lo1/g;

    iget-object v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->b:LW/i;

    iget-object v5, p0, Landroidx/compose/foundation/selection/ToggleableElement;->e:LK4/c;

    iget-boolean v1, p0, Landroidx/compose/foundation/selection/ToggleableElement;->a:Z

    iget-boolean v3, p0, Landroidx/compose/foundation/selection/ToggleableElement;->c:Z

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Ld0/b;-><init>(ZLW/i;ZLo1/g;LK4/c;)V

    return-object v6
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroidx/compose/foundation/selection/ToggleableElement;

    if-eq v3, v2, :cond_2

    return v1

    :cond_2
    check-cast p1, Landroidx/compose/foundation/selection/ToggleableElement;

    iget-boolean v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->a:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/selection/ToggleableElement;->a:Z

    if-eq v2, v3, :cond_3

    return v1

    :cond_3
    iget-object v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->b:LW/i;

    iget-object v3, p1, Landroidx/compose/foundation/selection/ToggleableElement;->b:LW/i;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    const/4 v2, 0x0

    invoke-static {v2, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    return v1

    :cond_5
    iget-boolean v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->c:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/selection/ToggleableElement;->c:Z

    if-eq v2, v3, :cond_6

    return v1

    :cond_6
    iget-object v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->d:Lo1/g;

    iget-object v3, p1, Landroidx/compose/foundation/selection/ToggleableElement;->d:Lo1/g;

    invoke-virtual {v2, v3}, Lo1/g;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    return v1

    :cond_7
    iget-object v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->e:LK4/c;

    iget-object p1, p1, Landroidx/compose/foundation/selection/ToggleableElement;->e:LK4/c;

    if-eq v2, p1, :cond_8

    return v1

    :cond_8
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 8

    move-object v0, p1

    check-cast v0, Ld0/b;

    iget-boolean p1, v0, Ld0/b;->s0:Z

    iget-boolean v1, p0, Landroidx/compose/foundation/selection/ToggleableElement;->a:Z

    if-eq p1, v1, :cond_0

    iput-boolean v1, v0, Ld0/b;->s0:Z

    invoke-static {v0}, Lg1/f;->o(Lg1/B0;)V

    :cond_0
    iget-object p1, p0, Landroidx/compose/foundation/selection/ToggleableElement;->e:LK4/c;

    iput-object p1, v0, Ld0/b;->t0:LK4/c;

    iget-object v6, p0, Landroidx/compose/foundation/selection/ToggleableElement;->d:Lo1/g;

    const/4 v3, 0x0

    const/4 v5, 0x0

    iget-object v1, p0, Landroidx/compose/foundation/selection/ToggleableElement;->b:LW/i;

    const/4 v2, 0x0

    iget-boolean v4, p0, Landroidx/compose/foundation/selection/ToggleableElement;->c:Z

    iget-object v7, v0, Ld0/b;->u0:LA2/e;

    invoke-virtual/range {v0 .. v7}, LT/B;->r1(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    return-void
.end method

.method public final hashCode()I
    .locals 4

    iget-boolean v0, p0, Landroidx/compose/foundation/selection/ToggleableElement;->a:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/compose/foundation/selection/ToggleableElement;->b:LW/i;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    add-int/2addr v0, v3

    mul-int/lit16 v0, v0, 0x3c1

    invoke-static {v0, v1, v2}, LA/f;->d(IIZ)I

    move-result v0

    iget-boolean v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->c:Z

    invoke-static {v0, v1, v2}, LA/f;->d(IIZ)I

    move-result v0

    iget-object v2, p0, Landroidx/compose/foundation/selection/ToggleableElement;->d:Lo1/g;

    iget v2, v2, Lo1/g;->a:I

    invoke-static {v2, v0, v1}, LA/f;->b(III)I

    move-result v0

    iget-object v1, p0, Landroidx/compose/foundation/selection/ToggleableElement;->e:LK4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
