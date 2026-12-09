.class public final LL0/a;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:F

.field public final synthetic J:F

.field public final synthetic K:I

.field public final synthetic L:Z


# direct methods
.method public constructor <init>(FFIZ)V
    .locals 0

    iput p1, p0, LL0/a;->I:F

    iput p2, p0, LL0/a;->J:F

    iput p3, p0, LL0/a;->K:I

    iput-boolean p4, p0, LL0/a;->L:Z

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LO0/q;->a:LO0/L;

    check-cast p1, LO0/B;

    invoke-interface {p1}, LD1/c;->j()F

    move-result v1

    iget v2, p0, LL0/a;->I:F

    mul-float/2addr v1, v2

    invoke-interface {p1}, LD1/c;->j()F

    move-result v2

    iget v3, p0, LL0/a;->J:F

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    cmpl-float v4, v1, v3

    if-lez v4, :cond_0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_0

    new-instance v3, LO0/p;

    iget v4, p0, LL0/a;->K:I

    invoke-direct {v3, v1, v2, v4}, LO0/p;-><init>(FFI)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-interface {p1, v3}, LO0/B;->v(LG0/a;)V

    invoke-interface {p1, v0}, LO0/B;->R0(LO0/P;)V

    iget-boolean v0, p0, LL0/a;->L:Z

    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
