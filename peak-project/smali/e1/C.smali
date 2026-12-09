.class public final Le1/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/i0;


# instance fields
.field public I:LD1/m;

.field public J:F

.field public K:F

.field public final synthetic L:Le1/H;


# direct methods
.method public constructor <init>(Le1/H;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/C;->L:Le1/H;

    sget-object p1, LD1/m;->J:LD1/m;

    iput-object p1, p0, Le1/C;->I:LD1/m;

    return-void
.end method


# virtual methods
.method public final L()F
    .locals 1

    iget v0, p0, Le1/C;->K:F

    return v0
.end method

.method public final R(LK4/e;Ljava/lang/Object;)Ljava/util/List;
    .locals 11

    iget-object v0, p0, Le1/C;->L:Le1/H;

    invoke-virtual {v0}, Le1/H;->d()V

    iget-object v1, v0, Le1/H;->I:Lg1/I;

    iget-object v2, v1, Lg1/I;->n0:Lg1/M;

    iget-object v2, v2, Lg1/M;->d:Lg1/E;

    sget-object v3, Lg1/E;->I:Lg1/E;

    sget-object v4, Lg1/E;->K:Lg1/E;

    if-eq v2, v3, :cond_1

    if-eq v2, v4, :cond_1

    sget-object v5, Lg1/E;->J:Lg1/E;

    if-eq v2, v5, :cond_1

    sget-object v5, Lg1/E;->L:Lg1/E;

    if-ne v2, v5, :cond_0

    goto :goto_0

    :cond_0
    const-string v5, "subcompose can only be used inside the measure or layout blocks"

    invoke-static {v5}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-object v5, v0, Le1/H;->O:LO/L;

    invoke-virtual {v5, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-nez v6, :cond_5

    iget-object v6, v0, Le1/H;->R:LO/L;

    invoke-virtual {v6, p2}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/I;

    if-eqz v6, :cond_3

    iget v9, v0, Le1/H;->W:I

    if-lez v9, :cond_2

    goto :goto_1

    :cond_2
    const-string v9, "Check failed."

    invoke-static {v9}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_1
    iget v9, v0, Le1/H;->W:I

    add-int/lit8 v9, v9, -0x1

    iput v9, v0, Le1/H;->W:I

    goto :goto_2

    :cond_3
    invoke-virtual {v0, p2}, Le1/H;->i(Ljava/lang/Object;)Lg1/I;

    move-result-object v6

    if-nez v6, :cond_4

    iget v6, v0, Le1/H;->L:I

    new-instance v9, Lg1/I;

    const/4 v10, 0x2

    invoke-direct {v9, v10, v7, v8}, Lg1/I;-><init>(IIZ)V

    iput-boolean v8, v1, Lg1/I;->X:Z

    invoke-virtual {v1, v6, v9}, Lg1/I;->A(ILg1/I;)V

    iput-boolean v7, v1, Lg1/I;->X:Z

    move-object v6, v9

    :cond_4
    :goto_2
    invoke-virtual {v5, p2, v6}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5
    check-cast v6, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->o()Ljava/util/List;

    move-result-object v5

    iget v9, v0, Le1/H;->L:I

    invoke-static {v9, v5}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v6, :cond_7

    invoke-virtual {v1}, Lg1/I;->o()Ljava/util/List;

    move-result-object v5

    check-cast v5, LO/F;

    iget-object v5, v5, LO/F;->J:Ljava/lang/Object;

    check-cast v5, Lx0/b;

    invoke-virtual {v5, v6}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result v5

    iget v9, v0, Le1/H;->L:I

    if-lt v5, v9, :cond_6

    goto :goto_3

    :cond_6
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Key \""

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "\" was already used. If you are using LazyColumn/Row please make sure you provide a unique key for each item."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_3
    iget v9, v0, Le1/H;->L:I

    if-eq v9, v5, :cond_7

    iput-boolean v8, v1, Lg1/I;->X:Z

    invoke-virtual {v1, v5, v9, v8}, Lg1/I;->L(III)V

    iput-boolean v7, v1, Lg1/I;->X:Z

    :cond_7
    iget v1, v0, Le1/H;->L:I

    add-int/2addr v1, v8

    iput v1, v0, Le1/H;->L:I

    invoke-virtual {v0, v6, p2, v7, p1}, Le1/H;->g(Lg1/I;Ljava/lang/Object;ZLK4/e;)V

    if-eq v2, v3, :cond_9

    if-ne v2, v4, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v6}, Lg1/I;->l()Ljava/util/List;

    move-result-object p1

    goto :goto_5

    :cond_9
    :goto_4
    invoke-virtual {v6}, Lg1/I;->m()Ljava/util/List;

    move-result-object p1

    :goto_5
    return-object p1
.end method

.method public final c0()Z
    .locals 2

    iget-object v0, p0, Le1/C;->L:Le1/H;

    iget-object v0, v0, Le1/H;->I:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    sget-object v1, Lg1/E;->L:Lg1/E;

    if-eq v0, v1, :cond_1

    sget-object v1, Lg1/E;->J:Lg1/E;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    iget-object v0, p0, Le1/C;->I:LD1/m;

    return-object v0
.end method

.method public final j()F
    .locals 1

    iget v0, p0, Le1/C;->J:F

    return v0
.end method

.method public final s0(IILjava/util/Map;LK4/c;LK4/c;)Le1/M;
    .locals 9

    const/high16 v0, -0x1000000

    and-int v1, p1, v0

    if-nez v1, :cond_0

    and-int/2addr v0, p2

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Size("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") is out of range. Each dimension must be between 0 and 16777215."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    new-instance v0, Le1/B;

    iget-object v7, p0, Le1/C;->L:Le1/H;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p0

    move-object v8, p5

    invoke-direct/range {v1 .. v8}, Le1/B;-><init>(IILjava/util/Map;LK4/c;Le1/C;Le1/H;LK4/c;)V

    return-object v0
.end method
