.class final Landroidx/compose/foundation/ScrollingContainerElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:LV/Q0;

.field public final b:LV/v0;

.field public final c:Z

.field public final d:Z

.field public final e:LV/n;

.field public final f:LW/i;

.field public final g:LV/c;

.field public final h:Z

.field public final i:LT/r;


# direct methods
.method public constructor <init>(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p5, p0, Landroidx/compose/foundation/ScrollingContainerElement;->a:LV/Q0;

    iput-object p4, p0, Landroidx/compose/foundation/ScrollingContainerElement;->b:LV/v0;

    iput-boolean p7, p0, Landroidx/compose/foundation/ScrollingContainerElement;->c:Z

    iput-boolean p8, p0, Landroidx/compose/foundation/ScrollingContainerElement;->d:Z

    iput-object p3, p0, Landroidx/compose/foundation/ScrollingContainerElement;->e:LV/n;

    iput-object p6, p0, Landroidx/compose/foundation/ScrollingContainerElement;->f:LW/i;

    iput-object p2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->g:LV/c;

    iput-boolean p9, p0, Landroidx/compose/foundation/ScrollingContainerElement;->h:Z

    iput-object p1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->i:LT/r;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 2

    new-instance v0, LT/I0;

    invoke-direct {v0}, Lg1/n;-><init>()V

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->a:LV/Q0;

    iput-object v1, v0, LT/I0;->Y:LV/Q0;

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->b:LV/v0;

    iput-object v1, v0, LT/I0;->Z:LV/v0;

    iget-boolean v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->c:Z

    iput-boolean v1, v0, LT/I0;->a0:Z

    iget-boolean v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->d:Z

    iput-boolean v1, v0, LT/I0;->b0:Z

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->e:LV/n;

    iput-object v1, v0, LT/I0;->c0:LV/n;

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->f:LW/i;

    iput-object v1, v0, LT/I0;->d0:LW/i;

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->g:LV/c;

    iput-object v1, v0, LT/I0;->e0:LV/c;

    iget-boolean v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->h:Z

    iput-boolean v1, v0, LT/I0;->f0:Z

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->i:LT/r;

    iput-object v1, v0, LT/I0;->g0:LT/r;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroidx/compose/foundation/ScrollingContainerElement;

    if-eq v3, v2, :cond_1

    goto :goto_0

    :cond_1
    check-cast p1, Landroidx/compose/foundation/ScrollingContainerElement;

    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->a:LV/Q0;

    iget-object v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->a:LV/Q0;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    return v1

    :cond_2
    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->b:LV/v0;

    iget-object v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->b:LV/v0;

    if-eq v2, v3, :cond_3

    return v1

    :cond_3
    iget-boolean v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->c:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->c:Z

    if-eq v2, v3, :cond_4

    return v1

    :cond_4
    iget-boolean v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->d:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->d:Z

    if-eq v2, v3, :cond_5

    return v1

    :cond_5
    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->e:LV/n;

    iget-object v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->e:LV/n;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    :cond_6
    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->f:LW/i;

    iget-object v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->f:LW/i;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    return v1

    :cond_7
    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->g:LV/c;

    iget-object v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->g:LV/c;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    return v1

    :cond_8
    iget-boolean v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->h:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/ScrollingContainerElement;->h:Z

    if-eq v2, v3, :cond_9

    return v1

    :cond_9
    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->i:LT/r;

    iget-object p1, p1, Landroidx/compose/foundation/ScrollingContainerElement;->i:LT/r;

    invoke-static {v2, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    return v1

    :cond_a
    return v0

    :cond_b
    :goto_0
    return v1
.end method

.method public final f(LH0/p;)V
    .locals 10

    move-object v0, p1

    check-cast v0, LT/I0;

    iget-object v4, p0, Landroidx/compose/foundation/ScrollingContainerElement;->b:LV/v0;

    iget-object v6, p0, Landroidx/compose/foundation/ScrollingContainerElement;->f:LW/i;

    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->g:LV/c;

    iget-object v5, p0, Landroidx/compose/foundation/ScrollingContainerElement;->a:LV/Q0;

    iget-boolean v7, p0, Landroidx/compose/foundation/ScrollingContainerElement;->h:Z

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->i:LT/r;

    iget-boolean v8, p0, Landroidx/compose/foundation/ScrollingContainerElement;->c:Z

    iget-boolean v9, p0, Landroidx/compose/foundation/ScrollingContainerElement;->d:Z

    iget-object v3, p0, Landroidx/compose/foundation/ScrollingContainerElement;->e:LV/n;

    invoke-virtual/range {v0 .. v9}, LT/I0;->q1(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZZ)V

    return-void
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Landroidx/compose/foundation/ScrollingContainerElement;->a:LV/Q0;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->b:LV/v0;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget-boolean v0, p0, Landroidx/compose/foundation/ScrollingContainerElement;->c:Z

    invoke-static {v2, v1, v0}, LA/f;->d(IIZ)I

    move-result v0

    iget-boolean v2, p0, Landroidx/compose/foundation/ScrollingContainerElement;->d:Z

    invoke-static {v0, v1, v2}, LA/f;->d(IIZ)I

    move-result v0

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/compose/foundation/ScrollingContainerElement;->e:LV/n;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget-object v3, p0, Landroidx/compose/foundation/ScrollingContainerElement;->f:LW/i;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget-object v3, p0, Landroidx/compose/foundation/ScrollingContainerElement;->g:LV/c;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget-boolean v3, p0, Landroidx/compose/foundation/ScrollingContainerElement;->h:Z

    invoke-static {v0, v1, v3}, LA/f;->d(IIZ)I

    move-result v0

    iget-object v1, p0, Landroidx/compose/foundation/ScrollingContainerElement;->i:LT/r;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_3
    add-int/2addr v0, v2

    return v0
.end method
