.class final Landroidx/compose/foundation/ClickableElement;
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

.field public final b:LT/g0;

.field public final c:Z

.field public final d:Z

.field public final e:Ljava/lang/String;

.field public final f:Lo1/g;

.field public final g:LK4/a;


# direct methods
.method public constructor <init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/ClickableElement;->a:LW/i;

    iput-object p2, p0, Landroidx/compose/foundation/ClickableElement;->b:LT/g0;

    iput-boolean p3, p0, Landroidx/compose/foundation/ClickableElement;->c:Z

    iput-boolean p4, p0, Landroidx/compose/foundation/ClickableElement;->d:Z

    iput-object p5, p0, Landroidx/compose/foundation/ClickableElement;->e:Ljava/lang/String;

    iput-object p6, p0, Landroidx/compose/foundation/ClickableElement;->f:Lo1/g;

    iput-object p7, p0, Landroidx/compose/foundation/ClickableElement;->g:LK4/a;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 9

    new-instance v8, LT/B;

    iget-object v1, p0, Landroidx/compose/foundation/ClickableElement;->a:LW/i;

    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->b:LT/g0;

    iget-boolean v3, p0, Landroidx/compose/foundation/ClickableElement;->c:Z

    iget-boolean v4, p0, Landroidx/compose/foundation/ClickableElement;->d:Z

    iget-object v5, p0, Landroidx/compose/foundation/ClickableElement;->e:Ljava/lang/String;

    iget-object v6, p0, Landroidx/compose/foundation/ClickableElement;->f:Lo1/g;

    iget-object v7, p0, Landroidx/compose/foundation/ClickableElement;->g:LK4/a;

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, LT/B;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    return-object v8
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

    const-class v3, Landroidx/compose/foundation/ClickableElement;

    if-eq v3, v2, :cond_2

    return v1

    :cond_2
    check-cast p1, Landroidx/compose/foundation/ClickableElement;

    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->a:LW/i;

    iget-object v3, p1, Landroidx/compose/foundation/ClickableElement;->a:LW/i;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->b:LT/g0;

    iget-object v3, p1, Landroidx/compose/foundation/ClickableElement;->b:LT/g0;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    iget-boolean v2, p0, Landroidx/compose/foundation/ClickableElement;->c:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/ClickableElement;->c:Z

    if-eq v2, v3, :cond_5

    return v1

    :cond_5
    iget-boolean v2, p0, Landroidx/compose/foundation/ClickableElement;->d:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/ClickableElement;->d:Z

    if-eq v2, v3, :cond_6

    return v1

    :cond_6
    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->e:Ljava/lang/String;

    iget-object v3, p1, Landroidx/compose/foundation/ClickableElement;->e:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    return v1

    :cond_7
    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->f:Lo1/g;

    iget-object v3, p1, Landroidx/compose/foundation/ClickableElement;->f:Lo1/g;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    return v1

    :cond_8
    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->g:LK4/a;

    iget-object p1, p1, Landroidx/compose/foundation/ClickableElement;->g:LK4/a;

    if-eq v2, p1, :cond_9

    return v1

    :cond_9
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 8

    move-object v0, p1

    check-cast v0, LT/B;

    iget-object v6, p0, Landroidx/compose/foundation/ClickableElement;->f:Lo1/g;

    iget-object v7, p0, Landroidx/compose/foundation/ClickableElement;->g:LK4/a;

    iget-object v1, p0, Landroidx/compose/foundation/ClickableElement;->a:LW/i;

    iget-object v2, p0, Landroidx/compose/foundation/ClickableElement;->b:LT/g0;

    iget-boolean v3, p0, Landroidx/compose/foundation/ClickableElement;->c:Z

    iget-boolean v4, p0, Landroidx/compose/foundation/ClickableElement;->d:Z

    iget-object v5, p0, Landroidx/compose/foundation/ClickableElement;->e:Ljava/lang/String;

    invoke-virtual/range {v0 .. v7}, LT/B;->r1(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    return-void
.end method

.method public final hashCode()I
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Landroidx/compose/foundation/ClickableElement;->a:LW/i;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    const/16 v2, 0x1f

    mul-int/2addr v1, v2

    iget-object v3, p0, Landroidx/compose/foundation/ClickableElement;->b:LT/g0;

    if-eqz v3, :cond_1

    invoke-interface {v3}, LT/g0;->hashCode()I

    move-result v3

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    add-int/2addr v1, v3

    mul-int/2addr v1, v2

    iget-boolean v3, p0, Landroidx/compose/foundation/ClickableElement;->c:Z

    invoke-static {v1, v2, v3}, LA/f;->d(IIZ)I

    move-result v1

    iget-boolean v3, p0, Landroidx/compose/foundation/ClickableElement;->d:Z

    invoke-static {v1, v2, v3}, LA/f;->d(IIZ)I

    move-result v1

    iget-object v3, p0, Landroidx/compose/foundation/ClickableElement;->e:Ljava/lang/String;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    goto :goto_2

    :cond_2
    move v3, v0

    :goto_2
    add-int/2addr v1, v3

    mul-int/2addr v1, v2

    iget-object v3, p0, Landroidx/compose/foundation/ClickableElement;->f:Lo1/g;

    if-eqz v3, :cond_3

    iget v0, v3, Lo1/g;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    :cond_3
    add-int/2addr v1, v0

    mul-int/2addr v1, v2

    iget-object v0, p0, Landroidx/compose/foundation/ClickableElement;->g:LK4/a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    return v0
.end method
