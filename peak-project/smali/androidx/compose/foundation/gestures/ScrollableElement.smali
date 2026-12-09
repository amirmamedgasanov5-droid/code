.class final Landroidx/compose/foundation/gestures/ScrollableElement;
.super Lg1/b0;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lg1/b0;"
    }
.end annotation


# instance fields
.field public final a:Lf0/q0;

.field public final b:LV/v0;

.field public final c:Z

.field public final d:Z

.field public final e:LV/n;

.field public final f:LW/i;

.field public final g:LV/c;


# direct methods
.method public constructor <init>(Lf0/q0;LV/v0;ZZLV/n;LW/i;LV/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->a:Lf0/q0;

    iput-object p2, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->b:LV/v0;

    iput-boolean p3, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->c:Z

    iput-boolean p4, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->d:Z

    iput-object p5, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->e:LV/n;

    iput-object p6, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->f:LW/i;

    iput-object p7, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->g:LV/c;

    return-void
.end method


# virtual methods
.method public final e()LH0/p;
    .locals 10

    new-instance v9, LV/P0;

    iget-object v6, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->f:LW/i;

    iget-object v2, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->g:LV/c;

    iget-object v5, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->a:Lf0/q0;

    const/4 v1, 0x0

    iget-object v3, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->e:LV/n;

    iget-object v4, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->b:LV/v0;

    iget-boolean v7, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->c:Z

    iget-boolean v8, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->d:Z

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, LV/P0;-><init>(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZ)V

    return-object v9
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Landroidx/compose/foundation/gestures/ScrollableElement;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Landroidx/compose/foundation/gestures/ScrollableElement;

    iget-object v1, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->a:Lf0/q0;

    iget-object v3, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->a:Lf0/q0;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->b:LV/v0;

    iget-object v3, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->b:LV/v0;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    const/4 v1, 0x0

    invoke-static {v1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->c:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->c:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->d:Z

    iget-boolean v3, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->d:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->e:LV/n;

    iget-object v3, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->e:LV/n;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->f:LW/i;

    iget-object v3, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->f:LW/i;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->g:LV/c;

    iget-object p1, p1, Landroidx/compose/foundation/gestures/ScrollableElement;->g:LV/c;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final f(LH0/p;)V
    .locals 9

    move-object v0, p1

    check-cast v0, LV/P0;

    iget-object v6, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->f:LW/i;

    iget-object v2, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->g:LV/c;

    iget-object v5, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->a:Lf0/q0;

    iget-object v4, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->b:LV/v0;

    const/4 v1, 0x0

    iget-boolean v7, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->c:Z

    iget-boolean v8, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->d:Z

    iget-object v3, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->e:LV/n;

    invoke-virtual/range {v0 .. v8}, LV/P0;->w1(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZ)V

    return-void
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->a:Lf0/q0;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->b:LV/v0;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit16 v2, v2, 0x3c1

    iget-boolean v0, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->c:Z

    invoke-static {v2, v1, v0}, LA/f;->d(IIZ)I

    move-result v0

    iget-boolean v2, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->d:Z

    invoke-static {v0, v1, v2}, LA/f;->d(IIZ)I

    move-result v0

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->e:LV/n;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget-object v3, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->f:LW/i;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    iget-object v1, p0, Landroidx/compose/foundation/gestures/ScrollableElement;->g:LV/c;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_2
    add-int/2addr v0, v2

    return v0
.end method
