.class public final LR/M0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR/I0;
.implements Lv0/c;


# instance fields
.field public final I:I

.field public J:I

.field public final K:Ljava/lang/Object;


# direct methods
.method public constructor <init>(IILR/x;)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, LR/M0;->I:I

    .line 4
    iput p2, p0, LR/M0;->J:I

    .line 5
    new-instance v0, LI0/a;

    new-instance v1, LR/D;

    invoke-direct {v1, p1, p2, p3}, LR/D;-><init>(IILR/x;)V

    invoke-direct {v0, v1}, LI0/a;-><init>(LR/A;)V

    iput-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lv0/c;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/M0;->K:Ljava/lang/Object;

    iput p2, p0, LR/M0;->I:I

    return-void
.end method


# virtual methods
.method public a(ILjava/lang/Object;)V
    .locals 1

    iget v0, p0, LR/M0;->J:I

    if-nez v0, :cond_0

    iget v0, p0, LR/M0;->I:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/2addr p1, v0

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0, p1, p2}, Lv0/c;->a(ILjava/lang/Object;)V

    return-void
.end method

.method public d(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, LR/M0;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, LR/M0;->J:I

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0, p1}, Lv0/c;->d(Ljava/lang/Object;)V

    return-void
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0}, Lv0/c;->e()V

    return-void
.end method

.method public f(JLR/r;LR/r;LR/r;)LR/r;
    .locals 7

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, LI0/a;

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, LI0/a;->f(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1
.end method

.method public g()V
    .locals 1

    iget v0, p0, LR/M0;->J:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "OffsetApplier up called with no corresponding down"

    invoke-static {v0}, Lv0/s;->c(Ljava/lang/String;)V

    :cond_1
    iget v0, p0, LR/M0;->J:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LR/M0;->J:I

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0}, Lv0/c;->g()V

    return-void
.end method

.method public h()I
    .locals 1

    iget v0, p0, LR/M0;->I:I

    return v0
.end method

.method public i(ILjava/lang/Object;)V
    .locals 1

    iget v0, p0, LR/M0;->J:I

    if-nez v0, :cond_0

    iget v0, p0, LR/M0;->I:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/2addr p1, v0

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0, p1, p2}, Lv0/c;->i(ILjava/lang/Object;)V

    return-void
.end method

.method public k(III)V
    .locals 1

    iget v0, p0, LR/M0;->J:I

    if-nez v0, :cond_0

    iget v0, p0, LR/M0;->I:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0, p1, p2, p3}, Lv0/c;->k(III)V

    return-void
.end method

.method public l()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0}, Lv0/c;->l()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public m(II)V
    .locals 1

    iget v0, p0, LR/M0;->J:I

    if-nez v0, :cond_0

    iget v0, p0, LR/M0;->I:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/2addr p1, v0

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0, p1, p2}, Lv0/c;->m(II)V

    return-void
.end method

.method public n(LK4/e;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    check-cast v0, Lv0/c;

    invoke-interface {v0, p1, p2}, Lv0/c;->n(LK4/e;Ljava/lang/Object;)V

    return-void
.end method

.method public o(JLR/r;LR/r;LR/r;)LR/r;
    .locals 7

    iget-object v0, p0, LR/M0;->K:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, LI0/a;

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, LI0/a;->o(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1
.end method

.method public p()I
    .locals 1

    iget v0, p0, LR/M0;->J:I

    return v0
.end method
