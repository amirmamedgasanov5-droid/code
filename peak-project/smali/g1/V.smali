.class public final Lg1/V;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:Lg1/W;

.field public final synthetic J:Lg1/s0;

.field public final synthetic K:J


# direct methods
.method public constructor <init>(Lg1/W;Lg1/s0;J)V
    .locals 0

    iput-object p1, p0, Lg1/V;->I:Lg1/W;

    iput-object p2, p0, Lg1/V;->J:Lg1/s0;

    iput-wide p3, p0, Lg1/V;->K:J

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget-object v0, p0, Lg1/V;->I:Lg1/W;

    iget-object v1, v0, Lg1/W;->N:Lg1/M;

    iget-object v1, v1, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result v1

    iget-object v0, v0, Lg1/W;->N:Lg1/M;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    iget-boolean v1, v0, Lg1/M;->c:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    iget-object v1, v1, Lg1/j0;->Y:Lg1/j0;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lg1/j0;->r1()Lg1/S;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v2, v1, Lg1/Q;->T:Le1/I;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    iget-object v1, v1, Lg1/j0;->Y:Lg1/j0;

    if-eqz v1, :cond_1

    iget-object v2, v1, Lg1/Q;->T:Le1/I;

    :cond_1
    :goto_0
    if-nez v2, :cond_2

    iget-object v1, p0, Lg1/V;->J:Lg1/s0;

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getPlacementScope()Le1/W;

    move-result-object v2

    :cond_2
    invoke-virtual {v0}, Lg1/M;->a()Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-wide v3, p0, Lg1/V;->K:J

    invoke-static {v2, v0, v3, v4}, Le1/W;->C(Le1/W;Le1/X;J)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method
